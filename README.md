# Hệ thống ôn thi Đánh giá năng lực – Nhóm 40 (luyện đề miễn phí)

Đồ án chuyên ngành – Trường Đại học Đà Lạt. GVHD: Lê Gia Công.
Thành viên: Đặng Nam Huy (nhóm trưởng), Kiều Hà Linh, Y-ba.

- Luyện đề theo kỳ thi (HSA, V-ACT, TSA, SPT) và theo 8 môn: trắc nghiệm, đúng/sai, trả lời ngắn, tự luận
- Học sinh đăng nhập để thi (có giờ do máy chủ giữ), ôn tập từng câu, xem lịch sử; AI hỗ trợ chấm tự luận, giáo viên chấm lại được
- Trang giới thiệu từng kỳ thi, sách tham khảo có giá ghi nhận từ nơi bán, đăng ký nhận tư vấn
- Front-end: HTML, Tailwind CSS, JavaScript. Back-end: Python FastAPI, SQL Server. Ảnh câu hỏi: Cloudinary hoặc lưu trên máy chủ

## Chạy trên máy

Cần có: Python 3.11 trở lên (thêm vào PATH), SQL Server Express (phiên bản SQLEXPRESS), ODBC Driver 17 for SQL Server,
công cụ `sqlcmd` (thiếu thì `winget install Microsoft.Sqlcmd`), Internet (giao diện nạp Tailwind CSS, phông chữ từ mạng).
Node.js không bắt buộc. Muốn dùng môi trường ảo thì tạo `.venv` ở thư mục gốc (`python -m venv .venv`) rồi cài thư viện
vào đó: `run-all.bat` và `back-end-python\run-server.bat` tự dùng Python của `.venv` nếu có.

```powershell
database\CaiDatCSDL.bat
```

```powershell
pip install -r back-end-python\requirements.txt
```

```powershell
.\run-all.bat
```

Lần đầu chạy, `run-all.bat` tự tạo `back-end-python\.env` từ `.env.example` và khóa JWT ngẫu nhiên (tệp `back-end-python\tao_env.py`;
chạy thẳng `uvicorn main:app` cũng tự làm bước này). Kiểm thử: xem `tests\README.md`.
Trang web: http://localhost:5500/presentation/pages/index.html. Tài liệu API: http://localhost:8000/docs.

Khóa tùy chọn, tự điền vào `.env`:
- Cloudinary: để trống thì ảnh câu hỏi lưu ở `back-end-python\uploads` (không đưa lên GitHub, chuyển máy thì chép kèm).
- `AI_API_KEY`: bật AI chấm tự luận (mặc định dùng Gemini API, khóa tạo ở https://aistudio.google.com; có thể tính phí). Không có khóa vẫn có gợi ý theo ý chấm và giáo viên chấm.

Tên máy chủ SQL khác `localhost\SQLEXPRESS` thì chạy `database\CaiDatCSDL.bat TEN_MAY\TEN_PHIEN_BAN` và sửa `SERVER=` trong `.env`.
Đề luyện do nhóm biên soạn hoặc sinh bằng chương trình, chưa được giáo viên bộ môn thẩm định; không phải đề thi chính thức.
