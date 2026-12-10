"""Application: repository interfaces (Dependency Inversion).

Tầng Application chỉ biết các interface này; tầng Infrastructure cài đặt chúng bằng SQL Server.
"""
from abc import ABC, abstractmethod
from typing import List, Optional

from domain.entities.exam import Exam
from domain.entities.exam_result import AnswerRecord, EssayItem, ExamAttempt
from domain.entities.exam_session import ExamSession
from domain.entities.guest import ContactRequest, GuestTrial
from domain.entities.question import Question
from domain.entities.user import User


class IUserRepository(ABC):
    @abstractmethod
    def exists_username(self, username: str) -> bool:
        ...

    @abstractmethod
    def create(self, user: User) -> None:
        ...

    @abstractmethod
    def get_by_username(self, username: str) -> Optional[User]:
        ...

    @abstractmethod
    def get_by_id(self, user_id: int) -> Optional[User]:
        ...

    @abstractmethod
    def update_password(self, username: str, new_password: str) -> None:
        ...

    @abstractmethod
    def update_password_by_id(self, user_id: int, new_password: str) -> bool:
        ...

    @abstractmethod
    def get_all(self) -> List[User]:
        ...

    @abstractmethod
    def update_role(self, user_id: int, role: str) -> bool:
        ...

    @abstractmethod
    def delete(self, user_id: int) -> bool:
        ...


class IQuestionRepository(ABC):
    @abstractmethod
    def get_all(self, exam_code: Optional[str] = None) -> List[Question]:
        """Toàn bộ ngân hàng, hoặc chỉ các câu của một bộ đề."""
        ...

    @abstractmethod
    def get_summary(self) -> List[tuple]:
        """(mã câu, mã đề, môn, dạng câu) của mọi câu: đủ để đếm bộ đề mà không tải nội dung."""
        ...

    @abstractmethod
    def create(self, question: Question) -> int:
        ...

    @abstractmethod
    def create_many(self, questions: List[Question]) -> List[int]:
        """Thêm nhiều câu trong MỘT giao dịch: lỗi một câu thì không câu nào được lưu."""
        ...

    @abstractmethod
    def update(self, question_id: int, question: Question) -> bool:
        ...

    @abstractmethod
    def delete(self, question_id: int) -> bool:
        ...

    @abstractmethod
    def get_by_ids(self, ids: List[int]) -> List[Question]:
        ...

    @abstractmethod
    def count_by_exam_code(self, exam_code: str, subject: Optional[str] = None) -> int:
        ...

    @abstractmethod
    def total_points(self, exam_code: str, subject: Optional[str] = None) -> float:
        """Tổng điểm các câu của bộ đề (hoặc của một môn trong đề tổng hợp)."""
        ...


class IExamResultRepository(ABC):
    @abstractmethod
    def create(self, attempt: ExamAttempt, answers: Optional[List[AnswerRecord]] = None) -> int:
        """Lưu lượt làm và bài làm chi tiết (kèm bản chụp câu hỏi) trong cùng một giao dịch."""
        ...

    @abstractmethod
    def get_by_id(self, result_id: int) -> Optional[ExamAttempt]:
        ...

    @abstractmethod
    def get_answers(self, result_id: int) -> List[AnswerRecord]:
        ...

    @abstractmethod
    def get_by_user(self, user_id: int) -> List[ExamAttempt]:
        ...

    @abstractmethod
    def get_essays(self, pending_only: bool = True) -> List[EssayItem]:
        ...

    @abstractmethod
    def get_answer(self, answer_id: int) -> Optional[AnswerRecord]:
        ...

    @abstractmethod
    def grade_answer(self, answer_id: int, earned: float, feedback: str) -> None:
        """Ghi điểm giáo viên chấm và tính lại điểm của cả lượt làm trong cùng một giao dịch."""
        ...

    @abstractmethod
    def save_ai_grading(self, result_id: int, scores: List[tuple], review_json: str, model: str) -> None:
        """scores: (mã câu trong bài làm, điểm, nhận xét). Ghi và tính lại điểm lượt làm trong một giao dịch."""
        ...

    @abstractmethod
    def get_best_per_exam(self, subject: Optional[str] = None, limit: int = 10) -> List[ExamAttempt]:
        ...

    @abstractmethod
    def get_all(self) -> List[ExamAttempt]:
        ...


