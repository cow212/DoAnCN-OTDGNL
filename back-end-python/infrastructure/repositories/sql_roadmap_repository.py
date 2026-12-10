"""Infrastructure: SQL Server implementation của IRoadmapRepository."""
import json
from typing import Optional

from application.interfaces.repositories import IRoadmapRepository
from infrastructure.db.connection import get_db

_CREATE_TABLE_SQL = """
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Roadmaps' AND schema_id = SCHEMA_ID('dbo'))
    CREATE TABLE dbo.Roadmaps (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Username NVARCHAR(100) NOT NULL,
        TargetScore FLOAT NOT NULL,
        ExamDate DATE NOT NULL,
        Source NVARCHAR(20) NOT NULL,
        PlanJson NVARCHAR(MAX) NOT NULL,
        CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME()
    )
"""

_CREATE_INDEX_SQL = """
IF NOT EXISTS (SELECT * FROM sys.indexes
               WHERE name = 'IX_Roadmaps_Username' AND object_id = OBJECT_ID('dbo.Roadmaps'))
    CREATE INDEX IX_Roadmaps_Username ON dbo.Roadmaps (Username, Id DESC)
"""


class SqlRoadmapRepository(IRoadmapRepository):
    def __init__(self):
        # Tự khởi tạo bảng nếu chưa có; nếu DB đang tắt thì tắt luôn tính năng lưu
        # nhưng endpoint vẫn trả lộ trình trực tiếp (fallback về client).
        self._db_ready = False
        try:
            with get_db() as conn:
                cur = conn.cursor()
                cur.execute(_CREATE_TABLE_SQL)
                cur.execute(_CREATE_INDEX_SQL)
            self._db_ready = True
        except Exception:
            self._db_ready = False

    def save(self, username: str, target_score: float, exam_date: str,
             source: str, plan_json: str) -> None:
        if not self._db_ready or not username:
            return
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute(
                "INSERT INTO dbo.Roadmaps (Username, TargetScore, ExamDate, Source, PlanJson) "
                "VALUES (?, ?, ?, ?, ?)",
                username,
                float(target_score),
                exam_date,
                source,
                plan_json,
            )

    def get_latest(self, username: str) -> Optional[dict]:
        if not self._db_ready or not username:
            return None
        with get_db() as conn:
            cur = conn.cursor()
            cur.execute(
                "SELECT TOP (1) Username, TargetScore, ExamDate, Source, PlanJson, CreatedAt "
                "FROM dbo.Roadmaps WHERE Username = ? ORDER BY Id DESC",
                username,
            )
            row = cur.fetchone()
        if row is None:
            return None

        plan = None
        try:
            plan = json.loads(row[4])
        except (json.JSONDecodeError, TypeError, ValueError):
            plan = None
        if plan is None:
            return None

        exam_date = row[2]
        created_at = row[5]
        return {
            "Username": row[0],
            "TargetScore": float(row[1]),
            "ExamDate": exam_date.isoformat() if hasattr(exam_date, "isoformat") else str(exam_date),
            "Source": row[3],
            "Plan": plan,
            "CreatedAt": created_at.isoformat() if hasattr(created_at, "isoformat") else str(created_at),
        }
