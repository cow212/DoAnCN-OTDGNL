-- Nâng cấp CSDL OnThiDGNL_DB lên bản V13: đề thi nhiều dạng câu, thi thử không cần tài khoản, đăng ký tư vấn.
--   1. Questions: 4 dạng câu (TN trắc nghiệm, DS đúng/sai 4 ý, NG trả lời ngắn, TL tự luận), điểm từng câu, ý chấm tự luận.
--   2. Exams: loại đề (CD chuyên đề, SPT, HSA, VACT, TSA) và cờ cho phép thi thử không cần đăng nhập.
--   3. ExamResults, ExamResultAnswers: chấm theo điểm, lưu bài tự luận và nhận xét của giáo viên.
--   4. AI chấm bài: cột lưu điểm, nhận xét của AI.
--   5. Bảng mới GuestTrials (lượt thi thử của khách) và ContactRequests (đăng ký nhận tư vấn).
-- Chạy được nhiều lần (mọi lệnh đều kiểm tra tồn tại trước), không xóa dữ liệu cũ:
--   sqlcmd -S localhost\SQLEXPRESS -E -C -f 65001 -b -i database\NangCap_V13_NhieuDangCau.sql
-- Cần chạy NangCap_V12_AnToan_DuLieu.sql trước.
SET QUOTED_IDENTIFIER ON;
GO
USE OnThiDGNL_DB;
GO
IF OBJECT_ID(N'dbo.ExamSessions', N'U') IS NULL
    RAISERROR(N'Chưa có bảng của bản V12. Hãy chạy NangCap_V12_AnToan_DuLieu.sql trước.', 16, 1);
GO
-- 1. Câu hỏi ---------------------------------------------------------------------------------------
IF COL_LENGTH('dbo.Questions', 'QuestionType') IS NULL
    ALTER TABLE dbo.Questions ADD QuestionType NVARCHAR(2) NOT NULL CONSTRAINT DF_Questions_Type DEFAULT N'TN';
IF COL_LENGTH('dbo.Questions', 'Points') IS NULL
    ALTER TABLE dbo.Questions ADD Points DECIMAL(5,2) NOT NULL CONSTRAINT DF_Questions_Points DEFAULT 1;
IF COL_LENGTH('dbo.Questions', 'KeyPoints') IS NULL
    ALTER TABLE dbo.Questions ADD KeyPoints NVARCHAR(MAX) NULL;
GO
-- Đáp án đúng không còn chỉ là một chữ cái: bỏ ràng buộc cũ, nới cột, rồi ràng buộc theo từng dạng câu.
IF EXISTS (SELECT 1 FROM sys.check_constraints WHERE name = N'CK_Questions_CorrectAnswer'
           AND definition NOT LIKE N'%QuestionType%')
    ALTER TABLE dbo.Questions DROP CONSTRAINT CK_Questions_CorrectAnswer;
GO
IF COL_LENGTH('dbo.Questions', 'CorrectAnswer') < 100
    ALTER TABLE dbo.Questions ALTER COLUMN CorrectAnswer NVARCHAR(50) NOT NULL;
GO
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name = N'CK_Questions_Type')
    ALTER TABLE dbo.Questions ADD CONSTRAINT CK_Questions_Type CHECK (QuestionType IN (N'TN', N'DS', N'NG', N'TL'));
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name = N'CK_Questions_Points')
    ALTER TABLE dbo.Questions ADD CONSTRAINT CK_Questions_Points CHECK (Points > 0 AND Points <= 10);
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name = N'CK_Questions_CorrectAnswer')
    ALTER TABLE dbo.Questions ADD CONSTRAINT CK_Questions_CorrectAnswer CHECK (
           (QuestionType = N'TN' AND CorrectAnswer IN (N'A', N'B', N'C', N'D'))
        OR (QuestionType = N'DS' AND CorrectAnswer LIKE N'[DS][DS][DS][DS]')
        OR (QuestionType = N'NG' AND LEN(CorrectAnswer) > 0)
        OR (QuestionType = N'TL'));
GO
-- 2. Bộ đề -----------------------------------------------------------------------------------------
IF COL_LENGTH('dbo.Exams', 'ExamType') IS NULL
    ALTER TABLE dbo.Exams ADD ExamType NVARCHAR(10) NOT NULL CONSTRAINT DF_Exams_Type DEFAULT N'CD';
IF COL_LENGTH('dbo.Exams', 'IsTrial') IS NULL
    ALTER TABLE dbo.Exams ADD IsTrial BIT NOT NULL CONSTRAINT DF_Exams_IsTrial DEFAULT 0;
GO
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name = N'CK_Exams_Type')
    ALTER TABLE dbo.Exams ADD CONSTRAINT CK_Exams_Type CHECK (ExamType IN (N'CD', N'SPT', N'HSA', N'VACT', N'TSA'));
