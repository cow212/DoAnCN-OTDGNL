"""Infrastructure: SQL Server implementation of IExamResultRepository (bảng ExamResults, ExamResultAnswers)."""
from typing import List, Optional

from application.interfaces.repositories import IExamResultRepository
from domain.entities.exam_result import AnswerRecord, EssayItem, ExamAttempt
from infrastructure.db.connection import get_db

_COLUMNS = (
    "r.Id, r.UserId, r.ExamCode, r.SubjectCategory, r.TotalQuestions, r.CorrectCount, "
    "r.BlankCount, r.ScorePercentage, r.DurationSeconds, r.SubmittedAt, u.Username, u.FullName, "
    "r.EarnedPoints, r.MaxPoints, r.PendingEssay, r.AiReview, r.AiModel"
)
_FROM = " FROM ExamResults r JOIN Users u ON u.Id = r.UserId"
_ANSWER_COLUMNS = ("QuestionId, SelectedAnswer, IsCorrect, QuestionContent, OptionA, OptionB, OptionC, OptionD, "
                   "CorrectAnswer, Explanation, ImageUrl, QuestionType, Points, EarnedPoints, TextAnswer, Feedback, "
                   "KeyPoints, GradedByTeacher, AiPoints, AiComment")
_ANSWER_SELECT = ", ".join("a." + c.strip() for c in _ANSWER_COLUMNS.split(",")) + ", a.Id, a.ResultId"


def _row_to_attempt(row) -> ExamAttempt:
    return ExamAttempt(
        id=int(row[0]),
        user_id=int(row[1]),
        exam_code=row[2] or "",
        subject_category=row[3] or "",
        total_questions=int(row[4]),
        correct_count=int(row[5]),
        blank_count=int(row[6] or 0),
        score_percentage=float(row[7]),
        duration_seconds=row[8],
        submitted_at=row[9],
        username=row[10] or "",
        full_name=row[11] or "",
        earned_points=float(row[12]) if row[12] is not None else None,
        max_points=float(row[13]) if row[13] is not None else None,
        pending_essay=int(row[14] or 0),
        ai_review=row[15] or "",
        ai_model=row[16] or "",
    )


def _row_to_answer(r) -> AnswerRecord:
    """Hàng theo thứ tự _ANSWER_SELECT."""
    return AnswerRecord(question_id=int(r[0]), selected_answer=r[1] or "", is_correct=bool(r[2]), content=r[3] or "",
                        option_a=r[4] or "", option_b=r[5] or "", option_c=r[6] or "", option_d=r[7] or "",
                        correct_answer=r[8] or "", explanation=r[9] or "", image_url=r[10] or "",
                        question_type=r[11] or "TN", points=float(r[12] or 1),
                        earned_points=float(r[13] or 0), text_answer=r[14] or "", feedback=r[15] or "",
                        key_points=r[16] or "", graded_by_teacher=bool(r[17]),
                        ai_points=float(r[18]) if r[18] is not None else None, ai_comment=r[19] or "",
                        id=int(r[20]), result_id=int(r[21]))


