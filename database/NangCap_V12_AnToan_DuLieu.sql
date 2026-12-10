-- Nâng cấp CSDL OnThiDGNL_DB lên bản V12 (sau khi rà soát bằng ChatGPT và Gemini):
--   1. Bảng ExamSessions: máy chủ ghi giờ bắt đầu và hạn nộp của mỗi lượt thi thử (đồng hồ không còn chỉ chạy ở trình duyệt).
--   2. Bản chụp nội dung câu hỏi trong ExamResultAnswers: xem lại bài cũ vẫn đúng đề đã làm dù câu hỏi bị sửa hoặc xóa.
--   3. Ràng buộc toàn vẹn: vai trò, đáp án A-D, tên môn, số câu bỏ trống, mỗi câu chỉ một dòng trong một lượt làm,
--      khóa ngoại Questions.ExamCode -> Exams.ExamCode.
-- Chạy được nhiều lần (mọi lệnh đều kiểm tra tồn tại trước):
--   sqlcmd -S localhost\SQLEXPRESS -E -C -f 65001 -b -i database\NangCap_V12_AnToan_DuLieu.sql
-- Cần chạy NangCap_V8_LichSu_HinhAnh.sql trước (tạo Exams, ExamResults, ExamResultAnswers).
SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO
USE OnThiDGNL_DB;
GO
IF OBJECT_ID(N'dbo.Exams', N'U') IS NULL OR OBJECT_ID(N'dbo.ExamResultAnswers', N'U') IS NULL
    RAISERROR(N'Chưa có bảng của bản V8. Hãy chạy NangCap_V8_LichSu_HinhAnh.sql trước.', 16, 1);
GO
-- 1. Lượt thi có giờ do máy chủ giữ ------------------------------------------------------------
IF OBJECT_ID(N'dbo.ExamSessions', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.ExamSessions (
        Id          INT IDENTITY(1,1) PRIMARY KEY,
        UserId      INT           NOT NULL,
        ExamCode    NVARCHAR(100) NOT NULL,
        StartedAt   DATETIME2(0)  NOT NULL DEFAULT SYSDATETIME(),
        DeadlineAt  DATETIME2(0)  NOT NULL,
        SubmittedAt DATETIME2(0)  NULL,        -- NULL: đang làm; có giá trị: đã nộp (không nộp lại được)
        ResultId    INT           NULL,        -- lượt làm đã lưu trong ExamResults
        CONSTRAINT FK_ExamSessions_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(Id) ON DELETE CASCADE,
        CONSTRAINT CK_ExamSessions_Deadline CHECK (DeadlineAt > StartedAt)
    );
    CREATE INDEX IX_ExamSessions_User ON dbo.ExamSessions (UserId, StartedAt DESC);
END
GO
-- 2. Bản chụp câu hỏi lúc nộp bài ----------------------------------------------------------------
IF COL_LENGTH('dbo.ExamResultAnswers', 'QuestionContent') IS NULL
    ALTER TABLE dbo.ExamResultAnswers ADD
        QuestionContent NVARCHAR(MAX) NULL,
        OptionA         NVARCHAR(500) NULL,
        OptionB         NVARCHAR(500) NULL,
        OptionC         NVARCHAR(500) NULL,
        OptionD         NVARCHAR(500) NULL,
        CorrectAnswer   NVARCHAR(10)  NULL,
        Explanation     NVARCHAR(MAX) NULL,
        ImageUrl        NVARCHAR(500) NULL;
GO
-- Lượt làm cũ: chép nội dung câu hỏi hiện có vào bản chụp (câu đã bị xóa thì để trống).
UPDATE a SET a.QuestionContent = q.Content, a.OptionA = q.OptionA, a.OptionB = q.OptionB, a.OptionC = q.OptionC,
             a.OptionD = q.OptionD, a.CorrectAnswer = q.CorrectAnswer, a.Explanation = q.Explanation, a.ImageUrl = q.ImageUrl
FROM dbo.ExamResultAnswers a JOIN dbo.Questions q ON q.Id = a.QuestionId
WHERE a.QuestionContent IS NULL;
GO
-- 3. Chuẩn hóa dữ liệu rồi thêm ràng buộc --------------------------------------------------------
UPDATE dbo.Questions SET CorrectAnswer = UPPER(LTRIM(RTRIM(CorrectAnswer))) WHERE CorrectAnswer <> UPPER(LTRIM(RTRIM(CorrectAnswer)));
UPDATE dbo.Questions SET ExamCode = LTRIM(RTRIM(ExamCode)) WHERE ExamCode <> LTRIM(RTRIM(ExamCode));
UPDATE dbo.Questions SET ExamCode = NULL WHERE ExamCode = N'';
UPDATE dbo.Questions SET SubjectCategory = N'Khác' WHERE SubjectCategory IN (N'Khac', N'');
GO
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name = N'CK_Users_Role')
    ALTER TABLE dbo.Users ADD CONSTRAINT CK_Users_Role CHECK (Role IN (N'Admin', N'Student'));
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name = N'CK_Questions_CorrectAnswer')
    ALTER TABLE dbo.Questions ADD CONSTRAINT CK_Questions_CorrectAnswer CHECK (CorrectAnswer IN (N'A', N'B', N'C', N'D'));
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name = N'CK_Questions_Subject')
    ALTER TABLE dbo.Questions ADD CONSTRAINT CK_Questions_Subject CHECK (SubjectCategory IN (N'Toán', N'Ngữ văn',
        N'Tiếng Anh', N'Vật lý', N'Hóa học', N'Sinh học', N'Địa lý', N'Lịch sử', N'Khác'));
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name = N'CK_ExamResults_BlankCount')
    ALTER TABLE dbo.ExamResults ADD CONSTRAINT CK_ExamResults_BlankCount CHECK (BlankCount BETWEEN 0 AND TotalQuestions);
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name = N'CK_ExamResults_AnswerCount')
    ALTER TABLE dbo.ExamResults ADD CONSTRAINT CK_ExamResults_AnswerCount CHECK (CorrectCount + BlankCount <= TotalQuestions);
