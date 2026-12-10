"""Presentation: Auth router."""
from fastapi import APIRouter, Depends
from fastapi.responses import JSONResponse, PlainTextResponse

from application.dto.auth import ChangePasswordDto, LoginDto, RegisterDto
from application.use_cases.auth_use_case import AuthUseCase
from infrastructure.security import login_throttle
from presentation.dependencies.container import auth_use_case

router = APIRouter(prefix="/auth", tags=["Auth"])


def _locked(username: str):
    """Sai mật khẩu quá số lần cho phép (khi đăng nhập hoặc đổi mật khẩu) thì tạm khóa, trả 429."""
    wait = login_throttle.seconds_locked(username)
    if not wait:
        return None
    return PlainTextResponse(
        content=f"Nhập sai mật khẩu quá {login_throttle.MAX_FAILS} lần. Vui lòng thử lại sau {wait} giây.",
        status_code=429,
        headers={"Retry-After": str(wait)},
    )


@router.post("/register")
async def register(model: RegisterDto, use_case: AuthUseCase = Depends(auth_use_case)):
    result = use_case.register(model)
    if result.status_code != 200:
        return PlainTextResponse(content=result.message, status_code=result.status_code)
    return JSONResponse(status_code=200, content={"Message": result.message})


@router.post("/login")
async def login(model: LoginDto, use_case: AuthUseCase = Depends(auth_use_case)):
    blocked = _locked(model.Username)
    if blocked:
        return blocked
    result = use_case.login(model)
    if result.payload is None:
        if result.status_code == 401:
            login_throttle.record_failure(model.Username)
        return PlainTextResponse(content=result.message, status_code=result.status_code)
    login_throttle.record_success(model.Username)
    return result.payload


@router.post("/change-password")
async def change_password(model: ChangePasswordDto, use_case: AuthUseCase = Depends(auth_use_case)):
    # Đổi mật khẩu cũng là một lần kiểm tra mật khẩu: dùng chung bộ đếm sai với đăng nhập để chống dò.
    blocked = _locked(model.Username)
    if blocked:
        return blocked
    result = use_case.change_password(model)
    if result.status_code == 401:
        login_throttle.record_failure(model.Username)
    elif result.status_code == 200:
        login_throttle.record_success(model.Username)
    if result.status_code != 200:
        return PlainTextResponse(content=result.message, status_code=result.status_code)
    return JSONResponse(status_code=200, content={"Message": result.message})
