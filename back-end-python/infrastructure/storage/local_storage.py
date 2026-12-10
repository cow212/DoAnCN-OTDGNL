"""Infrastructure: lưu ảnh câu hỏi ngay trên máy chủ (thư mục back-end-python/uploads/cau-hoi).

Dùng khi máy chưa có khóa Cloudinary, để máy nào tải mã nguồn về cũng tải được ảnh minh họa.
Ảnh được phục vụ ở địa chỉ /uploads/cau-hoi/<tên tệp>; CSDL chỉ lưu đường dẫn này.
Tên tệp do máy chủ tự đặt (chuỗi ngẫu nhiên), không dùng tên tệp người dùng gửi lên.
"""
import os
import struct
import uuid

from application.interfaces.image_storage import IImageStorage

ROOT = os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))), "uploads")
FOLDER = os.path.join(ROOT, "cau-hoi")
URL_PREFIX = "/uploads/cau-hoi/"


def kind_and_size(data: bytes):
    """Nhận diện loại ảnh theo vài byte đầu và đọc kích thước (rộng, cao) nếu đọc được."""
    try:
        if data.startswith(b"\x89PNG\r\n\x1a\n"):
            w, h = struct.unpack(">II", data[16:24])
            return "png", w, h
        if data[:6] in (b"GIF87a", b"GIF89a"):
            w, h = struct.unpack("<HH", data[6:10])
            return "gif", w, h
        if data[:4] == b"RIFF" and data[8:12] == b"WEBP":
            chunk = data[12:16]
            if chunk == b"VP8X":
                w = int.from_bytes(data[24:27], "little") + 1
                h = int.from_bytes(data[27:30], "little") + 1
            elif chunk == b"VP8L":
                b = int.from_bytes(data[21:25], "little")
                w, h = (b & 0x3FFF) + 1, ((b >> 14) & 0x3FFF) + 1
            else:
                w, h = struct.unpack("<HH", data[26:30])
                w, h = w & 0x3FFF, h & 0x3FFF
            return "webp", w, h
        if data.startswith(b"\xff\xd8\xff"):
            i = 2
            while i + 9 < len(data):
                if data[i] != 0xFF:
                    i += 1
                    continue
                marker = data[i + 1]
                if marker in (0xC0, 0xC1, 0xC2, 0xC3, 0xC5, 0xC6, 0xC7, 0xC9, 0xCA, 0xCB, 0xCD, 0xCE, 0xCF):
                    h, w = struct.unpack(">HH", data[i + 5:i + 9])
                    return "jpg", w, h
                i += 2 + struct.unpack(">H", data[i + 2:i + 4])[0]
            return "jpg", None, None
    except (struct.error, IndexError):
        pass
    return "", None, None


class LocalImageStorage(IImageStorage):
    def is_configured(self) -> bool:
        return True

    def cloud_name(self) -> str:
        return "thư mục uploads trên máy chủ"

    def provider(self) -> str:
        return "Máy chủ"

    def upload(self, data: bytes, filename: str) -> dict:
        kind, width, height = kind_and_size(data)
        if not kind:
            raise ValueError("Nội dung tệp không phải ảnh PNG, JPG, GIF hoặc WEBP.")
        os.makedirs(FOLDER, exist_ok=True)
        name = uuid.uuid4().hex + "." + kind
        with open(os.path.join(FOLDER, name), "wb") as f:
            f.write(data)
        return {"url": URL_PREFIX + name, "public_id": "cau-hoi/" + name, "width": width, "height": height,
                "bytes": len(data)}
