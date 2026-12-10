# -*- coding: utf-8 -*-
"""Chuẩn bị tệp .env cho máy mới (run-all.bat, run-server.bat và main.py đều gọi trước khi chạy back-end).

- Chưa có .env: sao chép từ .env.example (tệp .env không đưa lên GitHub).
- JWT_SECRET_KEY còn trống, ngắn hơn 32 ký tự hoặc không có dòng này: tạo khóa ngẫu nhiên 64 ký tự để token
  không mất hiệu lực mỗi lần khởi động lại.
Không đụng tới các khóa khác (Cloudinary, AI_API_KEY): người dùng tự điền.
"""
import os
import secrets
import shutil

HERE = os.path.dirname(os.path.abspath(__file__))
ENV, MAU = os.path.join(HERE, ".env"), os.path.join(HERE, ".env.example")


def dam_bao_env() -> bool:
    """Tạo .env và khóa JWT nếu còn thiếu. Trả về True nếu đã ghi lại tệp .env."""
    if not os.path.exists(ENV):
        shutil.copyfile(MAU, ENV)
        print("Da tao back-end-python\\.env tu .env.example.")

    with open(ENV, encoding="utf-8-sig") as f:
        dong = f.read().splitlines()
    co_dong, doi = False, False
    for i, d in enumerate(dong):
        if d.strip().startswith("JWT_SECRET_KEY="):
            co_dong = True
            if len(d.split("=", 1)[1].strip()) < 32:
                dong[i] = "JWT_SECRET_KEY=" + secrets.token_urlsafe(48)
                doi = True
    if not co_dong:  # .env có sẵn nhưng không có dòng khóa JWT (hoặc dòng đó đang bị chú thích bằng #)
        dong.append("JWT_SECRET_KEY=" + secrets.token_urlsafe(48))
        doi = True
    if doi:
        # Ghi ra tệp tạm rồi thay thế một lần (os.replace): không để lại .env ghi dở nếu bị ngắt giữa chừng.
        tam = ENV + ".tmp"
        with open(tam, "w", encoding="utf-8") as f:
            f.write("\n".join(dong) + "\n")
        os.replace(tam, ENV)
        print("Da tao JWT_SECRET_KEY ngau nhien trong .env.")
    return doi


if __name__ == "__main__":
    dam_bao_env()
