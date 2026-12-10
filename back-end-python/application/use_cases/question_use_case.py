"""Application use case cho ngân hàng câu hỏi."""
import re
from typing import List, Optional

from application.dto.question import QuestionDto
from application.interfaces.repositories import IExamRepository, IQuestionRepository
from application.rules import (ANSWERS, MAX_CONTENT, MAX_EXAM_CODE, MAX_EXPLANATION, MAX_IMAGE_URL, MAX_KEY_POINTS,
                               MAX_OPTION, MAX_POINTS, MAX_SHORT_ANSWER, QUESTION_TYPES, SUBJECTS, check_length,
                               normalize_subject)
from domain.entities.question import Question
from domain.services.grading import normalize_true_false, parse_key_points, parse_number

MAX_BULK = 500


def _to_domain(dto: QuestionDto) -> Question:
    return Question(
        id=dto.Id,
        content=dto.Content,
        option_a=dto.OptionA,
        option_b=dto.OptionB,
        option_c=dto.OptionC,
        option_d=dto.OptionD,
        correct_answer=dto.CorrectAnswer,
        subject_category=dto.SubjectCategory,
        explanation=dto.Explanation,
        exam_code=dto.ExamCode,
        image_url=(dto.ImageUrl or "").strip(),
        question_type=dto.QuestionType or "TN",
        points=float(dto.Points if dto.Points is not None else 1),
        key_points=dto.KeyPoints or "",
    )


def _validate_answer(dto: QuestionDto) -> None:
    """Kiểm tra phương án và đáp án theo từng dạng câu."""
    kind = (dto.QuestionType or "TN").strip().upper()
    if kind not in QUESTION_TYPES:
        raise ValueError("Dạng câu hỏi chỉ nhận: TN, DS, NG hoặc TL.")
    dto.QuestionType = kind
    if kind in ("TN", "DS"):
        for k in "ABCD":
            value = (getattr(dto, "Option" + k) or "").strip()
            if not value:
                raise ValueError("Phải nhập đủ 4 phương án A, B, C, D." if kind == "TN"
                                 else "Câu đúng/sai phải nhập đủ 4 ý a, b, c, d.")
            check_length(f"Phương án {k}", value, MAX_OPTION)
            setattr(dto, "Option" + k, value)
    else:
        dto.OptionA = dto.OptionB = dto.OptionC = dto.OptionD = ""
    answer = (dto.CorrectAnswer or "").strip()
    if kind == "TN":
        answer = answer.upper()
        if answer not in ANSWERS:
            raise ValueError("Đáp án đúng chỉ được là A, B, C hoặc D.")
    elif kind == "DS":
        answer = normalize_true_false(answer)
        if len(answer) != 4 or set(answer) - set("DS"):
            raise ValueError("Đáp án câu đúng/sai gồm 4 chữ Đ hoặc S, ví dụ ĐSĐS.")
    elif kind == "NG":
        check_length("Đáp số", answer, MAX_SHORT_ANSWER)
        if not answer:
            raise ValueError("Câu trả lời ngắn cần có đáp án.")
        if parse_number(answer) is None and normalize_subject(dto.SubjectCategory) != "Tiếng Anh":
            raise ValueError("Câu trả lời ngắn cần đáp số là số, ví dụ 12, -0,5 hoặc 5/3 (riêng Tiếng Anh được nhập chữ).")
    else:
        answer = ""
    dto.CorrectAnswer = answer
    points = 1.0 if dto.Points is None else float(dto.Points)
    if not 0 < points <= MAX_POINTS:
        raise ValueError(f"Điểm của câu phải lớn hơn 0 và không quá {MAX_POINTS}.")
    dto.Points = round(points, 2)
    dto.KeyPoints = (dto.KeyPoints or "").strip() if kind == "TL" else ""
    check_length("Ý chấm", dto.KeyPoints, MAX_KEY_POINTS)
    parse_key_points(dto.KeyPoints)


def _to_dto(entity: Question, with_answer: bool = True) -> QuestionDto:
    return QuestionDto(
        Id=entity.id,
        Content=entity.content,
        OptionA=entity.option_a,
        OptionB=entity.option_b,
        OptionC=entity.option_c,
        OptionD=entity.option_d,
        # Học sinh chỉ thấy đáp án và lời giải sau khi nộp bài (trong kết quả chấm) hoặc khi ôn tập từng câu.
        CorrectAnswer=entity.correct_answer if with_answer else "",
        SubjectCategory=entity.subject_category,
        Explanation=entity.explanation if with_answer else "",
        ExamCode=entity.exam_code,
        ImageUrl=entity.image_url,
        QuestionType=entity.question_type,
        Points=entity.points,
        KeyPoints=entity.key_points if with_answer else "",
    )


