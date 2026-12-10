"""Infrastructure: JWT implementation (PyJWT)."""
import hashlib
import os
import secrets
import warnings
from datetime import datetime, timedelta, timezone

import jwt

from application.interfaces.token_service import ITokenService
from domain.entities.user import User

JWT_SECRET_KEY = os.getenv("JWT_SECRET_KEY", "")
if len(JWT_SECRET_KEY) < 32:
    # Không dùng khóa mặc định viết sẵn trong mã nguồn: thiếu khóa thì tạo khóa ngẫu nhiên cho lần chạy này
    # (token cũ hết hiệu lực khi khởi động lại). Nên đặt JWT_SECRET_KEY trong .env.
    warnings.warn("Chưa đặt JWT_SECRET_KEY (>= 32 ký tự) trong .env, dùng khóa tạm ngẫu nhiên.")
    JWT_SECRET_KEY = secrets.token_urlsafe(48)
JWT_ALGORITHM = "HS256"
# Token sống mặc định 8 giờ (một buổi ôn thi); đổi bằng JWT_EXPIRE_MINUTES trong .env.
JWT_EXPIRE_MINUTES = int(os.getenv("JWT_EXPIRE_MINUTES", "480"))


def password_stamp(stored_password: str) -> str:
    """Dấu của chuỗi mật khẩu đang lưu: đổi mật khẩu thì dấu đổi, token cũ hết hiệu lực."""
    return hashlib.sha256(str(stored_password or "").encode("utf-8")).hexdigest()[:16]


class JwtTokenService(ITokenService):
    def create_access_token(self, user: User) -> str:
        expire = datetime.now(timezone.utc) + timedelta(minutes=JWT_EXPIRE_MINUTES)
        payload = {
            "sub": user.username,
            "role": user.role,
            "user_id": user.id,
            "pv": password_stamp(user.password),
            "exp": expire,
        }
        return jwt.encode(payload, JWT_SECRET_KEY, algorithm=JWT_ALGORITHM)

    def matches_password(self, payload: dict, stored_password: str) -> bool:
        # Token cấp trước bản 04/12/2026 chưa có "pv": vẫn nhận đến khi hết hạn tự nhiên (tối đa JWT_EXPIRE_MINUTES)
        # để người đang đăng nhập không bị đăng xuất khi cập nhật. Mọi token cấp từ nay đều có "pv".
        if "pv" not in payload:
            return True
        return payload.get("pv") == password_stamp(stored_password)

    def decode_access_token(self, token: str) -> dict | None:
        try:
            return jwt.decode(token, JWT_SECRET_KEY, algorithms=[JWT_ALGORITHM])
        except jwt.PyJWTError:
            return None