class IExamSessionRepository(ABC):
    @abstractmethod
    def release(self, session_id: int) -> None:
        """Bỏ đánh dấu đã nộp của lượt chưa gắn kết quả (lưu bài lỗi)."""
        ...

    @abstractmethod
    def open(self, user_id: int, exam_code: str, seconds: int, grace_seconds: int) -> ExamSession:
        """Trả về lượt thi còn mở của người này cho đề này; chưa có thì tạo mới."""
        ...

    @abstractmethod
    def create(self, user_id: int, exam_code: str, seconds: int) -> ExamSession:
        """Mở lượt thi: máy chủ ghi giờ bắt đầu và hạn nộp = giờ bắt đầu + seconds."""
        ...

    @abstractmethod
    def get_by_id(self, session_id: int) -> Optional[ExamSession]:
        ...

    @abstractmethod
    def claim(self, session_id: int, user_id: int, grace_seconds: int) -> Optional[ExamSession]:
        """Đánh dấu đã nộp nếu lượt thi của đúng người, chưa nộp và còn hạn (cộng thời gian ân hạn).

        Trả về None nếu không nhận được (đã nộp, hết hạn, hoặc không phải của người này).
        """
        ...

    @abstractmethod
    def attach_result(self, session_id: int, result_id: int) -> None:
        ...

    @abstractmethod
    def has_active(self, user_id: int, exam_code: str, grace_seconds: int) -> bool:
        """Người này đang có lượt thi thử của đề này chưa nộp và còn trong hạn hay không."""
        ...


class IExamRepository(ABC):
    @abstractmethod
    def get_all(self) -> List[Exam]:
        ...

    @abstractmethod
    def get_by_code(self, exam_code: str) -> Optional[Exam]:
        ...

    @abstractmethod
    def get_by_id(self, exam_id: int) -> Optional[Exam]:
        ...

    @abstractmethod
    def create(self, exam: Exam) -> int:
        ...

    @abstractmethod
    def update(self, exam_id: int, exam: Exam) -> bool:
        ...

    @abstractmethod
    def delete(self, exam_id: int) -> bool:
        ...

    @abstractmethod
    def ensure(self, exam_code: str, subject: str, new_questions: int = 1) -> None:
        ...


class IGuestTrialRepository(ABC):
    @abstractmethod
    def create(self, token: str, full_name: str, phone: str, exam_code: str, seconds: int) -> GuestTrial:
        ...

    @abstractmethod
    def get_by_token(self, token: str) -> Optional[GuestTrial]:
        ...

    @abstractmethod
    def finish(self, trial_id: int, grace_seconds: int, earned: float, maximum: float, score: float) -> bool:
        """Ghi kết quả nếu chưa nộp và còn hạn; trả về False nếu không ghi được."""
        ...

    @abstractmethod
    def get_all(self) -> List[GuestTrial]:
        ...


class IContactRepository(ABC):
    @abstractmethod
    def create(self, contact: ContactRequest) -> int:
        ...

    @abstractmethod
    def get_all(self) -> List[ContactRequest]:
        ...

    @abstractmethod
    def set_handled(self, contact_id: int, handled: bool) -> bool:
        ...

    @abstractmethod
    def delete(self, contact_id: int) -> bool:
        ...


class IRoadmapRepository(ABC):
    """Lưu/đọc lộ trình ôn thi AI của người học."""

    @abstractmethod
    def save(self, username: str, target_score: float, exam_date: str,
             source: str, plan_json: str) -> None:
        ...

    @abstractmethod
    def get_latest(self, username: str) -> Optional[dict]:
        ...
