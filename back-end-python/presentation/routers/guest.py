"""Presentation: thi thử không cần tài khoản (/trial) và đăng ký nhận tư vấn (/contact)."""
from typing import Optional

from fastapi import APIRouter, Depends, Path, Request
from fastapi.responses import PlainTextResponse

from application.dto.trial import ContactDto, ContactHandledDto, StartTrialDto, SubmitTrialDto
from application.use_cases.contact_use_case import ContactUseCase
from application.use_cases.exam_use_case import ExamSessionConflict
from application.use_cases.trial_use_case import TrialUseCase
from infrastructure.security.rate_limit import RateLimiter
from presentation.dependencies.auth import require_admin
from presentation.dependencies.container import contact_use_case, trial_use_case

trial_router = APIRouter(prefix="/trial", tags=["Trial"])
contact_router = APIRouter(prefix="/contact", tags=["Contact"])

# Hai điểm vào này không cần đăng nhập nên giới hạn số lần gọi theo địa chỉ máy (chống gửi rác).
_trial_limit = RateLimiter("TRIAL_PER_HOUR", 60)
_trial_submit_limit = RateLimiter("TRIAL_SUBMIT_PER_HOUR", 120)
_contact_limit = RateLimiter("CONTACT_PER_HOUR", 20)
_TOO_MANY = "Bạn gửi quá nhiều lần trong một giờ. Vui lòng thử lại sau."


def _error(err: Exception) -> PlainTextResponse:
    code = (409 if isinstance(err, ExamSessionConflict) else 403 if isinstance(err, PermissionError)
            else 404 if isinstance(err, LookupError) else 400)
    return PlainTextResponse(content=str(err), status_code=code)


def _ip(request: Request) -> str:
    return request.client.host if request.client else "?"


@trial_router.post("/start", status_code=201)
async def start_trial(request: Request, body: Optional[StartTrialDto] = None,
                      use_case: TrialUseCase = Depends(trial_use_case)):
    if not _trial_limit.allow(_ip(request)):
        return PlainTextResponse(_TOO_MANY, status_code=429)
    try:
        return use_case.start(body or StartTrialDto())
    except (ValueError, LookupError, PermissionError) as err:
        return _error(err)


@trial_router.post("/submit")
async def submit_trial(request: Request, body: Optional[SubmitTrialDto] = None,
                       use_case: TrialUseCase = Depends(trial_use_case)):
    if not _trial_submit_limit.allow(_ip(request)):
        return PlainTextResponse(_TOO_MANY, status_code=429)
    try:
        return use_case.submit(body or SubmitTrialDto())
    except (ValueError, LookupError, ExamSessionConflict) as err:
        return _error(err)


@trial_router.get("")
async def list_trials(admin_user: dict = Depends(require_admin), use_case: TrialUseCase = Depends(trial_use_case)):
    return use_case.get_all()


@contact_router.post("", status_code=201)
async def create_contact(request: Request, body: Optional[ContactDto] = None,
                         use_case: ContactUseCase = Depends(contact_use_case)):
    if not _contact_limit.allow(_ip(request)):
        return PlainTextResponse(_TOO_MANY, status_code=429)
    try:
        return use_case.create(body or ContactDto())
    except ValueError as err:
        return _error(err)


@contact_router.get("")
async def list_contacts(admin_user: dict = Depends(require_admin), use_case: ContactUseCase = Depends(contact_use_case)):
    return use_case.get_all()


@contact_router.put("/{contact_id}")
async def mark_contact(contact_id: int = Path(...), body: Optional[ContactHandledDto] = None,
                       admin_user: dict = Depends(require_admin), use_case: ContactUseCase = Depends(contact_use_case)):
    try:
        use_case.set_handled(contact_id, body.Handled if body else True)
    except LookupError as err:
        return _error(err)
    return {"Message": "Đã cập nhật."}


@contact_router.delete("/{contact_id}")
async def delete_contact(contact_id: int = Path(...), admin_user: dict = Depends(require_admin),
                         use_case: ContactUseCase = Depends(contact_use_case)):
    try:
        use_case.delete(contact_id)
    except LookupError as err:
        return _error(err)
    return {"Message": "Đã xóa đăng ký tư vấn."}
