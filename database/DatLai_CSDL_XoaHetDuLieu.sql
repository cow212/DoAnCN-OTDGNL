-- CẢNH BÁO: XÓA TOÀN BỘ BẢNG VÀ DỮ LIỆU của OnThiDGNL_DB (tài khoản, câu hỏi, bộ đề, lịch sử làm bài).
-- Chỉ dùng khi muốn cài lại từ đầu trên máy thử. Phải truyền biến xác nhận, nếu không script sẽ dừng:
--   sqlcmd -S localhost\SQLEXPRESS -E -C -f 65001 -b -v XAC_NHAN=CO -i database\DatLai_CSDL_XoaHetDuLieu.sql
-- Sau đó chạy lại database\CaiDatCSDL.bat để tạo bảng và nạp dữ liệu mẫu.
-- Không truyền -v XAC_NHAN=CO thì sqlcmd báo thiếu biến và dừng, không xóa gì.
USE OnThiDGNL_DB;
GO
IF N'$(XAC_NHAN)' <> N'CO'
BEGIN
    RAISERROR(N'Chưa xác nhận xóa dữ liệu. Chạy lại với tham số -v XAC_NHAN=CO nếu thật sự muốn xóa.', 16, 1);
    SET NOEXEC ON;
END
GO
-- Xóa theo thứ tự khóa ngoại: bảng con trước, bảng cha sau.
IF OBJECT_ID(N'dbo.GuestTrials', N'U') IS NOT NULL DROP TABLE dbo.GuestTrials;
IF OBJECT_ID(N'dbo.ContactRequests', N'U') IS NOT NULL DROP TABLE dbo.ContactRequests;
IF OBJECT_ID(N'dbo.ExamResultAnswers', N'U') IS NOT NULL DROP TABLE dbo.ExamResultAnswers;
IF OBJECT_ID(N'dbo.ExamSessions', N'U') IS NOT NULL DROP TABLE dbo.ExamSessions;
IF OBJECT_ID(N'dbo.ExamResults', N'U') IS NOT NULL DROP TABLE dbo.ExamResults;
IF OBJECT_ID(N'dbo.Questions', N'U') IS NOT NULL DROP TABLE dbo.Questions;
IF OBJECT_ID(N'dbo.Exams', N'U') IS NOT NULL DROP TABLE dbo.Exams;
IF OBJECT_ID(N'dbo.Users', N'U') IS NOT NULL DROP TABLE dbo.Users;
PRINT N'Đã xóa toàn bộ bảng. Chạy database\CaiDatCSDL.bat để tạo lại.';
GO
SET NOEXEC OFF;
GO
