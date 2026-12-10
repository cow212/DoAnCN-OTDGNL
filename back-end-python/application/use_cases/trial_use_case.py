"""Application use case cho thi thử không cần tài khoản (chỉ với bộ đề được đánh dấu IsTrial)."""
import secrets
from datetime import timedelta
from typing import List

from application.dto.exam import ExamSubmissionDto
from application.dto.trial import StartTrialDto, SubmitTrialDto
from application.interfaces.repositories import IExamRepository, IGuestTrialRepository
from application.rules import MAX_FULLNAME, check_length, normalize_phone
from application.use_cases.exam_use_case import GRACE_SECONDS, ExamSessionConflict, ExamUseCase, result_to_dict
from domain.entities.guest import GuestTrial


def trial_to_dict(t: GuestTrial) -> dict:
    return {
        "Id": t.id,
        "FullName": t.full_name,
        "Phone": t.phone,
        "ExamCode": t.exam_code,
        "StartedAt": t.started_at.isoformat() if t.started_at else None,
        "SubmittedAt": t.submitted_at.isoformat() if t.submitted_at else None,
        "EarnedPoints": t.earned_points,
        "MaxPoints": t.max_points,
        "ScorePercentage": t.score_percentage,
    }


class TrialUseCase:
    def __init__(self, trial_repo: IGuestTrialRepository, exam_repo: IExamRepository, exam_use_case: ExamUseCase):
        self._trial_repo = trial_repo
        self._exam_repo = exam_repo
        self._exams = exam_use_case

    def start(self, dto: StartTrialDto) -> dict:
        name = " ".join((dto.FullName or "").split())
        if not name:
            raise ValueError("Vui lòng nhập họ và tên.")
        check_length("Họ tên", name, MAX_FULLNAME)
        phone = normalize_phone(dto.Phone, required=False)
        code = (dto.ExamCode or "").strip()
        exam = self._exam_repo.get_by_code(code) if code else None
        if exam is None:
            raise LookupError("Không tìm thấy bộ đề.")
        if not exam.is_trial:
            raise PermissionError("Đề này cần đăng nhập mới thi được. Hãy chọn một đề thi thử miễn phí không cần tài khoản.")
        if not exam.question_count:
            raise ValueError("Bộ đề chưa có câu hỏi.")
        t = self._trial_repo.create(secrets.token_urlsafe(32), name, phone, exam.exam_code,
                                    int(exam.duration_minutes) * 60)
        left = max(0, int((t.deadline_at - t.server_now).total_seconds()))
        return {"Token": t.token, "ExamCode": t.exam_code, "Title": exam.title,
                "DurationMinutes": exam.duration_minutes, "SecondsLeft": left}

    def submit(self, dto: SubmitTrialDto) -> dict:
        token = (dto.Token or "").strip()
        t = self._trial_repo.get_by_token(token) if token else None
        if t is None:
            raise LookupError("Không tìm thấy lượt thi thử.")
        if t.submitted_at is not None:
            raise ExamSessionConflict("Lượt thi thử này đã nộp bài, không nộp lại được.")
        if t.deadline_at and t.server_now and t.server_now > t.deadline_at + timedelta(seconds=GRACE_SECONDS):
            raise ExamSessionConflict("Đã hết thời gian làm bài hoặc lượt thi thử đã nộp.")
        # Chấm trước (bài gửi sai định dạng thì lượt thi vẫn còn để nộp lại), sau đó mới khóa lượt thi.
        result = self._exams.submit(ExamSubmissionDto(Answers=dto.Answers, ExamCode=t.exam_code), None)
        if not self._trial_repo.finish(t.id, GRACE_SECONDS, result.earned_points, result.max_points,
                                       result.score_percentage):
            raise ExamSessionConflict("Đã hết thời gian làm bài hoặc lượt thi thử đã nộp.")
        data = result_to_dict(result)
        data["Note"] = "Bài thi thử của khách: đã chấm nhưng không lưu vào lịch sử cá nhân."
        data["FullName"] = t.full_name
        return data

    def get_all(self) -> List[dict]:
        return [trial_to_dict(t) for t in self._trial_repo.get_all()]
