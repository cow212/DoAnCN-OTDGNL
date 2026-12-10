"""Presentation: Questions router."""
from typing import List, Optional

from fastapi import APIRouter, Depends, Path, Query
from fastapi.responses import PlainTextResponse

from application.dto.question import QuestionDto
from application.use_cases.question_use_case import QuestionUseCase
from presentation.dependencies.auth import get_optional_user, is_admin, require_admin
from presentation.dependencies.container import question_use_case

router = APIRouter(prefix="/questions", tags=["Questions"])


def _error(err: Exception) -> PlainTextResponse:
    return PlainTextResponse(content=str(err), status_code=404 if isinstance(err, LookupError) else 400)


@router.get("")
async def get_all_questions(exam_code: Optional[str] = Query(None, alias="examCode", max_length=100),
                            brief: bool = Query(False), user: Optional[dict] = Depends(get_optional_user),
                            use_case: QuestionUseCase = Depends(question_use_case)):
    """examCode: chỉ lấy câu của một bộ đề. brief=true: chỉ mã câu, mã đề, môn, dạng câu (để đếm bộ đề)."""
    if brief:
        return use_case.summary()
    # Chỉ admin (gửi kèm token) mới nhận đáp án đúng và lời giải; học sinh nhận đề trống đáp án.
    return use_case.get_all(with_answer=is_admin(user), exam_code=exam_code)


@router.post("", status_code=201)
async def create_question(question: Optional[QuestionDto] = None, admin_user: dict = Depends(require_admin),
                          use_case: QuestionUseCase = Depends(question_use_case)):
    if question is None:
        return PlainTextResponse(content="Dữ liệu câu hỏi không hợp lệ.", status_code=400)
    try:
        return use_case.create(question)
    except ValueError as err:
        return _error(err)


@router.post("/bulk", status_code=201)
async def create_questions_bulk(questions: Optional[List[QuestionDto]] = None, admin_user: dict = Depends(require_admin),
                                use_case: QuestionUseCase = Depends(question_use_case)):
    """Nhập đề từ tệp: lưu cả danh sách trong một giao dịch, có câu sai thì không lưu câu nào."""
    try:
        return use_case.create_many(questions or [])
    except ValueError as err:
        return _error(err)


@router.put("/{question_id}", status_code=200)
async def update_question(question_id: int = Path(...), question: Optional[QuestionDto] = None,
                          admin_user: dict = Depends(require_admin), use_case: QuestionUseCase = Depends(question_use_case)):
    if question is None:
        return PlainTextResponse(content="Dữ liệu câu hỏi không hợp lệ.", status_code=400)
    try:
        return use_case.update(question_id, question)
    except (ValueError, LookupError) as err:
        return _error(err)


@router.delete("/{question_id}", status_code=200)
async def delete_question(question_id: int = Path(...), admin_user: dict = Depends(require_admin),
                          use_case: QuestionUseCase = Depends(question_use_case)):
    try:
        use_case.delete(question_id)
    except LookupError as err:
        return _error(err)
    return {"Message": "Đã xóa câu hỏi thành công."}
