"""Domain: lượt thi thử của khách (bảng GuestTrials) và đăng ký nhận tư vấn (bảng ContactRequests)."""
from dataclasses import dataclass
from datetime import datetime
from typing import Optional


@dataclass
class GuestTrial:
    id: int = 0
    token: str = ""
    full_name: str = ""
    phone: str = ""
    exam_code: str = ""
    started_at: Optional[datetime] = None
    deadline_at: Optional[datetime] = None
    submitted_at: Optional[datetime] = None
    earned_points: Optional[float] = None
    max_points: Optional[float] = None
    score_percentage: Optional[float] = None
    # Giờ hiện tại của máy chủ CSDL lúc đọc.
    server_now: Optional[datetime] = None


@dataclass
class ContactRequest:
    id: int = 0
    full_name: str = ""
    phone: str = ""
    exam_type: str = ""
    note: str = ""
    created_at: Optional[datetime] = None
    handled: bool = False
