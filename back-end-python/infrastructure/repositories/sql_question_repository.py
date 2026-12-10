"""Infrastructure: SQL Server implementation of IQuestionRepository."""
from typing import List, Optional

from application.interfaces.repositories import IQuestionRepository
from domain.entities.question import Question
from infrastructure.db.connection import get_db


class SqlQuestionRepository(IQuestionRepository):
    _COLUMNS = [
        "Id", "Content", "OptionA", "OptionB", "OptionC", "OptionD",
        "CorrectAnswer", "SubjectCategory", "Explanation", "ExamCode", "ImageUrl",
        "QuestionType", "Points", "KeyPoints",
    ]
    # Các cột ghi được (mọi cột trừ Id), cùng thứ tự với _values()
    _INSERT = (f"INSERT INTO Questions ({', '.join(_COLUMNS[1:])}) OUTPUT INSERTED.Id "
               f"VALUES ({', '.join('?' * len(_COLUMNS[1:]))})")
    _UPDATE = f"UPDATE Questions SET {'=?, '.join(_COLUMNS[1:])}=? WHERE Id=?"

    @staticmethod
    def _values(q: Question) -> tuple:
        return (q.content, q.option_a, q.option_b, q.option_c, q.option_d, q.correct_answer,
                q.subject_category, q.explanation, q.exam_code or None, q.image_url or None,
                q.question_type or "TN", q.points or 1, q.key_points or None)

    def _insert(self, cur, q: Question) -> int:
        cur.execute(self._INSERT, self._values(q))
        row = cur.fetchone()
        return int(row[0]) if row and row[0] is not None else 0

    def _row_to_question(self, row) -> Question:
        data = dict(zip(self._COLUMNS, row))
        return Question(
            id=int(data["Id"]),
            content=data["Content"] or "",
            option_a=data["OptionA"] or "",
            option_b=data["OptionB"] or "",
            option_c=data["OptionC"] or "",
            option_d=data["OptionD"] or "",
            correct_answer=data["CorrectAnswer"] or "",
            subject_category=data["SubjectCategory"] or "",
            explanation=data["Explanation"] or "",
            exam_code=data.get("ExamCode") or "",
            image_url=data.get("ImageUrl") or "",
            question_type=data.get("QuestionType") or "TN",
            points=float(data.get("Points") or 1),
            key_points=data.get("KeyPoints") or "",
        )

    def get_all(self, exam_code: Optional[str] = None) -> List[Question]:
        code = (exam_code or "").strip() or None
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute(f"SELECT {', '.join(self._COLUMNS)} FROM Questions WHERE (? IS NULL OR LTRIM(RTRIM(ExamCode)) = ?) ORDER BY Id",
                        code, code)
            return [self._row_to_question(row) for row in cur.fetchall()]

    def get_summary(self) -> List[tuple]:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute("SELECT Id, ExamCode, SubjectCategory, QuestionType FROM Questions ORDER BY Id")
            return [(int(r[0]), r[1] or "", r[2] or "", r[3] or "TN") for r in cur.fetchall()]

    def create(self, question: Question) -> int:
        with get_db() as conn:
            return self._insert(conn.cursor(), question)

    def create_many(self, questions: List[Question]) -> List[int]:
        # Cả lô ghi trong MỘT giao dịch (get_db tự rollback khi lỗi): không có chuyện lưu được một nửa.
        with get_db() as conn:
            cur = conn.cursor()
            return [self._insert(cur, q) for q in questions]

    def update(self, question_id: int, question: Question) -> bool:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute(self._UPDATE, self._values(question) + (question_id,))
            return cur.rowcount > 0

    def delete(self, question_id: int) -> bool:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute("DELETE FROM Questions WHERE Id = ?", question_id)
            return cur.rowcount > 0

    def get_by_ids(self, ids: List[int]) -> List[Question]:
        if not ids:
            return []
        placeholders = ", ".join("?" for _ in ids)
        sql = f"SELECT {', '.join(self._COLUMNS)} FROM Questions WHERE Id IN ({placeholders})"
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute(sql, *ids)
            return [self._row_to_question(row) for row in cur.fetchall()]

    def count_by_exam_code(self, exam_code: str, subject: Optional[str] = None) -> int:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute(
                "SELECT COUNT(*) FROM Questions WHERE LTRIM(RTRIM(ExamCode)) = ? AND (? IS NULL OR SubjectCategory = ?)",
                exam_code.strip(), subject, subject,
            )
            return int(cur.fetchone()[0] or 0)

    def total_points(self, exam_code: str, subject: Optional[str] = None) -> float:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute(
                "SELECT SUM(Points) FROM Questions WHERE LTRIM(RTRIM(ExamCode)) = ? AND (? IS NULL OR SubjectCategory = ?)",
                exam_code.strip(), subject, subject,
            )
            return float(cur.fetchone()[0] or 0)
