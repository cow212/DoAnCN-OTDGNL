-- Sửa sau đợt rà soát ngày 04/12/2026 (ChatGPT, Gemini; nhóm kiểm chứng từng điểm trước khi sửa).
-- Chạy sau NangCap_V13_NhieuDangCau.sql và BoSung_DeV13.sql. Chạy lại nhiều lần vẫn an toàn.
-- sqlcmd -S .\SQLEXPRESS -E -C -f 65001 -b -i database\NangCap_V14_SuaSauRaSoat.sql
SET NOCOUNT ON;
SET QUOTED_IDENTIFIER ON;
GO
USE OnThiDGNL_DB;
GO

-- 1. Lời giải còn ghi chú nháp.
UPDATE dbo.Questions SET Explanation = N'Đạo hàm của x² là 2x (công thức (xⁿ)'' = n·xⁿ⁻¹).'
WHERE ExamCode = N'ĐỀ-01' AND Explanation = N'sữa đề';

-- 2. Độ cao Phan-xi-păng theo số liệu đo năm 2019 (3147,3 m; số liệu cũ 3143 m).
UPDATE dbo.Questions SET Explanation = REPLACE(Explanation, N'3143 m', N'3147,3 m, số đo năm 2019')
WHERE Explanation LIKE N'%3143 m%';

-- 3. Đáp số phải đúng yêu cầu làm tròn 2 chữ số của đề (dung sai 0,005 nên đáp số cũ vẫn được chấm đúng).
UPDATE dbo.Questions SET CorrectAnswer = N'2,48'
WHERE ExamCode = N'SPT-HOAHOC-MAU01' AND QuestionType = N'NG' AND CorrectAnswer = N'2,479';
UPDATE dbo.Questions SET CorrectAnswer = N'0,17'
WHERE ExamCode = N'SPT-TOAN-MAU01' AND QuestionType = N'NG' AND CorrectAnswer = N'1/6'
  AND Content LIKE N'%xúc xắc%làm tròn 2 chữ số%';

-- 4. Ý chấm tự luận chưa bắt đủ yêu cầu của đề.
UPDATE dbo.Questions SET KeyPoints = N'1|I = 1 A|i=1;1a' + CHAR(13) + CHAR(10)
    + N'0.75|U1 = 4 V|4v' + CHAR(13) + CHAR(10) + N'0.75|U2 = 6 V|6v'
WHERE ExamCode = N'VATLY-TULUAN01' AND QuestionType = N'TL' AND Content LIKE N'Hai điện trở 4 Ω và 6 Ω%';

UPDATE dbo.Questions SET KeyPoints = N'0.5|Correct passive sentence|was built' + CHAR(13) + CHAR(10)
    + N'0.25|Keeps the time|1990' + CHAR(13) + CHAR(10)
    + N'0.25|Explains the change|past participle;was/were;object;subject;quá khứ phân từ;tân ngữ;chủ ngữ'
WHERE ExamCode = N'TIENGANH-CD20' AND QuestionType = N'TL' AND Content LIKE N'Rewrite and explain: ''They built this school%';

UPDATE dbo.Questions SET KeyPoints = N'0.25|Nguyên phân tạo 2 tế bào con|2tếbào;haitếbào' + CHAR(13) + CHAR(10)
    + N'0.25|Tế bào con của nguyên phân có bộ 2n|2n;lưỡngbội' + CHAR(13) + CHAR(10)
    + N'0.25|Giảm phân tạo 4 tế bào con|4tếbào;bốntếbào' + CHAR(13) + CHAR(10)
    + N'0.25|Tế bào con của giảm phân có bộ n|đơnbội;bộn;tếbàon;(n)'
WHERE ExamCode = N'SPT-SINH-MAU01' AND QuestionType = N'TL' AND Content LIKE N'Phân biệt kết quả của nguyên phân và giảm phân%';
GO

-- 5. Ràng buộc cho các cột điểm thêm ở bản V13.
IF OBJECT_ID(N'dbo.CK_ExamResults_Diem', N'C') IS NULL
    ALTER TABLE dbo.ExamResults WITH CHECK ADD CONSTRAINT CK_ExamResults_Diem
    CHECK ((EarnedPoints IS NULL OR EarnedPoints >= 0) AND (MaxPoints IS NULL OR MaxPoints >= 0) AND PendingEssay >= 0);
IF OBJECT_ID(N'dbo.CK_GuestTrials_Diem', N'C') IS NULL
    ALTER TABLE dbo.GuestTrials WITH CHECK ADD CONSTRAINT CK_GuestTrials_Diem
    CHECK ((EarnedPoints IS NULL OR EarnedPoints >= 0) AND (MaxPoints IS NULL OR MaxPoints >= 0)
           AND (ScorePercentage IS NULL OR ScorePercentage BETWEEN 0 AND 100));
GO

SELECT N'Câu còn lời giải nháp' AS KiemTra, COUNT(*) AS SoDong FROM dbo.Questions WHERE Explanation = N'sữa đề'
UNION ALL SELECT N'Câu còn ghi 3143 m', COUNT(*) FROM dbo.Questions WHERE Explanation LIKE N'%3143 m%';
GO
