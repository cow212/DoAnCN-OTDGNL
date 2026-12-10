"""Domain: một lượt thi thử đang làm (bảng ExamSessions).

Máy chủ ghi giờ bắt đầu và hạn nộp khi học sinh bấm "Thi thử"; lúc nộp bài máy chủ tự so với giờ của nó,
không tin thời gian do trình duyệt gửi lên.
"""
from dataclasses import dataclass
from datetime import datetime
from typing import Optional


@dataclass
class ExamSession:
    id: int = 0
    user_id: int = 0
    exam_code: str = ""
    started_at: Optional[datetime] = None
    deadline_at: Optional[datetime] = None
    submitted_at: Optional[datetime] = None
    result_id: Optional[int] = None
    # Giờ của máy chủ CSDL tại lúc đọc bản ghi (để trình duyệt tính số giây còn lại).
    server_now: Optional[datetime] = None
