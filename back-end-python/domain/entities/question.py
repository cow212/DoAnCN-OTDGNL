"""Domain: entity Question (Python convention snake_case)."""
from dataclasses import dataclass


@dataclass
class Question:
    id: int = 0
    content: str = ""
    option_a: str = ""
    option_b: str = ""
    option_c: str = ""
    option_d: str = ""
    correct_answer: str = ""
    subject_category: str = ""
    explanation: str = ""
    exam_code: str = ""
    image_url: str = ""
    # TN trắc nghiệm, DS đúng/sai 4 ý, NG trả lời ngắn, TL tự luận.
    question_type: str = "TN"
    points: float = 1.0
    # Ý chấm tự luận, mỗi dòng: điểm|ý cần có|từ khóa;từ khóa
    key_points: str = ""