GO
-- 3. Kết quả làm bài -------------------------------------------------------------------------------
IF COL_LENGTH('dbo.ExamResults', 'EarnedPoints') IS NULL
    ALTER TABLE dbo.ExamResults ADD
        EarnedPoints DECIMAL(7,2) NULL,
        MaxPoints    DECIMAL(7,2) NULL,
        PendingEssay INT NOT NULL CONSTRAINT DF_ExamResults_Pending DEFAULT 0;
GO
UPDATE dbo.ExamResults SET EarnedPoints = CorrectCount, MaxPoints = TotalQuestions WHERE EarnedPoints IS NULL OR MaxPoints IS NULL;
GO
IF COL_LENGTH('dbo.ExamResultAnswers', 'SelectedAnswer') < 100
    ALTER TABLE dbo.ExamResultAnswers ALTER COLUMN SelectedAnswer NVARCHAR(50) NOT NULL;
IF COL_LENGTH('dbo.ExamResultAnswers', 'CorrectAnswer') < 100
    ALTER TABLE dbo.ExamResultAnswers ALTER COLUMN CorrectAnswer NVARCHAR(50) NULL;
GO
IF COL_LENGTH('dbo.ExamResultAnswers', 'QuestionType') IS NULL
    ALTER TABLE dbo.ExamResultAnswers ADD
        QuestionType    NVARCHAR(2)  NOT NULL CONSTRAINT DF_Answers_Type DEFAULT N'TN',
        Points          DECIMAL(5,2) NOT NULL CONSTRAINT DF_Answers_Points DEFAULT 1,
        EarnedPoints    DECIMAL(5,2) NULL,
        TextAnswer      NVARCHAR(MAX) NULL,
        Feedback        NVARCHAR(MAX) NULL,
        KeyPoints       NVARCHAR(MAX) NULL,
        GradedByTeacher BIT NOT NULL CONSTRAINT DF_Answers_Graded DEFAULT 0;
GO
UPDATE dbo.ExamResultAnswers SET EarnedPoints = CASE WHEN IsCorrect = 1 THEN Points ELSE 0 END WHERE EarnedPoints IS NULL;
GO
-- AI chấm bài: điểm và nhận xét của AI lưu riêng để giáo viên đối chiếu.
IF COL_LENGTH('dbo.ExamResultAnswers', 'AiPoints') IS NULL
    ALTER TABLE dbo.ExamResultAnswers ADD AiPoints DECIMAL(5,2) NULL, AiComment NVARCHAR(MAX) NULL;
IF COL_LENGTH('dbo.ExamResults', 'AiReview') IS NULL
    ALTER TABLE dbo.ExamResults ADD AiReview NVARCHAR(MAX) NULL, AiModel NVARCHAR(100) NULL, AiReviewedAt DATETIME2(0) NULL;
GO
-- 4. Thi thử không cần tài khoản và đăng ký tư vấn ------------------------------------------------
IF OBJECT_ID(N'dbo.GuestTrials', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.GuestTrials (
        Id              INT IDENTITY(1,1) PRIMARY KEY,
        Token           NVARCHAR(64)  NOT NULL,
        FullName        NVARCHAR(200) NOT NULL,
        Phone           NVARCHAR(20)  NULL,
        ExamCode        NVARCHAR(100) NOT NULL,
        StartedAt       DATETIME2(0)  NOT NULL DEFAULT SYSDATETIME(),
        DeadlineAt      DATETIME2(0)  NOT NULL,
        SubmittedAt     DATETIME2(0)  NULL,
        EarnedPoints    DECIMAL(7,2)  NULL,
        MaxPoints       DECIMAL(7,2)  NULL,
        ScorePercentage DECIMAL(5,2)  NULL,
        CONSTRAINT CK_GuestTrials_Deadline CHECK (DeadlineAt > StartedAt)
    );
    CREATE UNIQUE INDEX UX_GuestTrials_Token ON dbo.GuestTrials (Token);
END
GO
IF OBJECT_ID(N'dbo.ContactRequests', N'U') IS NULL
    CREATE TABLE dbo.ContactRequests (
        Id        INT IDENTITY(1,1) PRIMARY KEY,
        FullName  NVARCHAR(200) NOT NULL,
        Phone     NVARCHAR(20)  NOT NULL,
        ExamType  NVARCHAR(10)  NOT NULL DEFAULT N'',
        Note      NVARCHAR(500) NOT NULL DEFAULT N'',
        CreatedAt DATETIME2(0)  NOT NULL DEFAULT SYSDATETIME(),
        Handled   BIT           NOT NULL DEFAULT 0
    );
GO
-- Kiểm tra kết quả nâng cấp
SELECT QuestionType, COUNT(*) AS SoCau FROM dbo.Questions GROUP BY QuestionType;
SELECT ExamType, COUNT(*) AS SoBoDe FROM dbo.Exams GROUP BY ExamType;
GO
