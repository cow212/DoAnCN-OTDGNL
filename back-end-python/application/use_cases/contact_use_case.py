"""Application use case cho đăng ký nhận tư vấn (miễn phí)."""
from typing import List

from application.dto.trial import ContactDto
from application.interfaces.repositories import IContactRepository
from application.rules import EXAM_TYPES, MAX_FULLNAME, MAX_NOTE, check_length, normalize_phone
from domain.entities.guest import ContactRequest


def contact_to_dict(c: ContactRequest) -> dict:
    return {
        "Id": c.id,
        "FullName": c.full_name,
        "Phone": c.phone,
        "ExamType": c.exam_type,
        "Note": c.note,
        "CreatedAt": c.created_at.isoformat() if c.created_at else None,
        "Handled": c.handled,
    }


class ContactUseCase:
    def __init__(self, repo: IContactRepository):
        self._repo = repo

    def create(self, dto: ContactDto) -> dict:
        name = " ".join((dto.FullName or "").split())
        if not name:
            raise ValueError("Vui lòng nhập họ và tên.")
        check_length("Họ tên", name, MAX_FULLNAME)
        phone = normalize_phone(dto.Phone, required=True)
        exam_type = (dto.ExamType or "").strip().upper()
        if exam_type and exam_type not in EXAM_TYPES:
            raise ValueError("Kỳ thi quan tâm không hợp lệ.")
        note = (dto.Note or "").strip()
        check_length("Nội dung cần tư vấn", note, MAX_NOTE)
        new_id = self._repo.create(ContactRequest(full_name=name, phone=phone, exam_type=exam_type, note=note))
        return {"Id": new_id, "Message": "Đã nhận đăng ký tư vấn. Nhóm sẽ liên hệ lại với bạn."}

    def get_all(self) -> List[dict]:
        return [contact_to_dict(c) for c in self._repo.get_all()]

    def set_handled(self, contact_id: int, handled: bool) -> None:
        if not self._repo.set_handled(contact_id, handled):
            raise LookupError("Không tìm thấy đăng ký tư vấn.")

    def delete(self, contact_id: int) -> None:
        if not self._repo.delete(contact_id):
            raise LookupError("Không tìm thấy đăng ký tư vấn.")
