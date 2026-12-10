-- Nâng cấp CSDL OnThiDGNL_DB lên bản V16 (sau lần rà soát thứ ba bằng ChatGPT và Gemini, 04/12/2026):
--   1. Ràng buộc CHECK cho bản chụp từng câu trong ExamResultAnswers: dạng câu, điểm tối đa > 0,
--      điểm đạt và điểm AI không âm, không vượt điểm tối đa của câu.
--   2. ExamResults: điểm đạt không vượt tổng điểm, số câu chờ chấm không vượt số câu.
--   3. ContactRequests: loại kỳ thi chỉ nhận giá trị hệ thống dùng (để trống, CD, SPT, HSA, VACT, TSA).
--   4. Bài làm gồm nhiều môn trước đây lưu môn rỗng: ghi lại là "Tổng hợp" như bảng Exams.
-- Chạy được nhiều lần (mọi lệnh đều kiểm tra tồn tại trước), không xóa dữ liệu. CSDL cũ còn dòng vi phạm thì
-- ràng buộc vẫn được thêm cho dữ liệu mới (WITH NOCHECK) và in cảnh báo, không làm dừng việc cài đặt.
--   sqlcmd -S localhost\SQLEXPRESS -E -C -f 65001 -b -i database\NangCap_V16_RangBuoc.sql
SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO
USE OnThiDGNL_DB;
GO

-- 4 (chạy trước để dữ liệu cũ thỏa ràng buộc nếu có).
UPDATE dbo.ExamResults SET SubjectCategory = N'Tổng hợp'
WHERE LTRIM(RTRIM(ISNULL(SubjectCategory, N''))) = N'';
-- Chuẩn hóa loại kỳ thi đã lưu (bỏ khoảng trắng, viết hoa) trước khi thêm ràng buộc 3.
UPDATE dbo.ContactRequests SET ExamType = UPPER(LTRIM(RTRIM(ExamType)))
WHERE ExamType IS NOT NULL AND ExamType <> UPPER(LTRIM(RTRIM(ExamType))) COLLATE Latin1_General_CS_AS;
GO

-- 1.
IF OBJECT_ID(N'dbo.CK_ExamResultAnswers_Diem', N'C') IS NULL
BEGIN
    DECLARE @lenh1 nvarchar(max) = N'ALTER TABLE dbo.ExamResultAnswers WITH {K} ADD CONSTRAINT CK_ExamResultAnswers_Diem
    CHECK ((QuestionType IS NULL OR QuestionType IN (N''TN'', N''DS'', N''NG'', N''TL''))
           AND (Points IS NULL OR Points > 0)
           AND (EarnedPoints IS NULL OR EarnedPoints >= 0)
           AND (AiPoints IS NULL OR AiPoints >= 0)
           AND (EarnedPoints IS NULL OR Points IS NULL OR EarnedPoints <= Points)
           AND (AiPoints IS NULL OR Points IS NULL OR AiPoints <= Points));';
    IF EXISTS (SELECT 1 FROM dbo.ExamResultAnswers
               WHERE NOT ((QuestionType IS NULL OR QuestionType IN (N'TN', N'DS', N'NG', N'TL'))
                          AND (Points IS NULL OR Points > 0) AND (EarnedPoints IS NULL OR EarnedPoints >= 0)
                          AND (AiPoints IS NULL OR AiPoints >= 0)
                          AND (EarnedPoints IS NULL OR Points IS NULL OR EarnedPoints <= Points)
                          AND (AiPoints IS NULL OR Points IS NULL OR AiPoints <= Points)))
    BEGIN
        PRINT N'CANH BAO: ExamResultAnswers co dong cu vi pham rang buoc diem; chi kiem tra du lieu moi.';
        SET @lenh1 = REPLACE(@lenh1, N'{K}', N'NOCHECK');
    END
    ELSE SET @lenh1 = REPLACE(@lenh1, N'{K}', N'CHECK');
    EXEC (@lenh1);
END
GO

-- 2.
IF OBJECT_ID(N'dbo.CK_ExamResults_DiemToiDa', N'C') IS NULL
BEGIN
    DECLARE @lenh2 nvarchar(max) = N'ALTER TABLE dbo.ExamResults WITH {K} ADD CONSTRAINT CK_ExamResults_DiemToiDa
    CHECK ((EarnedPoints IS NULL OR MaxPoints IS NULL OR EarnedPoints <= MaxPoints)
           AND PendingEssay <= TotalQuestions);';
    IF EXISTS (SELECT 1 FROM dbo.ExamResults
               WHERE NOT ((EarnedPoints IS NULL OR MaxPoints IS NULL OR EarnedPoints <= MaxPoints)
                          AND PendingEssay <= TotalQuestions))
    BEGIN
        PRINT N'CANH BAO: ExamResults co dong cu vi pham rang buoc diem; chi kiem tra du lieu moi.';
        SET @lenh2 = REPLACE(@lenh2, N'{K}', N'NOCHECK');
    END
    ELSE SET @lenh2 = REPLACE(@lenh2, N'{K}', N'CHECK');
    EXEC (@lenh2);
END
GO

-- 3.
IF OBJECT_ID(N'dbo.CK_ContactRequests_ExamType', N'C') IS NULL
BEGIN
    DECLARE @lenh3 nvarchar(max) = N'ALTER TABLE dbo.ContactRequests WITH {K} ADD CONSTRAINT CK_ContactRequests_ExamType
    CHECK (ExamType IS NULL OR ExamType IN (N'''', N''CD'', N''SPT'', N''HSA'', N''VACT'', N''TSA''));';
    IF EXISTS (SELECT 1 FROM dbo.ContactRequests
               WHERE ExamType IS NOT NULL AND ExamType NOT IN (N'', N'CD', N'SPT', N'HSA', N'VACT', N'TSA'))
    BEGIN
        PRINT N'CANH BAO: ContactRequests co loai ky thi cu khong hop le; chi kiem tra du lieu moi.';
        SET @lenh3 = REPLACE(@lenh3, N'{K}', N'NOCHECK');
    END
    ELSE SET @lenh3 = REPLACE(@lenh3, N'{K}', N'CHECK');
    EXEC (@lenh3);
END
GO

SELECT name AS RangBuoc, CASE is_not_trusted WHEN 0 THEN N'kiem tra ca du lieu cu' ELSE N'chi du lieu moi' END AS PhamVi
FROM sys.check_constraints
WHERE name IN (N'CK_ExamResultAnswers_Diem', N'CK_ExamResults_DiemToiDa', N'CK_ContactRequests_ExamType')
ORDER BY name;
GO
