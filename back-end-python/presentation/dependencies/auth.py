"""Presentation: JWT auth dependencies.

Token chỉ chứng minh người gửi đã đăng nhập; vai trò thật luôn đọc lại từ bảng Users. Vì vậy tài khoản bị hạ
quyền thì token cũ mất quyền Admin ngay; tài khoản bị xóa, đổi mật khẩu hay được cấp mật khẩu tạm thì token cũ
bị từ chối ngay (không chờ token hết hạn).
"""
from typing import Optional

from fastapi import Depends, HTTPException, status
from fastapi.security import HTTPAuthorizationCredentials, HTTPBearer

from presentation.dependencies import container

# Bearer token: client gửi header Authorization: Bearer <token>
bearer_scheme = HTTPBearer(auto_error=False)


def _resolve(token: str) -> Optional[dict]:
    payload = container.token_service().decode_access_token(token)
    if not payload or payload.get("user_id") is None:
        return None
    try:
        user = container.user_repository().get_by_id(int(payload["user_id"]))
    except (TypeError, ValueError):
        return None
    if user is None or not container.token_service().matches_password(payload, user.password):
        return None  # tài khoản đã xóa, hoặc mật khẩu đã đổi sau khi cấp token
    # Ghi đè bằng dữ liệu hiện tại trong CSDL.
    return dict(payload, sub=user.username, role=user.role, user_id=user.id)


def get_current_user(credentials: Optional[HTTPAuthorizationCredentials] = Depends(bearer_scheme)) -> dict:
    """Không có token, token sai hoặc tài khoản không còn tồn tại => HTTP 401."""
    if credentials is None:
        raise HTTPException(status_code=status.HTTP_401_UNAUTHORIZED, detail="Thiếu token xác thực.")
    user = _resolve(credentials.credentials)
    if user is None:
        raise HTTPException(status_code=status.HTTP_401_UNAUTHORIZED,
                            detail="Token không hợp lệ, đã hết hạn hoặc tài khoản không còn tồn tại.")
    return user


def get_optional_user(credentials: Optional[HTTPAuthorizationCredentials] = Depends(bearer_scheme)) -> Optional[dict]:
    """Endpoint công khai nhưng xử lý khác khi đã đăng nhập. Token sai thì coi như khách."""
    if credentials is None:
        return None
    return _resolve(credentials.credentials)


def is_admin(user: Optional[dict]) -> bool:
    return bool(user) and str(user.get("role", "")).lower() == "admin"


def require_admin(current_user: dict = Depends(get_current_user)) -> dict:
    """Chỉ admin (theo vai trò HIỆN TẠI trong CSDL) mới dùng được => nếu không thì HTTP 403."""
    if not is_admin(current_user):
        raise HTTPException(status_code=status.HTTP_403_FORBIDDEN, detail="Bạn không có quyền admin.")
    return current_user
