"""Infrastructure: SQL Server cho thi thử của khách (GuestTrials) và đăng ký tư vấn (ContactRequests)."""
from typing import List, Optional

from application.interfaces.repositories import IContactRepository, IGuestTrialRepository
from domain.entities.guest import ContactRequest, GuestTrial
from infrastructure.db.connection import get_db

_TRIAL = ("Id, Token, FullName, Phone, ExamCode, StartedAt, DeadlineAt, SubmittedAt, EarnedPoints, MaxPoints, "
          "ScorePercentage, SYSDATETIME()")


def _row_to_trial(r) -> GuestTrial:
    num = lambda v: float(v) if v is not None else None
    return GuestTrial(id=int(r[0]), token=r[1], full_name=r[2] or "", phone=r[3] or "", exam_code=r[4] or "",
                      started_at=r[5], deadline_at=r[6], submitted_at=r[7], earned_points=num(r[8]),
                      max_points=num(r[9]), score_percentage=num(r[10]), server_now=r[11])


class SqlGuestTrialRepository(IGuestTrialRepository):
    def create(self, token: str, full_name: str, phone: str, exam_code: str, seconds: int) -> GuestTrial:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute(
                "INSERT INTO GuestTrials (Token, FullName, Phone, ExamCode, StartedAt, DeadlineAt) "
                "VALUES (?, ?, ?, ?, SYSDATETIME(), DATEADD(SECOND, ?, SYSDATETIME()))",
                token, full_name, phone or None, exam_code, int(seconds),
            )
            cur.execute("SELECT " + _TRIAL + " FROM GuestTrials WHERE Token = ?", token)
            return _row_to_trial(cur.fetchone())

    def get_by_token(self, token: str) -> Optional[GuestTrial]:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute("SELECT " + _TRIAL + " FROM GuestTrials WHERE Token = ?", token)
            row = cur.fetchone()
        return _row_to_trial(row) if row else None

    def finish(self, trial_id: int, grace_seconds: int, earned: float, maximum: float, score: float) -> bool:
        # Một câu UPDATE có điều kiện: chỉ nộp được một lần và còn trong hạn.
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute(
                "UPDATE GuestTrials SET SubmittedAt = SYSDATETIME(), EarnedPoints = ?, MaxPoints = ?, "
                "ScorePercentage = ? WHERE Id = ? AND SubmittedAt IS NULL AND SYSDATETIME() <= DATEADD(SECOND, ?, DeadlineAt)",
                earned, maximum, score, int(trial_id), int(grace_seconds),
            )
            return cur.rowcount == 1

    def get_all(self) -> List[GuestTrial]:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute("SELECT TOP (500) " + _TRIAL + " FROM GuestTrials ORDER BY StartedAt DESC, Id DESC")
            return [_row_to_trial(r) for r in cur.fetchall()]


class SqlContactRepository(IContactRepository):
    def create(self, c: ContactRequest) -> int:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute(
                "INSERT INTO ContactRequests (FullName, Phone, ExamType, Note) OUTPUT INSERTED.Id VALUES (?, ?, ?, ?)",
                c.full_name, c.phone, c.exam_type, c.note,
            )
            return int(cur.fetchone()[0])

    def get_all(self) -> List[ContactRequest]:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute("SELECT TOP (500) Id, FullName, Phone, ExamType, Note, CreatedAt, Handled "
                        "FROM ContactRequests ORDER BY Handled, CreatedAt DESC, Id DESC")
            return [ContactRequest(id=int(r[0]), full_name=r[1], phone=r[2], exam_type=r[3] or "", note=r[4] or "",
                                   created_at=r[5], handled=bool(r[6])) for r in cur.fetchall()]

    def set_handled(self, contact_id: int, handled: bool) -> bool:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute("UPDATE ContactRequests SET Handled = ? WHERE Id = ?", 1 if handled else 0, int(contact_id))
            return cur.rowcount > 0

    def delete(self, contact_id: int) -> bool:
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute("DELETE FROM ContactRequests WHERE Id = ?", int(contact_id))
            return cur.rowcount > 0
