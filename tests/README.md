# Bộ kiểm thử (nhóm 40)

## Chạy trên máy mới

Đứng ở thư mục gốc của dự án (thư mục có `run-all.bat`) khi gõ các lệnh dưới đây.

1. Cài phần mềm nền: Python 3.11 trở lên (chọn "Add python.exe to PATH"), SQL Server Express (phiên bản SQLEXPRESS),
   ODBC Driver 17 for SQL Server, công cụ `sqlcmd` (thiếu thì `winget install Microsoft.Sqlcmd`). Kiểm thử Postman cần thêm Node.js.
2. Cài CSDL (tạo 8 bảng, 1.241 câu, 70 bộ đề và hai tài khoản mẫu `admin`, `hocsinh` mà các bộ kiểm thử dùng):

```powershell
database\CaiDatCSDL.bat
```

3. Cài thư viện của back-end và của bộ kiểm thử, cài trình duyệt cho Playwright:

```powershell
pip install -r back-end-python\requirements.txt coverage hypothesis playwright PyJWT
```

```powershell
python -m playwright install chromium
```

4. Chạy hệ thống (tự tạo `back-end-python\.env` và khóa JWT nếu thiếu; back-end cổng 8000, front-end cổng 5500):

```powershell
.\run-all.bat
```

5. Chạy từng bộ, ví dụ:

```powershell
python tests\kiemthu_v16.py
```

Tên SQL Server khác `localhost\SQLEXPRESS` hoặc dùng ODBC Driver 18: đặt biến môi trường `DB_CONNECTION_STRING`
(cùng chuỗi trong `.env`). `kiemthu_giaodien.py` dùng Microsoft Edge; máy không có Edge thì tự chuyển sang Chromium
của Playwright (hoặc đặt `BROWSER_CHANNEL` rỗng).

## Các bộ kiểm thử

| Tệp | Nội dung | Kết quả ngày 05/12/2026 |
|---|---|---|
| apitest_full.py | TC01–TC31 chức năng, đo thời gian phản hồi | 31/31 |
| apitest_extra.py | TC32–TC39 các lỗi cũ | 8/8 |
| kiemthu_hopden.py | Phân vùng tương đương, giá trị biên, bảng quyết định, đoán lỗi | 30/30 |
| kiemthu_v8.py | Lịch sử, thống kê, bộ đề, người dùng, ảnh câu hỏi (Cloudinary hoặc lưu trên máy chủ) | 57/57 |
| kiemthu_v12.py | Ôn tập, phân quyền theo CSDL, lượt thi, độ dài, mật khẩu, upload, CORS, ràng buộc | 44/44 |
| kiemthu_v13.py | 4 dạng câu, chấm theo điểm, chấm tự luận, thi thử khách, tư vấn, AI chấm (AI giả lập, không tốn phí) | 82/82 |
| kiemthu_v14.py | Lỗi rà soát lần hai: lượt thi, nhập hàng loạt, token sau khi đổi mật khẩu, bảng thành tích; ảnh lưu trên máy chủ | 29/29 |
| kiemthu_v16.py | Lỗi rà soát lần ba và lần kiểm tra lại: tạo .env và khóa JWT, kiểm tra ảnh bằng Pillow (cả ảnh động), bài nhiều môn, ràng buộc CSDL mới, AI trả thiếu câu, bộ đếm đăng nhập sai, tạo bộ đề cùng lúc | 31/31 |
| kiemthu_v18.py | Hồi quy lỗi rà soát lần bốn: làm lại đề tổng hợp, giữ đáp án khi tải lại trang, nhập CSV nhiều dòng, chống gửi trùng, ô điểm tự luận, hạn mức AI (cần cả back-end và front-end) | 17/17 |
| kiemthu_ai.py | Các nhánh lỗi của phần gọi dịch vụ AI, dùng máy chủ AI giả trên máy (không cần khóa, không cần CSDL) | 36/36 |
| kiemthu_thuoctinh.py | Thuộc tính (Hypothesis, 100 mẫu mỗi thuộc tính) | 5/5 |
| kiemthu_giaodien.py | Giao diện đầu cuối (Playwright, Edge), gồm trang mới và màn hình 375px | 31/31 |
| kiemthu_tai.py | 10, 25, 50 người dùng đồng thời; 25 tài khoản mở lượt và nộp bài có lưu cùng lúc | 850 + 150 yêu cầu, 0 lỗi |
| kiemthu_hoptrang.py | 7 đường cơ sở của register, độ phủ (coverage.py, gồm cả kiemthu_ai.py) | 7/7, kiemthu_ai 36/36; độ phủ 90% |
| postman/OnThiDGNL.postman_collection.json | `npx newman run tests/postman/OnThiDGNL.postman_collection.json` | 19 request, 30 kiểm tra, 0 lỗi |

Các kết quả trên đạt trên máy của nhóm và trên một bản cài mới cùng máy đó (thư mục mới chỉ có các tệp trên GitHub,
CSDL mới, `.venv` trống, back-end chạy bằng `run-server.bat`), sau khi cài phần mềm nền ở bước 1.

`chung.py` chứa phần dùng chung (địa chỉ API, chuỗi kết nối, hàm gọi API), không chạy trực tiếp.
`kiemthu_hoptrang.py` tự khởi động back-end riêng ở cổng 8000: tắt back-end đang chạy trước khi chạy tệp này.
Các bộ kiểm thử tự xóa dữ liệu tạm do mình tạo (tài khoản, câu hỏi, bộ đề, lượt thi, kết quả).
`apitest_full.py` và `apitest_extra.py` ghi thêm tệp `*.result.json` khi chạy (không đưa lên GitHub).
