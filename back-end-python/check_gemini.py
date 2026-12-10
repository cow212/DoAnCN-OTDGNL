"""Kiểm tra cấu hình GEMINI_API_KEY — chạy:  python check_gemini.py  (trong thư mục back-end-python/)."""
import sys

try:
    sys.stdout.reconfigure(encoding='utf-8')
except Exception:
    pass

from infrastructure.ai.gemini_client import GeminiClient


def main() -> int:
    client = GeminiClient()
    key = client._api_key.strip()
    print('MODEL    =', client.model_name)

    if not client.is_configured:
        print('API KEY  = CHƯA CÓ  → lỗi "chưa cấu hình GEMINI_API_KEY" là chính xác như thiết kế')
        print()
        print('Cách sửa:')
        print('  1. Lấy key: https://aistudio.google.com/apikey  (Create API key — Free Tier)')
        print('  2. Mở back-end-python/.env, ĐIỀN key sau dấu = (không quote, không space):')
        print('         GEMINI_API_KEY=AIzaSy...')
        print('  3. Khởi động lại server:  Ctrl+C rồi  uvicorn main:app --reload')
        return 1

    print('API KEY  = CÓ  (' + key[:6] + '...' + key[-4:] + ', ẩn vì bảo mật)')
    raw = client.generate_json('Trả về duy nhất mảng JSON [1, 2, 3].')
    if isinstance(raw, list) and raw:
        print('PING     = THÀNH CÔNG — Gemini trả về:', raw)
        print('→ POST /api/roadmap/generate giờ sẽ trả  "Source": "ai".')
        return 0

    print('PING     = THẤT BẠI — key có thể copy sai / chưa bật / hết hạn.')
    print('→ Vào https://aistudio.google.com/apikey tạo key mới rồi thử lại.')
    return 1


if __name__ == '__main__':
    sys.exit(main())
