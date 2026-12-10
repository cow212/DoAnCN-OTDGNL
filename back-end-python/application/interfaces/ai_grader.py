"""Application: giao diện chấm bài bằng AI. Tầng này không biết đang dùng nhà cung cấp nào."""
from abc import ABC, abstractmethod
from dataclasses import dataclass, field
from typing import List


class AiUnavailable(Exception):
    """Không gọi được AI (chưa cấu hình, hết hạn mức, mất mạng...). Router trả 503."""


@dataclass
class AiItem:
    """Một câu gửi cho AI. KHÔNG kèm tên hay tài khoản của học sinh."""
    number: int
    kind: str
    content: str
    correct_answer: str
    student_answer: str
    points: float
    earned: float
    rubric: str = ""
    explanation: str = ""
    needs_score: bool = False  # câu tự luận cần AI cho điểm


@dataclass
class AiEssayScore:
    number: int
    score: float
    comment: str


@dataclass
class AiReport:
    essays: List[AiEssayScore] = field(default_factory=list)
    summary: str = ""
    strengths: List[str] = field(default_factory=list)
    weaknesses: List[str] = field(default_factory=list)
    advice: List[str] = field(default_factory=list)


class IAiGrader(ABC):
    @abstractmethod
    def is_configured(self) -> bool:
        ...

    @property
    @abstractmethod
    def model(self) -> str:
        ...

    @abstractmethod
    def grade_attempt(self, subject: str, score_note: str, items: List[AiItem]) -> AiReport:
        """Chấm các câu tự luận và viết nhận xét cho cả bài. Lỗi thì ném AiUnavailable."""
        ...
