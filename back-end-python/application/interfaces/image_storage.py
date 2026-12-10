"""Application: nơi lưu ảnh minh họa câu hỏi (Cloudinary nếu có khóa, nếu không thì lưu trên máy chủ)."""
from abc import ABC, abstractmethod


class IImageStorage(ABC):
    @abstractmethod
    def is_configured(self) -> bool:
        ...

    @abstractmethod
    def cloud_name(self) -> str:
        """Tên kho ảnh (không phải khóa bí mật) để trang quản lý hiển thị."""
        ...

    def provider(self) -> str:
        """Nơi lưu ảnh, để trang quản lý hiển thị."""
        return "Cloudinary"

    @abstractmethod
    def upload(self, data: bytes, filename: str) -> dict:
        """Trả về {'url', 'public_id', 'width', 'height', 'bytes'}."""
        ...
