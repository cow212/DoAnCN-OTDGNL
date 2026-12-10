"""Domain: một lượt làm bài đã nộp (bảng ExamResults) và từng câu đã làm (bảng ExamResultAnswers)."""
from dataclasses import dataclass
from datetime import datetime
from typing import Optional


@dataclass
class ExamAttempt:
    id: int = 0
    user_id: int = 0
    exam_code: str = ""
    subject_category: str = ""
    total_questions: int = 0
    correct_count: int = 0
    blank_count: int = 0
    score_percentage: float = 0.0
    duration_seconds: Optional[int] = None
    submitted_at: Optional[datetime] = None
    # Chỉ có khi đọc kèm bảng Users (bảng thành tích, trang quản lý).
    username: str = ""
    full_name: str = ""
    # Chấm theo điểm; pending_essay là số bài tự luận còn chờ giáo viên chấm.
    earned_points: Optional[float] = None
    max_points: Optional[float] = None
    pending_essay: int = 0
    # Nhận xét của AI cho cả bài (chuỗi JSON) và mô hình đã dùng.
    ai_review: str = ""
    ai_model: str = ""


@dataclass
class AnswerRecord:
    """Một câu trong bài làm, kèm bản chụp nội dung câu hỏi tại lúc nộp.

    Nhờ bản chụp, trang xem lại vẫn hiện đúng đề đã làm dù sau đó câu hỏi bị sửa hoặc xóa.
    """
    question_id: int
    selected_answer: str
    is_correct: bool
    content: str = ""
    option_a: str = ""
    option_b: str = ""
    option_c: str = ""
    option_d: str = ""
    correct_answer: str = ""
    explanation: str = ""
    image_url: str = ""
    question_type: str = "TN"
    points: float = 1.0
    earned_points: float = 0.0
    text_answer: str = ""
    feedback: str = ""
    key_points: str = ""
    graded_by_teacher: bool = False
    ai_points: Optional[float] = None
    ai_comment: str = ""
    id: int = 0
    result_id: int = 0


@dataclass
class EssayItem:
    """Một bài tự luận kèm thông tin người làm (trang chấm bài của giáo viên)."""
    answer: AnswerRecord
    exam_code: str = ""
    username: str = ""
    full_name: str = ""
    submitted_at: Optional[datetime] = None
