"""Application: các quy tắc nghiệp vụ dùng chung (môn học, giới hạn độ dài, chính sách mật khẩu).

Giới hạn độ dài khớp với kiểu cột trong SQL Server, để dữ liệu quá dài bị từ chối bằng thông báo rõ ràng (400)
thay vì để CSDL báo lỗi (500).
"""
import re

# 8 môn của kỳ thi và mục "Khác" cho câu ngoài 8 môn. Bộ đề trộn nhiều môn ghi là "Tổng hợp".
SUBJECTS = ("Toán", "Ngữ văn", "Tiếng Anh", "Vật lý", "Hóa học", "Sinh học", "Địa lý", "Lịch sử", "Khác")
EXAM_SUBJECTS = SUBJECTS + ("Tổng hợp",)
ANSWERS = ("A", "B", "C", "D")
QUESTION_TYPES = ("TN", "DS", "NG", "TL")
EXAM_TYPES = ("CD", "SPT", "HSA", "VACT", "TSA")

MAX_USERNAME, MAX_FULLNAME = 100, 200
MIN_PASSWORD, MAX_PASSWORD = 8, 128
MAX_CONTENT, MAX_OPTION, MAX_EXPLANATION = 4000, 500, 4000
MAX_EXAM_CODE, MAX_TITLE, MAX_DESCRIPTION, MAX_IMAGE_URL = 100, 200, 500, 500
MAX_ANSWERS_PER_SUBMIT = 300
MAX_SHORT_ANSWER, MAX_TEXT_ANSWER, MAX_KEY_POINTS, MAX_FEEDBACK, MAX_NOTE = 50, 5000, 4000, 2000, 500
MAX_POINTS = 10

_SPECIAL_CHAR_RE = re.compile(r"[!@#$%^&*(),.?:{}|<>\-_+=~`\[\]\/;'\"]")
PASSWORD_RULE = (f"Mật khẩu phải dài từ {MIN_PASSWORD} đến {MAX_PASSWORD} ký tự, "
                 "có ít nhất một chữ số và một ký tự đặc biệt.")


def is_strong_password(password: str) -> bool:
    password = password or ""
    return (MIN_PASSWORD <= len(password) <= MAX_PASSWORD
            and bool(re.search(r"[0-9]", password))
            and bool(_SPECIAL_CHAR_RE.search(password)))


def normalize_subject(value: str) -> str:
    """Chuẩn hóa tên môn: bỏ khoảng trắng thừa, nhận cả cách viết không dấu 'Khac'."""
    s = " ".join(str(value or "").split())
    return "Khác" if s.lower() in ("khac", "khác") else s


def check_length(label: str, value: str, limit: int) -> None:
    if len(value or "") > limit:
        raise ValueError(f"{label} quá dài (tối đa {limit} ký tự).")


_PHONE_RE = re.compile(r"(?:\+84|0)\d{9,10}")


def normalize_phone(value, required: bool) -> str:
    """Số điện thoại Việt Nam; bỏ khoảng trắng, dấu chấm, gạch nối trước khi kiểm tra."""
    s = re.sub(r"[\s.\-()]", "", str(value or ""))
    if not s:
        if required:
            raise ValueError("Vui lòng nhập số điện thoại.")
        return ""
    if not _PHONE_RE.fullmatch(s):
        raise ValueError("Số điện thoại không hợp lệ (bắt đầu bằng 0 hoặc +84).")
    return s
