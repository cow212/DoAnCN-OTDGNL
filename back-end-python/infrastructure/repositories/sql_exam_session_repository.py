"""Infrastructure: SQL Server implementation of IExamSessionRepository (bảng ExamSessions).

Mọi mốc thời gian lấy theo đồng hồ của SQL Server (SYSDATETIME), không lấy giờ do trình duyệt gửi lên.
"""
from typing import Optional

from application.interfaces.repositories import IExamSessionRepository
from domain.entities.exam_session import ExamSession
from infrastructure.db.connection import get_db

_COLUMNS = "Id, UserId, ExamCode, StartedAt, DeadlineAt, SubmittedAt, ResultId, SYSDATETIME()"


def _row_to_session(row) -> ExamSession:
    return ExamSession(
        id=int(row[0]),
        user_id=int(row[1]),
        exam_code=row[2] or "",
        started_at=row[3],
        deadline_at=row[4],
        submitted_at=row[5],
        result_id=int(row[6]) if row[6] is not None else None,
        server_now=row[7],
    )


def _insert(cur, user_id: int, exam_code: str, seconds: int) -> int:
    cur.execute(
        "INSERT INTO ExamSessions (UserId, ExamCode, StartedAt, DeadlineAt) OUTPUT INSERTED.Id "
        "VALUES (?, ?, SYSDATETIME(), DATEADD(SECOND, ?, SYSDATETIME()))",
        int(user_id), exam_code, int(seconds),
    )
    return int(cur.fetchone()[0])


def _select(cur, session_id: int) -> Optional[ExamSession]:
    cur.execute("SELECT " + _COLUMNS + " FROM ExamSessions WHERE Id = ?", int(session_id))
    row = cur.fetchone()
    return _row_to_session(row) if row else None


class SqlExamSessionRepository(IExamSessionRepository):
    def create(self, user_id: int, exam_code: str, seconds: int) -> ExamSession:
        with get_db() as conn:
            cur = conn.cursor()
            return _select(cur, _insert(cur, user_id, exam_code, seconds))

    def open(self, user_id: int, exam_code: str, seconds: int, grace_seconds: int) -> ExamSession:
        # Tìm và tạo trong cùng một giao dịch, khóa khoảng khóa (UPDLOCK, HOLDLOCK) để hai yêu cầu đến cùng lúc
        # không tạo ra hai lượt.
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute(
                "SELECT TOP 1 Id FROM ExamSessions WITH (UPDLOCK, HOLDLOCK) "
                "WHERE UserId = ? AND ExamCode = ? AND SubmittedAt IS NULL "
                "AND SYSDATETIME() <= DATEADD(SECOND, ?, DeadlineAt) ORDER BY Id DESC",
                int(user_id), exam_code, int(grace_seconds),
            )
            row = cur.fetchone()
            session_id = int(row[0]) if row else _insert(cur, user_id, exam_code, seconds)
            return _select(cur, session_id)

    def get_by_id(self, session_id: int) -> Optional[ExamSession]:
        with get_db() as conn:
            return _select(conn.cursor(), session_id)

    def claim(self, session_id: int, user_id: int, grace_seconds: int) -> Optional[ExamSession]:
        # Một câu UPDATE có điều kiện: hai lần nộp cùng lúc thì chỉ một lần nhận được lượt thi.
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute(
                "UPDATE ExamSessions SET SubmittedAt = SYSDATETIME() "
                "WHERE Id = ? AND UserId = ? AND SubmittedAt IS NULL "
                "AND SYSDATETIME() <= DATEADD(SECOND, ?, DeadlineAt)",
                int(session_id), int(user_id), int(grace_seconds),
            )
            if cur.rowcount != 1:
                return None
            return _select(cur, session_id)

    def has_active(self, user_id: int, exam_code: str, grace_seconds: int) -> bool:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute(
                "SELECT COUNT(*) FROM ExamSessions WHERE UserId = ? AND ExamCode = ? AND SubmittedAt IS NULL "
                "AND SYSDATETIME() <= DATEADD(SECOND, ?, DeadlineAt)",
                int(user_id), exam_code, int(grace_seconds),
            )
            return int(cur.fetchone()[0] or 0) > 0

    def release(self, session_id: int) -> None:
        with get_db() as conn:
            conn.cursor().execute("UPDATE ExamSessions SET SubmittedAt = NULL WHERE Id = ? AND ResultId IS NULL",
                                  int(session_id))

    def attach_result(self, session_id: int, result_id: int) -> None:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute("UPDATE ExamSessions SET ResultId = ? WHERE Id = ? AND SubmittedAt IS NOT NULL AND ResultId IS NULL",
                        int(result_id), int(session_id))
            if cur.rowcount != 1:  # không cập nhật được dòng nào: báo lỗi để use case ghi nhật ký
                raise RuntimeError(f"Không gắn được kết quả {result_id} vào lượt thi {session_id}.")