GO
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'UX_ExamResultAnswers_Result_Question')
    CREATE UNIQUE INDEX UX_ExamResultAnswers_Result_Question ON dbo.ExamResultAnswers (ResultId, QuestionId);
GO
-- Khóa ngoại mã đề: tạo bộ đề còn thiếu (nếu có) rồi mới thêm ràng buộc.
INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes)
SELECT q.ExamCode, q.ExamCode, MAX(q.SubjectCategory), CASE WHEN CEILING(COUNT(*) * 1.25) < 5 THEN 5 ELSE CEILING(COUNT(*) * 1.25) END
FROM dbo.Questions q
WHERE q.ExamCode IS NOT NULL AND NOT EXISTS (SELECT 1 FROM dbo.Exams e WHERE e.ExamCode = q.ExamCode)
GROUP BY q.ExamCode;
GO
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK_Questions_Exams')
    ALTER TABLE dbo.Questions ADD CONSTRAINT FK_Questions_Exams FOREIGN KEY (ExamCode) REFERENCES dbo.Exams(ExamCode);
GO
-- Kiểm tra kết quả nâng cấp
SELECT t.name AS Bang, SUM(p.rows) AS SoDong
FROM sys.tables t JOIN sys.partitions p ON p.object_id = t.object_id AND p.index_id IN (0, 1)
GROUP BY t.name ORDER BY t.name;
SELECT name AS RangBuoc, type_desc AS Loai FROM sys.objects
WHERE name IN (N'CK_Users_Role', N'CK_Questions_CorrectAnswer', N'CK_Questions_Subject', N'CK_ExamResults_BlankCount',
               N'CK_ExamResults_AnswerCount', N'FK_Questions_Exams', N'FK_ExamSessions_Users', N'CK_ExamSessions_Deadline')
ORDER BY name;
GO
