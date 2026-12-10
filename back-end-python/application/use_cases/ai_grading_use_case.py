"""Application use case: AI chấm các câu tự luận và nhận xét một lượt làm bài đã lưu.

Điểm do AI cho được tính vào bài và ghi rõ là "AI chấm"; giáo viên (admin) chấm lại thì điểm giáo viên thay thế.
"""
import json
import threading
from typing import List

from application.interfaces.ai_grader import AiItem, AiUnavailable, IAiGrader
from application.interfaces.repositories import IExamResultRepository
from application.use_cases.exam_use_case import attempt_to_dict
from domain.entities.exam_result import AnswerRecord

MAX_ITEMS = 80          # đề rất dài thì chỉ gửi tự luận và các câu sai
MAX_COMMENT = 2000


def _needs_score(a: AnswerRecord) -> bool:
    return a.question_type == "TL" and bool(a.text_answer) and not a.graded_by_teacher and a.ai_points is None


def _item(number: int, a: AnswerRecord) -> AiItem:
    options = ""
    if a.question_type in ("TN", "DS"):
        options = "\n" + "\n".join(f"{k}. {v}" for k, v in zip("ABCD", (a.option_a, a.option_b, a.option_c, a.option_d)))
    return AiItem(
        number=number, kind=a.question_type, content=a.content + options, correct_answer=a.correct_answer,
        student_answer=a.text_answer if a.question_type == "TL" else a.selected_answer, points=a.points,
        earned=a.earned_points, rubric=a.key_points, explanation=a.explanation, needs_score=_needs_score(a),
    )


# Các lượt làm đang được gửi cho AI (trong một tiến trình máy chủ).
_dang_cham = set()
_dang_cham_khoa = threading.Lock()


class AiGradingUseCase:
    def __init__(self, result_repo: IExamResultRepository, grader: IAiGrader, limiter=None):
        self._results = result_repo
        self._grader = grader
        self._limiter = limiter

    def status(self) -> dict:
        return {"Configured": self._grader.is_configured(), "Model": self._grader.model}

    def grade(self, result_id: int, user_id: int, admin: bool = False) -> dict:
        attempt = self._results.get_by_id(int(result_id))
        if attempt is None or (attempt.user_id != int(user_id) and not admin):
            raise LookupError("Không tìm thấy lượt làm bài.")
        answers: List[AnswerRecord] = self._results.get_answers(attempt.id)
        todo = [a for a in answers if _needs_score(a)]
        # Đã nhận xét và không còn bài chờ chấm: trả kết quả đã lưu, không gọi AI lần nữa.
        if attempt.ai_review and not todo:
            return self._response(attempt.id, cached=True)
        if not answers:
            raise ValueError("Lượt làm này không lưu bài chi tiết nên AI không chấm được.")
        if not self._grader.is_configured():
            raise AiUnavailable("Chưa cấu hình khóa API cho AI. Quản trị viên điền AI_API_KEY vào tệp .env của máy chủ.")
        numbered = list(enumerate(answers, 1))
        if len(numbered) > MAX_ITEMS:
            # Ưu tiên câu tự luận còn chờ chấm, sau đó mới đến các câu sai (để nhận xét).
            numbered = ([(n, a) for n, a in numbered if _needs_score(a)]
                        + [(n, a) for n, a in numbered if not _needs_score(a) and not a.is_correct
                           and a.question_type != "TL"])[:MAX_ITEMS]
        note = (f"đúng {attempt.correct_count}/{attempt.total_questions} câu, bỏ trống {attempt.blank_count}, "
                f"đạt {attempt.score_percentage:g}% (chưa tính các câu đang chờ chấm)")
        with _dang_cham_khoa:
            if attempt.id in _dang_cham:
                raise AiUnavailable("Bài này đang được AI chấm, vui lòng đợi kết quả.")
            _dang_cham.add(attempt.id)
        try:
            # Trừ hạn mức sau khi chắc chắn sẽ gọi AI: bấm lại khi bài đang được chấm không mất lượt.
            if self._limiter is not None and not self._limiter.allow(str(user_id)):
                raise AiUnavailable("Bạn đã nhờ AI chấm quá nhiều lần trong một giờ, vui lòng thử lại sau.")
            report = self._grader.grade_attempt(attempt.subject_category, note, [_item(n, a) for n, a in numbered])

            by_number = {n: a for n, a in numbered if _needs_score(a)}
            scores = []
            for e in report.essays:
                a = by_number.pop(e.number, None)  # chỉ nhận điểm cho đúng câu tự luận đang chờ, mỗi câu một lần
                if a is None:
                    continue
                points = round(min(max(float(e.score), 0.0), float(a.points)), 2)
                scores.append((a.id, points, (e.comment or "").strip()[:MAX_COMMENT]))
            review = {"summary": report.summary, "strengths": report.strengths, "weaknesses": report.weaknesses,
                      "advice": report.advice}
            # AI trả thiếu câu, hoặc đề có hơn MAX_ITEMS câu tự luận: ghi rõ số câu còn chờ; lần nhờ chấm sau
            # chỉ còn các câu này trong danh sách chờ (todo) nên được chấm tiếp, không chấm lại câu đã có điểm.
            con_lai = len(todo) - len(scores)
            if con_lai > 0:
                review["pending"] = con_lai
                review["summary"] = (report.summary or "") + (
                    f" (Còn {con_lai} câu tự luận AI chưa chấm: bấm nhờ AI chấm lần nữa để chấm tiếp.)")
            self._results.save_ai_grading(attempt.id, scores, json.dumps(review, ensure_ascii=False), self._grader.model)
        finally:
            with _dang_cham_khoa:
                _dang_cham.discard(attempt.id)
        return self._response(attempt.id, cached=False)

    def _response(self, result_id: int, cached: bool) -> dict:
        attempt = self._results.get_by_id(result_id)
        essays = [{"AnswerId": a.id, "QuestionId": a.question_id, "Points": a.points, "AiPoints": a.ai_points,
                   "AiComment": a.ai_comment, "EarnedPoints": a.earned_points, "GradedByTeacher": a.graded_by_teacher}
                  for a in self._results.get_answers(result_id) if a.question_type == "TL"]
        return dict(attempt_to_dict(attempt), Essays=essays, Cached=cached)