class QuestionUseCase:
    def __init__(self, question_repo: IQuestionRepository, exam_repo: Optional[IExamRepository] = None):
        self._question_repo = question_repo
        self._exam_repo = exam_repo

    def _ensure_exam(self, dto: QuestionDto) -> None:
        # Từ bản V12, Questions.ExamCode có khóa ngoại tới Exams: phải có bộ đề TRƯỚC khi lưu câu hỏi.
        if self._exam_repo is not None:
            self._exam_repo.ensure(dto.ExamCode, dto.SubjectCategory)

    def get_all(self, with_answer: bool = True, exam_code: Optional[str] = None) -> List[QuestionDto]:
        return [_to_dto(q, with_answer) for q in self._question_repo.get_all(exam_code)]

    def summary(self) -> List[dict]:
        return [{"Id": i, "ExamCode": code, "SubjectCategory": subject, "QuestionType": kind}
                for i, code, subject, kind in self._question_repo.get_summary()]

    @staticmethod
    def validate(dto: QuestionDto) -> None:
        """Kiểm tra và chuẩn hóa một câu hỏi; sai thì ném ValueError với thông báo tiếng Việt."""
        dto.Content = (dto.Content or "").strip()
        if not dto.Content:
            raise ValueError("Nội dung câu hỏi không được để trống.")
        check_length("Nội dung câu hỏi", dto.Content, MAX_CONTENT)
        _validate_answer(dto)
        dto.SubjectCategory = normalize_subject(dto.SubjectCategory)
        if not dto.SubjectCategory:
            raise ValueError("Vui lòng chọn môn học.")
        if dto.SubjectCategory not in SUBJECTS:
            raise ValueError("Môn học không hợp lệ. Chỉ nhận: " + ", ".join(SUBJECTS) + ".")
        dto.ExamCode = (dto.ExamCode or "").strip()
        if not dto.ExamCode:
            raise ValueError("Vui lòng nhập mã đề cho câu hỏi.")
        check_length("Mã đề", dto.ExamCode, MAX_EXAM_CODE)
        dto.Explanation = (dto.Explanation or "").strip()
        check_length("Lời giải", dto.Explanation, MAX_EXPLANATION)
        url = (dto.ImageUrl or "").strip()
        if url and not (url.lower().startswith("https://") or re.fullmatch(r"/uploads/cau-hoi/[0-9a-f]{32}\.(png|jpg|gif|webp)", url)):
            raise ValueError("Đường dẫn ảnh phải bắt đầu bằng https:// hoặc là ảnh đã tải lên máy chủ.")
        check_length("Đường dẫn ảnh", url, MAX_IMAGE_URL)
        dto.ImageUrl = url

    def create(self, dto: QuestionDto) -> QuestionDto:
        self.validate(dto)
        self._ensure_exam(dto)
        dto.Id = self._question_repo.create(_to_domain(dto))
        return dto

    def create_many(self, dtos: List[QuestionDto]) -> dict:
        """Nhập nhiều câu một lần: kiểm tra hết trước, có câu sai thì không lưu câu nào."""
        if not dtos:
            raise ValueError("Danh sách câu hỏi trống.")
        if len(dtos) > MAX_BULK:
            raise ValueError(f"Mỗi lần nhập tối đa {MAX_BULK} câu.")
        errors = []
        for i, dto in enumerate(dtos, 1):
            try:
                self.validate(dto)
            except ValueError as err:
                errors.append(f"Câu {i}: {err}")
        if errors:
            more = f" (và {len(errors) - 5} lỗi khác)" if len(errors) > 5 else ""
            raise ValueError("Không lưu câu nào vì có câu không hợp lệ. " + " ".join(errors[:5]) + more)
        theo_de = {}
        for d in dtos:
            theo_de.setdefault((d.ExamCode or "").strip(), []).append(d.SubjectCategory)
        for code, subjects in theo_de.items():
            if self._exam_repo is not None:
                # Một mã đề có nhiều môn thì bộ đề mới là "Tổng hợp".
                self._exam_repo.ensure(code, subjects[0] if len(set(subjects)) == 1 else "Tổng hợp", len(subjects))
        ids = self._question_repo.create_many([_to_domain(d) for d in dtos])
        return {"Created": len(ids), "Ids": ids}

    def update(self, question_id: int, dto: QuestionDto) -> QuestionDto:
        self.validate(dto)
        self._ensure_exam(dto)
        if not self._question_repo.update(question_id, _to_domain(dto)):
            raise LookupError("Không tìm thấy câu hỏi để cập nhật.")
        dto.Id = question_id
        return dto

    def delete(self, question_id: int) -> None:
        if not self._question_repo.delete(question_id):
            raise LookupError("Không tìm thấy câu hỏi để xóa.")
