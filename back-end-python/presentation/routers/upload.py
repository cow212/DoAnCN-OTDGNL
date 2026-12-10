"""Presentation: Upload router (tải ảnh minh họa câu hỏi lên Cloudinary hoặc lưu trên máy chủ, chỉ admin)."""
import io
import logging
import os
import re
import warnings

from fastapi import APIRouter, Depends, File, UploadFile
from fastapi.concurrency import run_in_threadpool
from fastapi.responses import PlainTextResponse
from PIL import Image

from application.interfaces.image_storage import IImageStorage
from presentation.dependencies.auth import require_admin
from presentation.dependencies.container import image_storage

router = APIRouter(prefix="/upload", tags=["Upload"])
log = logging.getLogger("onthidgnl.upload")

MAX_BYTES = 5 * 1024 * 1024
ALLOWED = {"image/png", "image/jpeg", "image/gif", "image/webp"}


def image_kind(data: bytes) -> str:
    """Nhận diện ảnh theo vài byte đầu của tệp (không tin Content-Type do trình duyệt khai báo)."""
    if data.startswith(b"\x89PNG\r\n\x1a\n"):
        return "png"
    if data.startswith(b"\xff\xd8\xff"):
        return "jpeg"
    if data[:6] in (b"GIF87a", b"GIF89a"):
        return "gif"
    if data[:4] == b"RIFF" and data[8:12] == b"WEBP":
        return "webp"
    return ""


# Ảnh minh họa câu hỏi không cần lớn hơn thế này; chặn ảnh nén nhỏ nhưng khai kích thước khổng lồ (bom giải nén).
MAX_SIDE = 6000
MAX_PIXELS = 20_000_000
MAX_FRAMES = 50                 # ảnh động (GIF, WEBP): số khung tối đa
MAX_TOTAL_PIXELS = 100_000_000  # tổng điểm ảnh của mọi khung
Image.MAX_IMAGE_PIXELS = MAX_PIXELS


def check_image(data: bytes) -> str:
    """Giải mã thật bằng Pillow (mọi khung nếu là ảnh động): trả về chuỗi lỗi, rỗng nếu ảnh hợp lệ và không quá lớn."""
    try:
        # Chỉ trong hàm này cảnh báo "bom giải nén" của Pillow được coi là lỗi (không đổi bộ lọc của cả tiến trình).
        with warnings.catch_warnings():
            warnings.simplefilter("error", Image.DecompressionBombWarning)
            with Image.open(io.BytesIO(data)) as img:
                if img.format not in ("PNG", "JPEG", "GIF", "WEBP"):
                    return "Nội dung tệp không phải ảnh PNG, JPG, GIF hoặc WEBP."
                w, h = img.size
                if w < 1 or h < 1 or w > MAX_SIDE or h > MAX_SIDE or w * h > MAX_PIXELS:
                    return f"Kích thước ảnh quá lớn (tối đa {MAX_SIDE} x {MAX_SIDE} điểm ảnh)."
                khung = int(getattr(img, "n_frames", 1) or 1)
                if khung > MAX_FRAMES or w * h * khung > MAX_TOTAL_PIXELS:
                    return f"Ảnh động có quá nhiều khung (tối đa {MAX_FRAMES} khung)."
                for i in range(khung):  # giải mã từng khung: tệp hỏng hoặc bị cắt cụt sẽ báo lỗi ở đây
                    img.seek(i)
                    img.load()
    except (Image.DecompressionBombError, Image.DecompressionBombWarning):
        return f"Kích thước ảnh quá lớn (tối đa {MAX_SIDE} x {MAX_SIDE} điểm ảnh)."
    except Exception:
        return "Tệp ảnh bị hỏng hoặc không đọc được."
    return ""


@router.get("/status")
async def upload_status(storage: IImageStorage = Depends(image_storage)):
    """Cho trang quản lý biết Cloudinary đã được cấu hình hay chưa (không trả về khóa)."""
    return {"Provider": storage.provider(), "Configured": storage.is_configured(), "CloudName": storage.cloud_name()}


@router.post("/image", status_code=201)
async def upload_image(file: UploadFile = File(...), admin_user: dict = Depends(require_admin),
                       storage: IImageStorage = Depends(image_storage)):
    if not storage.is_configured():
        return PlainTextResponse(
            content="Chưa cấu hình Cloudinary: thêm CLOUDINARY_CLOUD_NAME, CLOUDINARY_API_KEY, CLOUDINARY_API_SECRET vào back-end-python/.env.",
            status_code=503,
        )
    if file.content_type not in ALLOWED:
        return PlainTextResponse(content="Chỉ nhận ảnh PNG, JPG, GIF hoặc WEBP.", status_code=400)
    # Đọc tối đa MAX_BYTES + 1 byte: tệp lớn hơn bị từ chối ngay, không nạp cả tệp vào bộ nhớ.
    data = await file.read(MAX_BYTES + 1)
    if not data:
        return PlainTextResponse(content="Tệp ảnh rỗng.", status_code=400)
    if len(data) > MAX_BYTES:
        return PlainTextResponse(content="Ảnh vượt quá 5 MB.", status_code=413)
    if not image_kind(data):
        return PlainTextResponse(content="Nội dung tệp không phải ảnh PNG, JPG, GIF hoặc WEBP.", status_code=400)
    loi = await run_in_threadpool(check_image, data)  # giải mã ảnh là việc nặng: chạy trên luồng phụ
    if loi:
        return PlainTextResponse(content=loi, status_code=400)
    try:
        ten = re.sub(r"[^A-Za-z0-9_-]+", "_", os.path.splitext(file.filename or "anh")[0])[:80].strip("_") or "anh"
        # Tải lên Cloudinary hay ghi đĩa đều là việc chặn: chạy trên luồng phụ để không làm nghẽn vòng lặp sự kiện.
        res = await run_in_threadpool(storage.upload, data, ten)
    except Exception:  # lỗi mạng hoặc khóa sai: ghi chi tiết vào nhật ký máy chủ, không trả ra ngoài
        log.exception("Tải ảnh lên Cloudinary thất bại")
        return PlainTextResponse(content="Không tải được ảnh lên dịch vụ lưu ảnh. Vui lòng thử lại sau.", status_code=502)
    return {"Url": res["url"], "PublicId": res["public_id"], "Width": res["width"], "Height": res["height"], "Bytes": res["bytes"]}
