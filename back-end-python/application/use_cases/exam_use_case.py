"""Application use case cho mở lượt thi, chấm bài, ôn tập, lịch sử làm bài và thống kê."""
import json
import logging
from collections import OrderedDict
from dataclasses import dataclass
from typing import List, Optional

from application.dto.exam import ExamSubmissionDto
from application.interfaces.repositories import (IExamRepository, IExamResultRepository,
                                                  IExamSessionRepository, IQuestionRepository)
from application.rules import ANSWERS, MAX_ANSWERS_PER_SUBMIT, MAX_FEEDBACK, check_length
from domain.entities.exam_result import AnswerRecord, EssayItem, ExamAttempt
from domain.entities.question import Question
from domain.services.grading import Grade, grade, normalize_true_false

log = logging.getLogger("onthidgnl.exam")

# Bài nộp trễ tối đa chừng này giây so với hạn vẫn được nhận (bù độ trễ mạng khi trình duyệt tự nộp lúc hết giờ).
GRACE_SECONDS = 30


class ExamSessionConflict(Exception):
    """Lượt thi đã nộp hoặc đã quá hạn nộp (router trả 409)."""


@dataclass
class ExamResult:
    total_questions: int
    correct_count: int
    score_percentage: float
    details: List[dict]
    blank_count: int = 0
    exam_code: str = ""
    subject_category: str = ""
    result_id: Optional[int] = None
    duration_seconds: Optional[int] = None
    note: str = ""
    earned_points: float = 0.0
    max_points: float = 0.0
    pending_essay: int = 0


def result_to_dict(r: ExamResult) -> dict:
    return {
        "TotalQuestions": r.total_questions,
        "CorrectCount": r.correct_count,
        "BlankCount": r.blank_count,
        "ScorePercentage": r.score_percentage,
        "EarnedPoints": r.earned_points,
        "MaxPoints": r.max_points,
        "PendingEssay": r.pending_essay,
        "ExamCode": r.exam_code,
        "SubjectCategory": r.subject_category,
        "ResultId": r.result_id,
        "Saved": r.result_id is not None,
        "DurationSeconds": r.duration_seconds,
        "Note": r.note,
        "Details": r.details,
    }


def attempt_to_dict(a: ExamAttempt) -> dict:
    return {
        "Id": a.id,
        "ExamCode": a.exam_code,
        "SubjectCategory": a.subject_category,
        "TotalQuestions": a.total_questions,
        "CorrectCount": a.correct_count,
        "BlankCount": a.blank_count,
        "WrongCount": a.total_questions - a.correct_count - a.blank_count - a.pending_essay,
        "EarnedPoints": a.correct_count if a.earned_points is None else a.earned_points,
        "MaxPoints": a.total_questions if a.max_points is None else a.max_points,
        "PendingEssay": a.pending_essay,
        "AiReview": json.loads(a.ai_review) if a.ai_review else None,
        "AiModel": a.ai_model,
        "ScorePercentage": a.score_percentage,
        "DurationSeconds": a.duration_seconds,
        "SubmittedAt": a.submitted_at.isoformat() if a.submitted_at else None,
    }


def _summary(attempts: List[ExamAttempt]) -> dict:
    if not attempts:
        return {"Attempts": 0, "AverageScore": 0, "BestScore": 0, "ExamsDone": 0}
    scores = [a.score_percentage for a in attempts]
    return {
        "Attempts": len(attempts),
        "AverageScore": round(sum(scores) / len(scores), 2),
        "BestScore": max(scores),
        "ExamsDone": len({a.exam_code for a in attempts}),
    }


def _snapshot(q: Question, g: Grade) -> AnswerRecord:
    return AnswerRecord(question_id=q.id, selected_answer=g.selected, is_correct=g.is_correct, content=q.content,
                        option_a=q.option_a, option_b=q.option_b, option_c=q.option_c, option_d=q.option_d,
                        correct_answer=q.correct_answer, explanation=q.explanation, image_url=q.image_url,
                        question_type=q.question_type, points=q.points, earned_points=g.earned, text_answer=g.text,
                        feedback=g.feedback, key_points=q.key_points)


