"""Entry point - Clean Architecture bootstrap."""
# Nạp .env trước khi import các tầng dưới (JWT_SECRET_KEY, chuỗi kết nối, khóa Cloudinary).
# Chạy uvicorn trực tiếp (không qua run-all.bat) vẫn tự tạo .env và khóa JWT cố định nếu còn thiếu.
import os
import warnings

from dotenv import dotenv_values, load_dotenv

from tao_env import ENV, MAU, dam_bao_env

# Chỉ làm khi khóa chưa được đặt qua biến môi trường và có tệp mẫu; thư mục chỉ đọc thì cảnh báo, không dừng.
if len(os.getenv("JWT_SECRET_KEY", "")) < 32 and os.path.exists(MAU):
    try:
        dam_bao_env()
    except OSError as e:
        warnings.warn(f"Không tạo được .env ({e}); hãy đặt JWT_SECRET_KEY bằng biến môi trường.")
load_dotenv(ENV)
# load_dotenv không ghi đè biến đã có: nếu hệ điều hành đặt JWT_SECRET_KEY rỗng hoặc quá ngắn thì dùng khóa trong .env.
if len(os.getenv("JWT_SECRET_KEY", "")) < 32 and os.path.exists(ENV):
    _khoa = (dotenv_values(ENV).get("JWT_SECRET_KEY") or "").strip()
    if len(_khoa) >= 32:
        os.environ["JWT_SECRET_KEY"] = _khoa

import logging

from fastapi import FastAPI, Request
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import PlainTextResponse
from fastapi.staticfiles import StaticFiles

from presentation.middleware.path import LowercasePathMiddleware
from presentation.routers.ai import router as ai_router
from presentation.routers.auth import router as auth_router
from presentation.routers.exam import router as exam_router
from presentation.routers.exams import router as exams_router
from presentation.routers.guest import contact_router, trial_router
from presentation.routers.questions import router as questions_router
from presentation.routers.roadmap import router as roadmap_router
from presentation.routers.upload import router as upload_router
from presentation.routers.users import router as users_router
from infrastructure.storage.local_storage import FOLDER as UPLOAD_FOLDER, URL_PREFIX as UPLOAD_URL

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(name)s: %(message)s")
log = logging.getLogger("onthidgnl")

app = FastAPI(
    title="OnThiDGNL API (Python - Clean Architecture)",
    description="API hệ thống ôn thi ĐGNL (luyện đề miễn phí): đăng nhập, ngân hàng câu hỏi 4 dạng, bộ đề, ôn tập "
                "và thi thử có giờ do máy chủ giữ, thi thử không cần tài khoản, chấm bài, chấm tự luận, đăng ký "
                "tư vấn, AI chấm bài, lịch sử và thống kê, quản lý người dùng, ảnh câu hỏi (Cloudinary hoặc lưu trên máy chủ).",
    version="5.0.0",
)

# CORS: chỉ cho giao diện của hệ thống gọi API. Mặc định nhận localhost, 127.0.0.1 và máy trong mạng LAN
# (192.168.x.x, 10.x.x.x) ở cổng 5500; muốn khác thì đặt CORS_ORIGINS (cách nhau dấu phẩy) trong .env.
_origins = [o.strip() for o in os.getenv("CORS_ORIGINS", "").split(",") if o.strip()]
app.add_middleware(
    CORSMiddleware,
    allow_origins=_origins,
    allow_origin_regex=None if _origins else r"http://(localhost|127\.0\.0\.1|192\.168\.\d{1,3}\.\d{1,3}|10\.\d{1,3}\.\d{1,3}\.\d{1,3}):5500",
    allow_credentials=False,  # dùng token trong header Authorization, không dùng cookie
    allow_methods=["GET", "POST", "PUT", "DELETE", "OPTIONS"],
    allow_headers=["Authorization", "Content-Type"],
)
app.add_middleware(LowercasePathMiddleware)

app.include_router(auth_router, prefix="/api")
app.include_router(questions_router, prefix="/api")
app.include_router(exam_router, prefix="/api")
app.include_router(roadmap_router, prefix="/api")
app.include_router(exams_router, prefix="/api")
app.include_router(users_router, prefix="/api")
app.include_router(upload_router, prefix="/api")
app.include_router(trial_router, prefix="/api")
app.include_router(contact_router, prefix="/api")
app.include_router(ai_router, prefix="/api")

# Ảnh câu hỏi lưu trên máy chủ (khi chưa có khóa Cloudinary). Chỉ mở đúng thư mục ảnh câu hỏi, không mở cả uploads.
os.makedirs(UPLOAD_FOLDER, exist_ok=True)
app.mount(UPLOAD_URL.rstrip("/"), StaticFiles(directory=UPLOAD_FOLDER), name="uploads")


@app.exception_handler(Exception)
async def unexpected_error(request: Request, exc: Exception):
    # Lỗi ngoài dự kiến (ví dụ mất kết nối CSDL): ghi đầy đủ vào nhật ký, chỉ trả thông báo chung cho người dùng.
    log.exception("Lỗi không mong đợi khi xử lý %s %s", request.method, request.url.path)
    return PlainTextResponse("Máy chủ gặp lỗi khi xử lý yêu cầu. Vui lòng thử lại sau.", status_code=500)


@app.get("/")
def root():
    return {"message": "OnThiDGNL Python API (Clean Architecture) is running", "docs": "/docs"}


@app.get("/health", tags=["Root"])
def health():
    """Health probe cho các công cụ/monitor đang dò port 8000."""
    return {"status": "ok"}