class SqlExamResultRepository(IExamResultRepository):
    def create(self, attempt: ExamAttempt, answers: Optional[List[AnswerRecord]] = None) -> int:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute(
                "INSERT INTO ExamResults (UserId, ExamCode, SubjectCategory, TotalQuestions, CorrectCount, "
                "BlankCount, ScorePercentage, DurationSeconds, EarnedPoints, MaxPoints, PendingEssay) "
                "OUTPUT INSERTED.Id VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
                attempt.user_id,
                attempt.exam_code,
                attempt.subject_category,
                attempt.total_questions,
                attempt.correct_count,
                attempt.blank_count,
                attempt.score_percentage,
                attempt.duration_seconds,
                attempt.earned_points,
                attempt.max_points,
                attempt.pending_essay,
            )
            result_id = int(cur.fetchone()[0])
            # Lượt làm và bài làm chi tiết (kèm bản chụp câu hỏi) ghi trong cùng một giao dịch.
            if answers:
                cur.executemany(
                    "INSERT INTO ExamResultAnswers (ResultId, " + _ANSWER_COLUMNS + ") "
                    "VALUES (" + ", ".join("?" * 21) + ")",
                    [(result_id, a.question_id, a.selected_answer or "", 1 if a.is_correct else 0, a.content,
                      a.option_a, a.option_b, a.option_c, a.option_d, a.correct_answer, a.explanation,
                      a.image_url or None, a.question_type, a.points, a.earned_points, a.text_answer or None,
                      a.feedback or None, a.key_points or None, 0, None, None) for a in answers],
                )
            return result_id

    def get_by_user(self, user_id: int) -> List[ExamAttempt]:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute("SELECT " + _COLUMNS + _FROM + " WHERE r.UserId = ? ORDER BY r.SubmittedAt DESC, r.Id DESC", user_id)
            return [_row_to_attempt(r) for r in cur.fetchall()]

    def get_best_per_exam(self, subject: Optional[str] = None, limit: int = 10) -> List[ExamAttempt]:
        # Mỗi học sinh chỉ lấy lượt điểm cao nhất của mỗi bộ đề; bằng điểm thì ai nộp trước xếp trên.
        sql = (
            "WITH x AS (SELECT " + _COLUMNS + ", ROW_NUMBER() OVER (PARTITION BY r.UserId, r.ExamCode "
            "ORDER BY r.ScorePercentage DESC, r.SubmittedAt, r.Id) AS rn" + _FROM +
            " WHERE (? IS NULL OR r.SubjectCategory = ?)) "
            "SELECT TOP (?) Id, UserId, ExamCode, SubjectCategory, TotalQuestions, CorrectCount, BlankCount, "
            "ScorePercentage, DurationSeconds, SubmittedAt, Username, FullName, EarnedPoints, MaxPoints, PendingEssay, "
            "AiReview, AiModel "
            "FROM x WHERE rn = 1 "
            "ORDER BY ScorePercentage DESC, SubmittedAt"
        )
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute(sql, subject, subject, int(limit))
            return [_row_to_attempt(r) for r in cur.fetchall()]

    def get_all(self) -> List[ExamAttempt]:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute("SELECT " + _COLUMNS + _FROM + " ORDER BY r.SubmittedAt DESC, r.Id DESC")
            return [_row_to_attempt(r) for r in cur.fetchall()]

    def get_by_id(self, result_id: int) -> Optional[ExamAttempt]:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute("SELECT " + _COLUMNS + _FROM + " WHERE r.Id = ?", result_id)
            row = cur.fetchone()
        return _row_to_attempt(row) if row else None

    def get_answers(self, result_id: int) -> List[AnswerRecord]:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute("SELECT " + _ANSWER_SELECT + " FROM ExamResultAnswers a WHERE a.ResultId = ? ORDER BY a.Id",
                        result_id)
            return [_row_to_answer(r) for r in cur.fetchall()]

    def get_answer(self, answer_id: int) -> Optional[AnswerRecord]:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute("SELECT " + _ANSWER_SELECT + " FROM ExamResultAnswers a WHERE a.Id = ?", int(answer_id))
            row = cur.fetchone()
        return _row_to_answer(row) if row else None

    def get_essays(self, pending_only: bool = True) -> List[EssayItem]:
        sql = ("SELECT TOP (300) " + _ANSWER_SELECT + ", r.ExamCode, u.Username, u.FullName, r.SubmittedAt "
               "FROM ExamResultAnswers a JOIN ExamResults r ON r.Id = a.ResultId JOIN Users u ON u.Id = r.UserId "
               "WHERE a.QuestionType = N'TL' AND a.TextAnswer IS NOT NULL AND (? = 0 OR a.GradedByTeacher = 0) "
               "ORDER BY a.GradedByTeacher, r.SubmittedAt DESC, a.Id")
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute(sql, 1 if pending_only else 0)
            return [EssayItem(answer=_row_to_answer(r[:22]), exam_code=r[22] or "", username=r[23] or "",
                              full_name=r[24] or "", submitted_at=r[25]) for r in cur.fetchall()]

    def grade_answer(self, answer_id: int, earned: float, feedback: str) -> None:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute(
                "UPDATE ExamResultAnswers SET EarnedPoints = ?, Feedback = ?, GradedByTeacher = 1, "
                "IsCorrect = CASE WHEN ? >= Points THEN 1 ELSE 0 END WHERE Id = ?",
                earned, feedback or None, earned, int(answer_id),
            )
            self._recompute(cur, "(SELECT ResultId FROM ExamResultAnswers WHERE Id = ?)", int(answer_id))

    @staticmethod
    def _recompute(cur, result_sql: str, key: int) -> None:
        """Tính lại điểm cả lượt làm từ các câu đã lưu."""
        cur.execute(
            "UPDATE r SET r.EarnedPoints = s.Earned, r.CorrectCount = s.Correct, r.PendingEssay = s.Pending, "
            "r.ScorePercentage = CASE WHEN r.MaxPoints > 0 THEN "
            "CASE WHEN s.Earned >= r.MaxPoints THEN 100 ELSE ROUND(s.Earned * 100.0 / r.MaxPoints, 2) END ELSE 0 END "
            "FROM ExamResults r JOIN (SELECT ResultId, SUM(ISNULL(EarnedPoints, 0)) AS Earned, "
            "SUM(CASE WHEN IsCorrect = 1 THEN 1 ELSE 0 END) AS Correct, "
            "SUM(CASE WHEN QuestionType = N'TL' AND TextAnswer IS NOT NULL AND GradedByTeacher = 0 AND AiPoints IS NULL "
            "THEN 1 ELSE 0 END) AS Pending FROM ExamResultAnswers WHERE ResultId = " + result_sql + " "
            "GROUP BY ResultId) s ON s.ResultId = r.Id WHERE r.Id = " + result_sql,
            key, key,
        )

    def save_ai_grading(self, result_id: int, scores: List[tuple], review_json: str, model: str) -> None:
        with get_db() as conn:
            cur = conn.cursor()
            for answer_id, points, comment in scores:
                # Câu giáo viên đã chấm thì giữ nguyên điểm giáo viên.
                cur.execute(
                    "UPDATE ExamResultAnswers SET AiPoints = ?, AiComment = ?, EarnedPoints = ?, "
                    "IsCorrect = CASE WHEN ? >= Points THEN 1 ELSE 0 END "
                    "WHERE Id = ? AND ResultId = ? AND GradedByTeacher = 0",
                    points, comment or None, points, points, int(answer_id), int(result_id),
                )
            cur.execute("UPDATE ExamResults SET AiReview = ?, AiModel = ?, AiReviewedAt = SYSDATETIME() WHERE Id = ?",
                        review_json, model, int(result_id))
            self._recompute(cur, "?", int(result_id))