def _options(src) -> dict:
    return {k: getattr(src, "option_" + k.lower()) for k in "ABCD"}


def essay_to_dict(item: EssayItem) -> dict:
    a = item.answer
    return {
        "AnswerId": a.id, "ResultId": a.result_id, "QuestionId": a.question_id, "ExamCode": item.exam_code,
        "Username": item.username, "Name": item.full_name or item.username,
        "SubmittedAt": item.submitted_at.isoformat() if item.submitted_at else None,
        "Content": a.content, "TextAnswer": a.text_answer, "Points": a.points, "EarnedPoints": a.earned_points,
        "Feedback": a.feedback, "KeyPoints": a.key_points, "Explanation": a.explanation,
        "GradedByTeacher": a.graded_by_teacher, "AiPoints": a.ai_points, "AiComment": a.ai_comment,
    }


class ExamUseCase:
    def __init__(self, question_repo: IQuestionRepository, result_repo: Optional[IExamResultRepository] = None,
                 session_repo: Optional[IExamSessionRepository] = None, exam_repo: Optional[IExamRepository] = None):
        self._question_repo = question_repo
        self._result_repo = result_repo
        self._session_repo = session_repo
        self._exam_repo = exam_repo

    # ------------------------------------------------------------ lượt thi có giờ do máy chủ giữ
    def start(self, user_id: int, exam_code: str) -> dict:
        code = (exam_code or "").strip()
        exam = self._exam_repo.get_by_code(code) if code else None
        if exam is None:
            raise LookupError("Không tìm thấy bộ đề.")
        # Mỗi người chỉ có một lượt thi đang mở cho một đề: bấm Thi thử lần nữa hay tải lại trang thì làm tiếp
        # lượt cũ với thời gian còn lại, không mở lượt song song và không được tính giờ lại.
        s = self._session_repo.open(int(user_id), exam.exam_code, int(exam.duration_minutes) * 60, GRACE_SECONDS)
        left = None
        if s.deadline_at and s.server_now:
            left = max(0, int((s.deadline_at - s.server_now).total_seconds()))
        return {
            "SessionId": s.id,
            "ExamCode": s.exam_code,
            "DurationMinutes": exam.duration_minutes,
            "StartedAt": s.started_at.isoformat() if s.started_at else None,
            "DeadlineAt": s.deadline_at.isoformat() if s.deadline_at else None,
            "ServerTime": s.server_now.isoformat() if s.server_now else None,
            "SecondsLeft": left,
        }

    def _claim_session(self, session_id: int, user_id: int, exam_code: str):
        s = self._session_repo.get_by_id(int(session_id))
        if s is None or s.user_id != int(user_id):
            raise LookupError("Không tìm thấy lượt thi.")
        if s.exam_code.strip().lower() != exam_code.strip().lower():
            raise ValueError("Bài nộp không thuộc bộ đề của lượt thi.")
        if s.submitted_at is not None:
            raise ExamSessionConflict("Lượt thi này đã nộp bài, không nộp lại được.")
        claimed = self._session_repo.claim(int(session_id), int(user_id), GRACE_SECONDS)
        if claimed is None:
            again = self._session_repo.get_by_id(int(session_id))
            if again is not None and again.submitted_at is not None:
                raise ExamSessionConflict("Lượt thi này đã nộp bài, không nộp lại được.")
            raise ExamSessionConflict("Đã hết thời gian làm bài, bài nộp sau hạn không được tính.")
        end = min(claimed.submitted_at, claimed.deadline_at)
        return claimed, max(0, int((end - claimed.started_at).total_seconds()))

    # ------------------------------------------------------------ chấm bài
    def submit(self, submission: ExamSubmissionDto, user_id: Optional[int] = None) -> ExamResult:
        answers = OrderedDict()
        for a in submission.Answers or []:
            if int(a.QuestionId) in answers:
                raise ValueError("Bài làm có câu hỏi bị gửi trùng.")
            answers[int(a.QuestionId)] = (a.SelectedAnswer, a.TextAnswer)
        if not answers:
            raise ValueError("Bài làm không có dữ liệu trả lời.")
        if len(answers) > MAX_ANSWERS_PER_SUBMIT:
            raise ValueError(f"Bài làm có quá nhiều câu (tối đa {MAX_ANSWERS_PER_SUBMIT}).")

        questions = {q.id: q for q in self._question_repo.get_by_ids(list(answers))}
        if not questions:
            raise ValueError("Không tìm thấy câu hỏi nào trong bài làm.")
        # Mọi mã câu gửi lên phải có thật: không âm thầm bỏ qua câu không tồn tại.
        missing = [qid for qid in answers if qid not in questions]
        if missing:
            raise ValueError("Bài làm chứa câu hỏi không tồn tại: " + ", ".join(map(str, missing[:5])) + ".")
        # Mọi câu phải thuộc cùng một bộ đề (và đúng bộ đề đã khai báo nếu có).
        codes = {(q.exam_code or "").strip() for q in questions.values()}
        exam_code = (submission.ExamCode or "").strip()
        if len(codes) > 1 or (exam_code and {c.lower() for c in codes} != {exam_code.lower()}):
            raise ValueError("Bài làm chứa câu hỏi không thuộc bộ đề đang làm.")
        exam_code = codes.pop()
        # Đang có lượt thi mở của đề này thì chỉ được nộp bằng đúng lượt đó: nộp không kèm mã lượt sẽ cho xem
        # đáp án rồi mới nộp bài thật.
        if (user_id and not submission.SessionId and self._session_repo is not None
                and self._session_repo.has_active(int(user_id), exam_code, GRACE_SECONDS)):
            raise ExamSessionConflict("Bạn đang thi thử đề này: hãy nộp bài bằng lượt thi đang mở (hoặc chờ hết giờ).")

        correct_count = 0
        blank_count = 0
        pending = 0
        earned = 0.0
        details: List[dict] = []
        records: List[AnswerRecord] = []
        for question_id, (selected, text) in answers.items():
            question = questions[question_id]
            g = grade(question, selected, text)
            correct_count += g.is_correct
            blank_count += g.blank
            pending += g.pending
            earned += g.earned
            details.append({
                "questionId": question.id,
                "content": question.content,
                "imageUrl": question.image_url,
                "selectedAnswer": g.selected,
                "correctAnswer": question.correct_answer,
                "isCorrect": g.is_correct,
                "explanation": question.explanation,
                "type": question.question_type,
                "options": _options(question),
                "points": question.points,
                "earnedPoints": g.earned,
                "textAnswer": g.text,
                "pending": g.pending,
                "feedback": g.feedback,
            })
            records.append(_snapshot(question, g))

        # Mẫu số là số câu của cả bộ đề (đề tổng hợp làm theo môn thì là số câu của môn đó trong đề):
        # nộp thiếu câu thì các câu không gửi được tính là bỏ trống.
        subjects = {(q.subject_category or "").strip() for q in questions.values()}
        mon = subjects.pop() if len(subjects) == 1 else None  # None: nhiều môn, tính trên cả bộ đề
        total = max(len(details), self._question_repo.count_by_exam_code(exam_code, mon))
        blank_count += total - len(details)
        # Điểm tính trên tổng điểm của cả bộ đề; bài tự luận chưa chấm tạm tính 0 điểm.
        maximum = max(sum(float(q.points) for q in questions.values()),
                      float(self._question_repo.total_points(exam_code, mon)))
        # Lưu môn như bảng Exams: bài gồm nhiều môn ghi "Tổng hợp" để thống kê, bảng thành tích lọc được.
        subject = mon if mon is not None else "Tổng hợp"
        earned = round(earned, 2)
        maximum = round(maximum, 2)
        score = round(min(earned / maximum, 1) * 100, 2) if maximum else 0.0

        result_id, duration, note = None, None, ""
        if user_id and self._result_repo is not None:
            if submission.SessionId:
                session, duration = self._claim_session(submission.SessionId, int(user_id), exam_code)
                try:
                    result_id = self._result_repo.create(
                        ExamAttempt(user_id=int(user_id), exam_code=exam_code, subject_category=subject,
                                    total_questions=total, correct_count=correct_count, blank_count=blank_count,
                                    score_percentage=score, duration_seconds=duration, earned_points=earned,
                                    max_points=maximum, pending_essay=pending),
                    records,
                )
                except Exception:
                    # Không lưu được bài thì mở lại lượt thi để học sinh nộp lại, không khóa lượt mà không có bài.
                    self._session_repo.release(session.id)
                    raise
                try:
                    self._session_repo.attach_result(session.id, result_id)
                except Exception:
                    # Bài đã lưu vào lịch sử, chỉ thiếu liên kết lượt thi -> kết quả: không mở lại lượt
                    # (tránh nộp trùng), chỉ ghi nhật ký để quản trị kiểm tra.
                    log.exception("Không gắn được kết quả %s vào lượt thi %s", result_id, session.id)
            else:
                note = ("Bài làm được chấm nhưng không lưu vào lịch sử vì không có lượt thi "
                        "(hãy bấm Thi thử để bắt đầu một lượt thi).")
        return ExamResult(total_questions=total, correct_count=correct_count, score_percentage=score,
                          details=details, blank_count=blank_count, exam_code=exam_code,
                          subject_category=subject, result_id=result_id, duration_seconds=duration, note=note,
                          earned_points=earned, max_points=maximum, pending_essay=pending)

    # ------------------------------------------------------------ ôn tập
    def check_answer(self, question_id: int, selected: Optional[str], user_id: Optional[int] = None,
                     text: Optional[str] = None) -> dict:
        """Chế độ ôn tập: học sinh đã đăng nhập chọn một đáp án thì mới được chấm câu đó và xem lời giải.

        Đang thi thử một đề mà chưa nộp thì không được dùng API này để xem đáp án của chính đề đó.
        """
        selected = str(selected or "").strip()
        text = str(text or "").strip()
        found = self._question_repo.get_by_ids([int(question_id)])
        if not found:
            raise LookupError("Không tìm thấy câu hỏi.")
        q = found[0]
        if q.question_type == "TN" and selected.upper() not in ANSWERS:
            raise ValueError("Hãy chọn một đáp án A, B, C hoặc D trước khi kiểm tra.")
        if q.question_type == "DS":
            chosen = normalize_true_false(selected)
            if len(chosen) != 4 or set(chosen) - set("DS"):
                raise ValueError("Hãy chọn Đúng hoặc Sai cho cả 4 ý trước khi kiểm tra.")
        if q.question_type == "NG" and not selected:
            raise ValueError("Hãy nhập đáp số trước khi kiểm tra.")
        if q.question_type == "TL" and not text:
            raise ValueError("Hãy viết bài làm trước khi xem gợi ý.")
        if (user_id and self._session_repo is not None
                and self._session_repo.has_active(int(user_id), (q.exam_code or "").strip(), GRACE_SECONDS)):
            raise ExamSessionConflict("Bạn đang thi thử đề này và chưa nộp bài: hãy nộp bài (hoặc chờ hết giờ) "
                                      "rồi mới ôn tập để xem đáp án.")
        g = grade(q, selected, text)
        return {
            "QuestionId": q.id,
            "SelectedAnswer": g.selected,
            "CorrectAnswer": q.correct_answer,
            "IsCorrect": g.is_correct,
            "Explanation": q.explanation,
            "Type": q.question_type,
            "Points": q.points,
            "EarnedPoints": g.earned,
            "Feedback": g.feedback,
            "KeyPoints": q.key_points,
        }

    # ------------------------------------------------------------ lịch sử, thống kê
    def history(self, user_id: int) -> List[dict]:
        return [attempt_to_dict(a) for a in self._result_repo.get_by_user(user_id)]

    def statistics(self, user_id: int) -> dict:
        attempts = self._result_repo.get_by_user(user_id)
        by_subject = {}
        for a in attempts:
            by_subject.setdefault(a.subject_category or "Khác", []).append(a)
        subjects = [dict(Subject=s, **_summary(lst)) for s, lst in sorted(by_subject.items())]
        # 20 lượt gần nhất theo thứ tự thời gian để vẽ biểu đồ tiến bộ.
        recent = [
            {"ExamCode": a.exam_code, "ScorePercentage": a.score_percentage,
             "SubmittedAt": a.submitted_at.isoformat() if a.submitted_at else None}
            for a in reversed(attempts[:20])
        ]
        return {"Summary": _summary(attempts), "BySubject": subjects, "Recent": recent}

    def leaderboard(self, subject: Optional[str] = None, limit: int = 10) -> List[dict]:
        rows = self._result_repo.get_best_per_exam(subject or None, max(1, min(int(limit), 50)))
        # API công khai: chỉ trả mã số và họ tên hiển thị, không trả tên đăng nhập.
        return [dict(attempt_to_dict(a), UserId=a.user_id, Name=a.full_name or "Học sinh") for a in rows]

    def overview(self) -> dict:
        attempts = self._result_repo.get_all()
        by_subject = {}
        for a in attempts:
            by_subject.setdefault(a.subject_category or "Khác", []).append(a)
        return {
            "Summary": dict(_summary(attempts), Students=len({a.user_id for a in attempts})),
            "BySubject": [dict(Subject=s, **_summary(lst)) for s, lst in sorted(by_subject.items())],
            "Recent": [dict(attempt_to_dict(a), Username=a.username, Name=a.full_name or a.username)
                       for a in attempts[:10]],
        }

    def review(self, result_id: int, user_id: int, admin: bool = False) -> dict:
        """Xem lại một lượt làm: chỉ chủ bài làm hoặc admin được xem; nội dung lấy từ bản chụp lúc nộp."""
        attempt = self._result_repo.get_by_id(result_id)
        if attempt is None or (attempt.user_id != int(user_id) and not admin):
            raise LookupError("Không tìm thấy lượt làm bài.")
        answers = self._result_repo.get_answers(result_id)
        # Lượt làm rất cũ (trước khi có bản chụp) thì đọc câu hỏi hiện tại thay thế.
        legacy = [a.question_id for a in answers if not a.content]
        current = {q.id: q for q in self._question_repo.get_by_ids(legacy)} if legacy else {}
        details = []
        for a in answers:
            if a.content:
                src = {"content": a.content, "imageUrl": a.image_url, "correctAnswer": a.correct_answer,
                       "explanation": a.explanation, "options": _options(a)}
            else:
                q = current.get(a.question_id)
                src = {"content": q.content if q else "(Câu hỏi đã bị xóa khỏi ngân hàng đề)",
                       "imageUrl": q.image_url if q else "", "correctAnswer": q.correct_answer if q else "",
                       "explanation": q.explanation if q else "",
                       "options": _options(q) if q else {}}
            details.append(dict(src, questionId=a.question_id, selectedAnswer=a.selected_answer,
                                isCorrect=a.is_correct, type=a.question_type, points=a.points,
                                earnedPoints=a.earned_points, textAnswer=a.text_answer, feedback=a.feedback,
                                gradedByTeacher=a.graded_by_teacher, aiPoints=a.ai_points, aiComment=a.ai_comment,
                                pending=a.question_type == "TL" and bool(a.text_answer) and not a.graded_by_teacher
                                and a.ai_points is None))
        return dict(attempt_to_dict(attempt), Name=attempt.full_name or attempt.username, Details=details)

    # ------------------------------------------------------------ chấm bài tự luận (giáo viên)
    def essays(self, pending_only: bool = True) -> List[dict]:
        return [essay_to_dict(i) for i in self._result_repo.get_essays(pending_only)]

    def grade_essay(self, answer_id: int, points: Optional[float], feedback: Optional[str]) -> dict:
        a = self._result_repo.get_answer(int(answer_id))
        if a is None or a.question_type != "TL" or not a.text_answer:
            raise LookupError("Không tìm thấy bài tự luận cần chấm.")
        if points is None or not 0 <= float(points) <= float(a.points):
            raise ValueError(f"Điểm phải từ 0 đến {float(a.points):g}.")
        feedback = (feedback or "").strip()
        check_length("Nhận xét", feedback, MAX_FEEDBACK)
        earned = round(float(points), 2)
        self._result_repo.grade_answer(a.id, earned, feedback)
        attempt = self._result_repo.get_by_id(a.result_id)
        return dict(attempt_to_dict(attempt), AnswerId=a.id, AnswerPoints=earned)
