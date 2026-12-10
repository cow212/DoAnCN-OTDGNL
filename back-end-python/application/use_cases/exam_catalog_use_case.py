"""Application use case cho quản lý bộ đề (bảng Exams)."""
from typing import List, Optional

from application.dto.exam_info import ExamInfoDto
from application.interfaces.repositories import IExamRepository
from application.rules import (EXAM_SUBJECTS, EXAM_TYPES, MAX_DESCRIPTION, MAX_EXAM_CODE, MAX_TITLE, check_length,
                               normalize_subject)
from domain.entities.exam import Exam


def exam_to_dict(e: Exam) -> dict:
    return {
        "Id": e.id,
        "ExamCode": e.exam_code,
        "Title": e.title,
        "SubjectCategory": e.subject_category,
        "DurationMinutes": e.duration_minutes,
        "Description": e.description,
        "QuestionCount": e.question_count,
        "ExamType": e.exam_type,
        "IsTrial": e.is_trial,
    }


def _validate(dto: ExamInfoDto, current: Optional[Exam] = None) -> Exam:
    title = (dto.Title or "").strip()
    if not title:
        raise ValueError("Vui lòng nhập tên bộ đề.")
    check_length("Tên bộ đề", title, MAX_TITLE)
    try:
        minutes = int(dto.DurationMinutes or 0)
    except (TypeError, ValueError):
        raise ValueError("Thời gian làm bài phải là số phút.")
    if not 1 <= minutes <= 300:
        raise ValueError("Thời gian làm bài phải từ 1 đến 300 phút.")
    code = (dto.ExamCode or "").strip()
    check_length("Mã đề", code, MAX_EXAM_CODE)
    subject = normalize_subject(dto.SubjectCategory)
    if subject and subject not in EXAM_SUBJECTS:
        raise ValueError("Môn học không hợp lệ. Chỉ nhận: " + ", ".join(EXAM_SUBJECTS) + ".")
    description = (dto.Description or "").strip()
    check_length("Mô tả", description, MAX_DESCRIPTION)
    exam_type = (dto.ExamType or (current.exam_type if current else "CD")).strip().upper()
    if exam_type not in EXAM_TYPES:
        raise ValueError("Loại đề không hợp lệ. Chỉ nhận: " + ", ".join(EXAM_TYPES) + ".")
    is_trial = dto.IsTrial if dto.IsTrial is not None else bool(current and current.is_trial)
    return Exam(exam_code=code, title=title, subject_category=subject, duration_minutes=minutes,
                description=description, exam_type=exam_type, is_trial=bool(is_trial))


class ExamCatalogUseCase:
    def __init__(self, exam_repo: IExamRepository):
        self._exam_repo = exam_repo

    def get_all(self) -> List[dict]:
        return [exam_to_dict(e) for e in self._exam_repo.get_all()]

    def get_by_code(self, exam_code: str) -> Optional[dict]:
        e = self._exam_repo.get_by_code(exam_code)
        return exam_to_dict(e) if e else None

    def create(self, dto: ExamInfoDto) -> dict:
        exam = _validate(dto)
        if not exam.exam_code:
            raise ValueError("Vui lòng nhập mã đề.")
        if self._exam_repo.get_by_code(exam.exam_code):
            raise ValueError("Mã đề này đã tồn tại.")
        new_id = self._exam_repo.create(exam)
        return exam_to_dict(self._exam_repo.get_by_id(new_id))

    def update(self, exam_id: int, dto: ExamInfoDto) -> dict:
        current = self._exam_repo.get_by_id(exam_id)
        if current is None:
            raise LookupError("Không tìm thấy bộ đề.")
        if not self._exam_repo.update(exam_id, _validate(dto, current)):
            raise LookupError("Không tìm thấy bộ đề.")
        return exam_to_dict(self._exam_repo.get_by_id(exam_id))

    def delete(self, exam_id: int) -> None:
        exam = self._exam_repo.get_by_id(exam_id)
        if exam is None:
            raise LookupError("Không tìm thấy bộ đề.")
        # Không xóa dây chuyền câu hỏi: admin phải xóa hoặc chuyển câu hỏi sang đề khác trước.
        if exam.question_count:
            raise PermissionError(f"Bộ đề còn {exam.question_count} câu hỏi, hãy xóa hoặc chuyển câu hỏi trước.")
        self._exam_repo.delete(exam_id)
