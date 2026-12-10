-- Tệp sinh tự động bởi database/tao_de_v13.py (không sửa tay).
-- Đề mẫu SPT, tự luận 8 môn, đề luyện tính toán và đề tổng hợp. Chạy nhiều lần vẫn an toàn.
SET QUOTED_IDENTIFIER ON;
USE OnThiDGNL_DB;
SET NOCOUNT ON;
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'SPT-TOAN-MAU01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'SPT-TOAN-MAU01', N'Đề mẫu SPT môn Toán', N'Toán', 90, N'Đề mẫu theo cấu trúc SPT, thang 10 điểm. Nhóm biên soạn, chưa được giáo viên thẩm định.', N'SPT', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'SPT-TOAN-MAU01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'25% của 80 là:',N'25',N'20',N'40',N'32',N'B',N'Toán',N'80 × 0,25 = 20.',N'SPT-TOAN-MAU01',N'TN',0.25,N''),
(N'Tập xác định của hàm số y = √(x − 2) là:',N'ℝ',N'(2; +∞)',N'(−∞; 2]',N'[2; +∞)',N'D',N'Toán',N'Điều kiện x − 2 ≥ 0 ⇔ x ≥ 2.',N'SPT-TOAN-MAU01',N'TN',0.25,N''),
(N'Giá trị của sin 30° là:',N'1',N'1/2',N'√3/2',N'√2/2',N'B',N'Toán',N'Giá trị lượng giác đặc biệt: sin 30° = 1/2.',N'SPT-TOAN-MAU01',N'TN',0.25,N''),
(N'Gieo một đồng xu cân đối một lần. Xác suất xuất hiện mặt sấp là:',N'1',N'1/4',N'1/2',N'1/3',N'C',N'Toán',N'Có 2 kết quả đồng khả năng, 1 kết quả thuận lợi.',N'SPT-TOAN-MAU01',N'TN',0.25,N''),
(N'Một chiếc áo giá 200 000 đồng được giảm 15%. Giá sau khi giảm là:',N'185 000 đồng',N'170 000 đồng',N'175 000 đồng',N'150 000 đồng',N'B',N'Toán',N'200 000 × (1 − 0,15) = 170 000 đồng.',N'SPT-TOAN-MAU01',N'TN',0.25,N''),
(N'Nghiệm của phương trình x² − 5x + 6 = 0 là:',N'x = −1; x = 6',N'x = 2; x = 3',N'x = −2; x = −3',N'x = 1; x = 6',N'B',N'Toán',N'Phân tích (x − 2)(x − 3) = 0.',N'SPT-TOAN-MAU01',N'TN',0.25,N''),
(N'Giá trị của cos 60° là:',N'1/2',N'1',N'√3/2',N'0',N'A',N'Toán',N'Giá trị lượng giác đặc biệt: cos 60° = 1/2.',N'SPT-TOAN-MAU01',N'TN',0.25,N''),
(N'Gieo một con xúc xắc cân đối một lần. Xác suất được mặt có số chấm chẵn là:',N'1/2',N'2/3',N'1/6',N'1/3',N'A',N'Toán',N'Có 3 mặt chẵn (2, 4, 6) trên 6 mặt.',N'SPT-TOAN-MAU01',N'TN',0.25,N''),
(N'Giá một mặt hàng tăng từ 50 nghìn lên 60 nghìn đồng. Giá đã tăng:',N'20%',N'10%',N'25%',N'16,7%',N'A',N'Toán',N'(60 − 50)/50 = 0,2 = 20%.',N'SPT-TOAN-MAU01',N'TN',0.25,N''),
(N'Hoành độ đỉnh của parabol y = x² − 4x + 1 là:',N'2',N'−2',N'4',N'−4',N'A',N'Toán',N'x = −b/(2a) = 4/2 = 2.',N'SPT-TOAN-MAU01',N'TN',0.25,N''),
(N'Tam giác vuông có hai cạnh góc vuông dài 3 cm và 4 cm. Cạnh huyền dài:',N'25 cm',N'7 cm',N'5 cm',N'6 cm',N'C',N'Toán',N'Định lí Py-ta-go: √(3² + 4²) = √25 = 5.',N'SPT-TOAN-MAU01',N'TN',0.25,N''),
(N'Số cách xếp 4 bạn vào 4 ghế kê thành hàng ngang là:',N'24',N'4',N'16',N'12',N'A',N'Toán',N'Số hoán vị của 4 phần tử: 4! = 24.',N'SPT-TOAN-MAU01',N'TN',0.25,N''),
(N'Ô tô đi 120 km trong 2 giờ. Vận tốc trung bình của ô tô là:',N'60 km/h',N'80 km/h',N'240 km/h',N'40 km/h',N'A',N'Toán',N'v = s/t = 120/2 = 60 km/h.',N'SPT-TOAN-MAU01',N'TN',0.25,N''),
(N'Hàm số y = 2x + 3:',N'Nghịch biến trên ℝ',N'Là hàm hằng',N'Đồng biến trên ℝ',N'Chỉ đồng biến trên (0; +∞)',N'C',N'Toán',N'Hệ số a = 2 > 0 nên hàm bậc nhất đồng biến trên ℝ.',N'SPT-TOAN-MAU01',N'TN',0.25,N''),
(N'Diện tích tam giác có đáy 10 cm và chiều cao tương ứng 6 cm là:',N'16 cm²',N'60 cm²',N'15 cm²',N'30 cm²',N'D',N'Toán',N'S = ½ · 10 · 6 = 30 cm².',N'SPT-TOAN-MAU01',N'TN',0.25,N''),
(N'Số tổ hợp chập 2 của 5 phần tử C(5, 2) bằng:',N'20',N'5',N'10',N'25',N'C',N'Toán',N'C(5, 2) = 5!/(2!·3!) = 10.',N'SPT-TOAN-MAU01',N'TN',0.25,N''),
(N'Cho hàm số y = x³ − 3x + 2.',N'Đạo hàm của hàm số là y'' = 3x² − 3.',N'Hàm số đồng biến trên khoảng (−1; 1).',N'Giá trị cực đại của hàm số bằng 4.',N'Phương trình y = 0 có ba nghiệm phân biệt.',N'DSDS',N'Toán',N'y'' = 3x² − 3 âm trên (−1; 1) nên hàm số nghịch biến ở đó; y(−1) = 4; y = (x − 1)²(x + 2) chỉ có hai nghiệm phân biệt.',N'SPT-TOAN-MAU01',N'DS',1,N''),
(N'Trong không gian Oxyz, cho hai điểm A(1; 2; −1) và B(3; 0; 1).',N'Vectơ AB có tọa độ (2; −2; 2).',N'Trung điểm của đoạn AB là M(2; 1; 0).',N'Độ dài đoạn AB bằng 12.',N'Mặt phẳng trung trực của AB có phương trình x − y + z − 1 = 0.',N'DDSD',N'Toán',N'AB = √(4 + 4 + 4) = 2√3. Mặt phẳng trung trực qua M, nhận (1; −1; 1) làm vectơ pháp tuyến.',N'SPT-TOAN-MAU01',N'DS',1,N''),
(N'Một cấp số cộng có u1 = 3 và công sai d = 4. Tính u10.',N'',N'',N'',N'',N'39',N'Toán',N'u10 = u1 + 9d = 3 + 36 = 39.',N'SPT-TOAN-MAU01',N'NG',0.25,N''),
(N'Có bao nhiêu cách chọn 3 học sinh từ một nhóm 10 học sinh?',N'',N'',N'',N'',N'120',N'Toán',N'C(10, 3) = 120.',N'SPT-TOAN-MAU01',N'NG',0.25,N''),
(N'Tính tích phân của hàm số f(x) = 3x² + 1 trên đoạn [0; 2].',N'',N'',N'',N'',N'10',N'Toán',N'Nguyên hàm x³ + x; giá trị 8 + 2 = 10.',N'SPT-TOAN-MAU01',N'NG',0.25,N''),
(N'Gieo một con xúc xắc cân đối hai lần. Tính xác suất để tổng số chấm bằng 7 (làm tròn 2 chữ số thập phân).',N'',N'',N'',N'',N'1/6',N'Toán',N'Có 6 kết quả thuận lợi trên 36: 1/6 ≈ 0,17.',N'SPT-TOAN-MAU01',N'NG',0.25,N''),
(N'Giải bất phương trình log₂(x − 1) ≤ 3. Trình bày lời giải.',N'',N'',N'',N'',N'',N'Toán',N'Điều kiện x > 1. Vì cơ số 2 > 1 nên x − 1 ≤ 2³ = 8, suy ra x ≤ 9. Tập nghiệm S = (1; 9].',N'SPT-TOAN-MAU01',N'TL',1,N'0.25|Điều kiện x > 1|x>1
0.5|Biến đổi thành x − 1 ≤ 8|x-1≤8;x≤9;x-1<=8;x<=9
0.25|Kết luận tập nghiệm (1; 9]|(1;9];1<x≤9;1<x<=9'),
(N'Tìm giá trị nhỏ nhất của hàm số y = x² − 4x + 5 trên đoạn [0; 3]. Trình bày lời giải.',N'',N'',N'',N'',N'',N'Toán',N'y'' = 2x − 4 = 0 khi x = 2. y(0) = 5, y(2) = 1, y(3) = 2. Giá trị nhỏ nhất bằng 1.',N'SPT-TOAN-MAU01',N'TL',1,N'0.25|Tính đạo hàm y'' = 2x − 4|2x-4
0.25|Nghiệm x = 2 thuộc đoạn|x=2
0.25|Tính y(2) = 1|y(2)=1
0.25|Kết luận giá trị nhỏ nhất bằng 1|nhỏnhấtbằng1;nhỏnhấtlà1;min=1;miny=1;gtnnbằng1;gtnnlà1'),
(N'Gửi 100 triệu đồng vào ngân hàng với lãi suất 6%/năm theo thể thức lãi kép. Sau ít nhất bao nhiêu năm thì có hơn 150 triệu đồng? Trình bày lời giải.',N'',N'',N'',N'',N'',N'Toán',N'100·1,06ⁿ > 150 ⇔ 1,06ⁿ > 1,5 ⇔ n > log₁,₀₆(1,5) ≈ 6,96. Cần ít nhất 7 năm.',N'SPT-TOAN-MAU01',N'TL',1,N'0.5|Lập bất phương trình 100·1,06ⁿ > 150|1,06^n;1,06ⁿ
0.25|Giải được n > 6,96|6,96
0.25|Kết luận cần 7 năm|7năm;n=7');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'SPT-NGUVAN-MAU01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'SPT-NGUVAN-MAU01', N'Đề mẫu SPT môn Ngữ văn', N'Ngữ văn', 90, N'Đề mẫu theo cấu trúc SPT, thang 10 điểm. Nhóm biên soạn, chưa được giáo viên thẩm định. Điểm từng phần do nhóm đặt.', N'SPT', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'SPT-NGUVAN-MAU01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Đọc đoạn trích: “Tự học không có nghĩa là học một mình. Đó là khi người học tự đặt câu hỏi, tự tìm câu trả lời và tự kiểm tra xem mình đã hiểu đến đâu. Một bạn học sinh có thể nghe giảng rất chăm chú nhưng nếu không bao giờ tự giải lại bài, kiến thức ấy sớm muộn cũng phai đi. Ngược lại, người biết tự học thường coi mỗi lỗi sai như một tấm biển chỉ đường: sai ở đâu thì quay lại đó. Thầy cô và bạn bè vẫn cần thiết, bởi họ giúp ta nhìn ra điều mình chưa thấy. Nhưng bước đi cuối cùng, bước biến điều được nghe thành điều của mình, thì không ai đi thay được.”

Phương thức biểu đạt chính của đoạn trích là gì?',N'Tự sự',N'Nghị luận',N'Miêu tả',N'Biểu cảm',N'B',N'Ngữ văn',N'Đoạn trích bàn luận, nêu ý kiến về tự học.',N'SPT-NGUVAN-MAU01',N'TN',0.3,N''),
(N'(Dựa vào đoạn trích ở câu đọc hiểu đầu tiên) Theo đoạn trích, tự học là:',N'Học một mình, không cần ai',N'Chỉ nghe giảng chăm chú',N'Tự đặt câu hỏi, tìm câu trả lời và tự kiểm tra',N'Làm thật nhiều bài tập',N'C',N'Ngữ văn',N'Ý được nêu ở câu thứ hai.',N'SPT-NGUVAN-MAU01',N'TN',0.3,N''),
(N'(Dựa vào đoạn trích ở câu đọc hiểu đầu tiên) Người biết tự học coi lỗi sai như:',N'Một thất bại',N'Một tấm biển chỉ đường',N'Một điều phải giấu đi',N'Một gánh nặng',N'B',N'Ngữ văn',N'Câu: coi mỗi lỗi sai như một tấm biển chỉ đường.',N'SPT-NGUVAN-MAU01',N'TN',0.3,N''),
(N'(Dựa vào đoạn trích ở câu đọc hiểu đầu tiên) Biện pháp tu từ trong cụm “coi mỗi lỗi sai như một tấm biển chỉ đường” là:',N'Nhân hóa',N'Hoán dụ',N'Nói quá',N'So sánh',N'D',N'Ngữ văn',N'Có từ so sánh “như”.',N'SPT-NGUVAN-MAU01',N'TN',0.3,N''),
(N'(Dựa vào đoạn trích ở câu đọc hiểu đầu tiên) Theo tác giả, thầy cô và bạn bè có vai trò gì?',N'Giúp ta nhìn ra điều mình chưa thấy',N'Học thay cho ta',N'Không còn cần thiết',N'Chỉ để kiểm tra điểm số',N'A',N'Ngữ văn',N'Ý ở gần cuối đoạn.',N'SPT-NGUVAN-MAU01',N'TN',0.3,N''),
(N'(Dựa vào đoạn trích ở câu đọc hiểu đầu tiên) “Bước đi cuối cùng” được nói tới là:',N'Bước vào phòng thi',N'Biến điều được nghe thành điều của mình',N'Ghi chép đầy đủ',N'Hỏi lại thầy cô',N'B',N'Ngữ văn',N'Được giải thích ngay trong câu cuối.',N'SPT-NGUVAN-MAU01',N'TN',0.3,N''),
(N'(Dựa vào đoạn trích ở câu đọc hiểu đầu tiên) Từ “phai” trong “kiến thức ấy sớm muộn cũng phai đi” có nghĩa gần nhất là:',N'Nhạt, mất dần',N'Tăng lên',N'Thay đổi màu',N'Lan rộng',N'A',N'Ngữ văn',N'Phai: giảm dần, mất đi.',N'SPT-NGUVAN-MAU01',N'TN',0.3,N''),
(N'(Dựa vào đoạn trích ở câu đọc hiểu đầu tiên) Câu đầu tiên của đoạn trích có tác dụng:',N'Kể một câu chuyện',N'Tả khung cảnh lớp học',N'Bác bỏ một cách hiểu chưa đúng để mở vấn đề',N'Nêu số liệu',N'C',N'Ngữ văn',N'Câu mở đầu phủ định cách hiểu “học một mình”.',N'SPT-NGUVAN-MAU01',N'TN',0.3,N''),
(N'(Dựa vào đoạn trích ở câu đọc hiểu đầu tiên) Nhan đề phù hợp nhất cho đoạn trích là:',N'Vai trò của điểm số',N'Thế nào là tự học',N'Tình bạn tuổi học trò',N'Nghề dạy học',N'B',N'Ngữ văn',N'Toàn đoạn giải thích và bàn về tự học.',N'SPT-NGUVAN-MAU01',N'TN',0.3,N''),
(N'(Dựa vào đoạn trích ở câu đọc hiểu đầu tiên) Thông điệp chính của đoạn trích là:',N'Không cần đi học trên lớp',N'Phải học thuộc lòng',N'Lỗi sai là điều đáng sợ',N'Người học phải chủ động biến kiến thức thành của mình',N'D',N'Ngữ văn',N'Nhấn mạnh sự chủ động của người học.',N'SPT-NGUVAN-MAU01',N'TN',0.3,N''),
(N'Viết đoạn văn khoảng 200 chữ bàn về ý nghĩa của sự kiên trì trong học tập.',N'',N'',N'',N'',N'',N'Ngữ văn',N'Kiên trì là bền bỉ theo đuổi mục tiêu; giúp người học vượt khó, tiến bộ; cần dẫn chứng và liên hệ bản thân.',N'SPT-NGUVAN-MAU01',N'TL',3,N'0.75|Giải thích thế nào là kiên trì|kiên trì là;bền bỉ
0.75|Nêu ý nghĩa: giúp vượt khó khăn|vượt qua;khó khăn
0.75|Có dẫn chứng|ví dụ;chẳng hạn;tấm gương
0.75|Rút ra bài học cho bản thân|bài học;bản thân'),
(N'Phân tích hình tượng người lính trong bài thơ “Đồng chí” của Chính Hữu.',N'',N'',N'',N'',N'',N'Ngữ văn',N'Người lính xuất thân nông dân, chung lí tưởng, chia sẻ gian lao, gắn bó trong tình đồng chí; kết bài bằng hình ảnh giàu chất thơ.',N'SPT-NGUVAN-MAU01',N'TL',4,N'1|Xuất thân từ nông dân nghèo|nông dân;nước mặn;đất cày;quê
1|Cùng chia sẻ gian khổ, thiếu thốn|gian khổ;sốt rét;thiếu thốn;chia sẻ
1|Tình đồng chí, đồng đội gắn bó|đồng chí;đồng đội
1|Hình ảnh đầu súng trăng treo|đầu súng trăng treo');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'SPT-VATLY-MAU01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'SPT-VATLY-MAU01', N'Đề mẫu SPT môn Vật lý', N'Vật lý', 60, N'Đề mẫu theo cấu trúc SPT, thang 10 điểm. Nhóm biên soạn, chưa được giáo viên thẩm định. Điểm từng phần do nhóm đặt.', N'SPT', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'SPT-VATLY-MAU01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Nguồn năng lượng nào sau đây là năng lượng tái tạo?',N'Năng lượng mặt trời',N'Khí tự nhiên',N'Than đá',N'Dầu mỏ',N'A',N'Vật lý',N'Năng lượng mặt trời được bổ sung liên tục; than, dầu, khí là nhiên liệu hóa thạch.',N'SPT-VATLY-MAU01',N'TN',0.25,N''),
(N'Đơn vị của vận tốc trong hệ SI là:',N'km/h',N'N',N'm/s²',N'm/s',N'D',N'Vật lý',N'Trong hệ SI, vận tốc đo bằng mét trên giây (m/s).',N'SPT-VATLY-MAU01',N'TN',0.25,N''),
(N'Nhiệt độ sôi của nước nguyên chất ở áp suất tiêu chuẩn là:',N'50 °C',N'0 °C',N'100 °C',N'273 °C',N'C',N'Vật lý',N'Ở áp suất 1 atm, nước nguyên chất sôi ở 100 °C.',N'SPT-VATLY-MAU01',N'TN',0.25,N''),
(N'Đơn vị của điện trở là:',N'Oát (W)',N'Ôm (Ω)',N'Vôn (V)',N'Ampe (A)',N'B',N'Vật lý',N'Điện trở đo bằng ôm.',N'SPT-VATLY-MAU01',N'TN',0.25,N''),
(N'Pin mặt trời biến đổi:',N'Hóa năng thành nhiệt năng',N'Quang năng thành điện năng',N'Nhiệt năng thành cơ năng',N'Điện năng thành quang năng',N'B',N'Vật lý',N'Pin quang điện chuyển năng lượng ánh sáng thành điện năng.',N'SPT-VATLY-MAU01',N'TN',0.25,N''),
(N'Một vật chuyển động thẳng đều với vận tốc 10 m/s. Quãng đường vật đi được trong 5 s là:',N'15 m',N'500 m',N'2 m',N'50 m',N'D',N'Vật lý',N's = v · t = 10 · 5 = 50 m.',N'SPT-VATLY-MAU01',N'TN',0.25,N''),
(N'Nhiệt độ 0 °C tương ứng với nhiệt độ tuyệt đối khoảng:',N'273 K',N'100 K',N'−273 K',N'0 K',N'A',N'Vật lý',N'T(K) = t(°C) + 273 (chính xác là 273,15).',N'SPT-VATLY-MAU01',N'TN',0.25,N''),
(N'Biểu thức định luật Ôm cho đoạn mạch là:',N'U = I/R',N'I = R/U',N'I = U/R',N'I = U·R',N'C',N'Vật lý',N'Cường độ dòng điện tỉ lệ thuận với hiệu điện thế, tỉ lệ nghịch với điện trở.',N'SPT-VATLY-MAU01',N'TN',0.25,N''),
(N'Nhà máy thủy điện biến đổi:',N'Hóa năng thành điện năng',N'Cơ năng của dòng nước thành điện năng',N'Điện năng thành cơ năng',N'Quang năng thành điện năng',N'B',N'Vật lý',N'Nước từ hồ chứa làm quay tua-bin gắn với máy phát điện.',N'SPT-VATLY-MAU01',N'TN',0.25,N''),
(N'Biểu thức của định luật II Newton là:',N'F = m/a',N'a = m·F',N'F = m + a',N'F = m·a',N'D',N'Vật lý',N'Gia tốc tỉ lệ thuận với lực và tỉ lệ nghịch với khối lượng: F = m·a.',N'SPT-VATLY-MAU01',N'TN',0.25,N''),
(N'Âm thanh không truyền được trong môi trường nào?',N'Thép',N'Nước',N'Chân không',N'Không khí',N'C',N'Vật lý',N'Sóng âm là sóng cơ, cần môi trường vật chất để truyền.',N'SPT-VATLY-MAU01',N'TN',0.25,N''),
(N'Đặt hiệu điện thế 12 V vào hai đầu điện trở 4 Ω. Cường độ dòng điện là:',N'16 A',N'0,33 A',N'3 A',N'48 A',N'C',N'Vật lý',N'I = U/R = 12/4 = 3 A.',N'SPT-VATLY-MAU01',N'TN',0.25,N''),
(N'Một vật dao động điều hòa theo phương trình x = 4cos(2πt) (cm), t tính bằng giây.',N'Biên độ dao động là 4 cm.',N'Chu kì dao động là 2 s.',N'Tốc độ cực đại của vật là 8π cm/s.',N'Tại t = 0 vật đang ở vị trí cân bằng.',N'DSDS',N'Vật lý',N'T = 2π/ω = 1 s; vmax = ωA = 8π cm/s; tại t = 0 thì x = 4 cm (vị trí biên).',N'SPT-VATLY-MAU01',N'DS',1,N''),
(N'Hai điện trở R1 = 6 Ω và R2 = 3 Ω mắc song song vào hiệu điện thế không đổi 6 V.',N'Điện trở tương đương của đoạn mạch là 2 Ω.',N'Hiệu điện thế trên mỗi điện trở đều bằng 6 V.',N'Cường độ dòng điện mạch chính là 2 A.',N'Công suất tiêu thụ của cả đoạn mạch là 18 W.',N'DDSD',N'Vật lý',N'Rtđ = 6·3/9 = 2 Ω; I = 6/2 = 3 A; P = U·I = 18 W.',N'SPT-VATLY-MAU01',N'DS',1,N''),
(N'Một vật được thả rơi tự do từ độ cao 45 m. Lấy g = 10 m/s², bỏ qua sức cản không khí.',N'Thời gian rơi là 3 s.',N'Vận tốc của vật ngay trước khi chạm đất là 30 m/s.',N'Quãng đường vật rơi trong giây đầu tiên là 10 m.',N'Gia tốc của vật tăng dần trong khi rơi.',N'DDSS',N'Vật lý',N't = √(2h/g) = 3 s; v = gt = 30 m/s; giây đầu rơi 5 m; gia tốc không đổi bằng g.',N'SPT-VATLY-MAU01',N'DS',1,N''),
(N'Sóng có tần số 50 Hz và bước sóng 0,4 m. Tốc độ truyền sóng bằng bao nhiêu m/s?',N'',N'',N'',N'',N'20',N'Vật lý',N'v = λf = 20 m/s.',N'SPT-VATLY-MAU01',N'NG',0.5,N''),
(N'Một vật khối lượng 2 kg chuyển động với tốc độ 3 m/s. Động năng của vật bằng bao nhiêu J?',N'',N'',N'',N'',N'9',N'Vật lý',N'Wđ = mv²/2 = 9 J.',N'SPT-VATLY-MAU01',N'NG',0.5,N''),
(N'Dòng điện xoay chiều i = 2√2cos(100πt) (A). Cường độ hiệu dụng bằng bao nhiêu ampe?',N'',N'',N'',N'',N'2',N'Vật lý',N'I = I0/√2 = 2 A.',N'SPT-VATLY-MAU01',N'NG',0.5,N''),
(N'Một khối khí lí tưởng ở 1 atm, thể tích 6 lít được nén đẳng nhiệt còn 2 lít. Áp suất lúc sau bằng bao nhiêu atm?',N'',N'',N'',N'',N'3',N'Vật lý',N'p1V1 = p2V2 nên p2 = 3 atm.',N'SPT-VATLY-MAU01',N'NG',0.5,N''),
(N'Ô tô khối lượng 1000 kg tăng tốc đều từ trạng thái đứng yên đến 20 m/s trong 10 s trên đường thẳng. Bỏ qua ma sát, tính gia tốc và lực kéo.',N'',N'',N'',N'',N'',N'Vật lý',N'a = Δv/Δt = 2 m/s²; F = ma = 2000 N.',N'SPT-VATLY-MAU01',N'TL',1,N'0.5|Gia tốc a = 2 m/s²|a=2;2m/s
0.5|Lực kéo F = ma = 2000 N|2000n;f=2000'),
(N'Giải thích vì sao khi xe buýt phanh gấp, hành khách bị ngả người về phía trước.',N'',N'',N'',N'',N'',N'Vật lý',N'Do quán tính: người đang chuyển động cùng xe, khi xe giảm tốc đột ngột phần thân trên còn giữ vận tốc cũ nên ngả về trước.',N'SPT-VATLY-MAU01',N'TL',1,N'0.5|Nêu được quán tính|quán tính
0.25|Người đang chuyển động cùng xe|chuyển động;vận tốc
0.25|Xe dừng đột ngột, người còn giữ chuyển động|tiếp tục;giữ;chưa kịp');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'SPT-HOAHOC-MAU01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'SPT-HOAHOC-MAU01', N'Đề mẫu SPT môn Hóa học', N'Hóa học', 60, N'Đề mẫu theo cấu trúc SPT, thang 10 điểm. Nhóm biên soạn, chưa được giáo viên thẩm định. Điểm từng phần do nhóm đặt.', N'SPT', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'SPT-HOAHOC-MAU01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Nước cứng là nước chứa nhiều ion:',N'Na⁺ và K⁺',N'Ca²⁺ và Mg²⁺',N'NH₄⁺ và NO₃⁻',N'H⁺ và OH⁻',N'B',N'Hóa học',N'Nước cứng chứa nhiều ion Ca²⁺, Mg²⁺.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Hạt mang điện tích âm trong nguyên tử là:',N'Neutron',N'Proton',N'Hạt nhân',N'Electron',N'D',N'Hóa học',N'Electron mang điện âm; proton mang điện dương; neutron không mang điện.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Khối lượng mol của nước (H₂O) là:',N'20 g/mol',N'18 g/mol',N'16 g/mol',N'10 g/mol',N'B',N'Hóa học',N'M = 2·1 + 16 = 18 g/mol.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Kim loại dẫn điện tốt nhất là:',N'Bạc (Ag)',N'Đồng (Cu)',N'Nhôm (Al)',N'Sắt (Fe)',N'A',N'Hóa học',N'Thứ tự dẫn điện giảm dần: Ag > Cu > Au > Al > Fe.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Chất thường dùng để khử trùng nước sinh hoạt là:',N'Giấm',N'Đường',N'Muối ăn',N'Clo',N'D',N'Hóa học',N'Clo (hoặc hợp chất của clo) có tính oxi hóa mạnh, diệt khuẩn.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Nguyên tử oxi (Z = 8) có số proton là:',N'8',N'16',N'18',N'6',N'A',N'Hóa học',N'Số proton bằng số hiệu nguyên tử Z.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Số mol có trong 44 g khí CO₂ là:',N'1 mol',N'2 mol',N'0,5 mol',N'44 mol',N'A',N'Hóa học',N'M(CO₂) = 44 g/mol nên n = 44/44 = 1 mol.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Kim loại có nhiệt độ nóng chảy cao nhất là:',N'Đồng (Cu)',N'Chì (Pb)',N'Sắt (Fe)',N'Vonfram (W)',N'D',N'Hóa học',N'Vonfram nóng chảy ở khoảng 3410 °C, dùng làm dây tóc bóng đèn.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Mưa axit chủ yếu do các khí nào gây ra?',N'O₂ và N₂',N'H₂ và He',N'CH₄ và O₂',N'SO₂ và NOₓ',N'D',N'Hóa học',N'SO₂, NOₓ tác dụng với hơi nước tạo axit H₂SO₄, HNO₃.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Nguyên tố có số hiệu nguyên tử Z = 11 là:',N'Kali (K)',N'Natri (Na)',N'Magie (Mg)',N'Nhôm (Al)',N'B',N'Hóa học',N'Na có Z = 11; Mg 12; Al 13; K 19.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Ở 0 °C và áp suất 1 atm, 1 mol khí bất kì chiếm thể tích khoảng:',N'11,2 lít',N'2,24 lít',N'44,8 lít',N'22,4 lít',N'D',N'Hóa học',N'Thể tích mol khí ở 0 °C, 1 atm là 22,4 lít.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Sắt bị gỉ trong không khí ẩm là do:',N'Sắt bị khử',N'Sắt tan vào không khí',N'Sắt bị oxi hóa',N'Sắt bay hơi',N'C',N'Hóa học',N'Fe nhường electron cho oxi (có hơi nước) tạo gỉ sắt.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Khí CO độc vì:',N'Gây nổ khi gặp nước',N'Kết hợp với hemoglobin, làm máu giảm khả năng vận chuyển oxi',N'Làm quỳ tím hóa đỏ',N'Có màu vàng gây kích ứng mắt',N'B',N'Hóa học',N'CO tạo phức bền với hemoglobin, gây ngạt.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Kí hiệu hóa học của nguyên tố sắt là:',N'F',N'Fr',N'Fe',N'S',N'C',N'Hóa học',N'Fe (ferrum) là sắt; S là lưu huỳnh, F là flo.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Phương trình hóa học nào đã được cân bằng đúng?',N'2H₂ + 2O₂ → 2H₂O',N'H₂ + 2O₂ → 2H₂O',N'H₂ + O₂ → H₂O',N'2H₂ + O₂ → 2H₂O',N'D',N'Hóa học',N'Hai vế đều có 4 nguyên tử H và 2 nguyên tử O.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Kim loại không tác dụng với dung dịch HCl loãng là:',N'Kẽm (Zn)',N'Đồng (Cu)',N'Sắt (Fe)',N'Magie (Mg)',N'B',N'Hóa học',N'Cu đứng sau H trong dãy hoạt động hóa học.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Công thức của muối ăn là:',N'KCl',N'NaHCO₃',N'Na₂CO₃',N'NaCl',N'D',N'Hóa học',N'Muối ăn là natri clorua.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Các nguyên tố nhóm VIIA trong bảng tuần hoàn được gọi là:',N'Halogen',N'Khí hiếm',N'Kim loại kiềm',N'Kim loại kiềm thổ',N'A',N'Hóa học',N'Nhóm VIIA gồm F, Cl, Br, I… gọi là halogen.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Dung dịch làm quỳ tím hóa đỏ là:',N'Nước cất',N'NaCl',N'NaOH',N'HCl',N'D',N'Hóa học',N'Dung dịch axit làm quỳ tím hóa đỏ.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Khí chiếm khoảng 78% thể tích không khí là:',N'Argon',N'Cacbon đioxit',N'Oxi',N'Nitơ',N'D',N'Hóa học',N'Không khí có khoảng 78% N₂, 21% O₂.',N'SPT-HOAHOC-MAU01',N'TN',0.25,N''),
(N'Xét nguyên tử sodium (natri) có số hiệu nguyên tử Z = 11.',N'Nguyên tử có 11 proton.',N'Cấu hình electron là 1s² 2s² 2p⁶ 3s¹.',N'Sodium thuộc nhóm IIA.',N'Sodium có xu hướng nhận thêm 1 electron khi tạo liên kết.',N'DDSS',N'Hóa học',N'Có 1 electron lớp ngoài cùng nên thuộc nhóm IA và có xu hướng nhường 1 electron.',N'SPT-HOAHOC-MAU01',N'DS',1,N''),
(N'Xét phản ứng: Fe + 2HCl → FeCl2 + H2.',N'Fe là chất khử.',N'Ion H⁺ đóng vai trò chất oxi hóa.',N'Sản phẩm là muối sắt(III).',N'Cứ 1 mol Fe phản ứng thì thu được 1 mol H2.',N'DDSD',N'Hóa học',N'Fe bị oxi hóa lên +2, H⁺ bị khử thành H2; muối tạo thành là sắt(II) chloride.',N'SPT-HOAHOC-MAU01',N'DS',1,N''),
(N'Có bao nhiêu mol trong 11,2 g sắt (Fe = 56)?',N'',N'',N'',N'',N'0,2',N'Hóa học',N'n = 11,2/56 = 0,2 mol.',N'SPT-HOAHOC-MAU01',N'NG',0.5,N''),
(N'Dung dịch HCl 0,01 M có pH bằng bao nhiêu?',N'',N'',N'',N'',N'2',N'Hóa học',N'pH = −log(0,01) = 2.',N'SPT-HOAHOC-MAU01',N'NG',0.5,N''),
(N'Khối lượng mol của CaCO3 bằng bao nhiêu g/mol? (Ca = 40, C = 12, O = 16)',N'',N'',N'',N'',N'100',N'Hóa học',N'40 + 12 + 48 = 100.',N'SPT-HOAHOC-MAU01',N'NG',0.5,N''),
(N'Đốt cháy hoàn toàn 0,1 mol CH4 thu được bao nhiêu lít CO2 ở điều kiện chuẩn (24,79 L/mol)? Làm tròn 2 chữ số.',N'',N'',N'',N'',N'2,479',N'Hóa học',N'nCO2 = 0,1 mol, V = 2,479 L ≈ 2,48 L.',N'SPT-HOAHOC-MAU01',N'NG',0.5,N''),
(N'Cho 6,5 g Zn (Zn = 65) tác dụng hết với dung dịch HCl dư. Viết phương trình phản ứng và tính thể tích H2 thu được ở điều kiện chuẩn.',N'',N'',N'',N'',N'',N'Hóa học',N'Zn + 2HCl → ZnCl2 + H2. nZn = 0,1 mol = nH2. V = 0,1 · 24,79 = 2,479 L.',N'SPT-HOAHOC-MAU01',N'TL',1,N'0.25|Viết đúng phương trình tạo ZnCl2|zncl2
0.25|Số mol Zn = 0,1 mol|0,1mol;=0,1
0.5|Thể tích H2 = 2,479 lít|2,479;2,48');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'SPT-SINH-MAU01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'SPT-SINH-MAU01', N'Đề mẫu SPT môn Sinh học', N'Sinh học', 60, N'Đề mẫu theo cấu trúc SPT, thang 10 điểm. Nhóm biên soạn, chưa được giáo viên thẩm định. Điểm từng phần do nhóm đặt.', N'SPT', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'SPT-SINH-MAU01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Sinh học tế bào tập trung nghiên cứu nội dung nào?',N'Sự phân bố sinh vật theo vùng khí hậu',N'Cấu trúc và hoạt động của tế bào',N'Mối quan hệ giữa các quần thể',N'Quy luật di truyền qua nhiều thế hệ',N'B',N'Sinh học',N'Đáp án B theo hướng dẫn chấm của đề tham khảo giữa học kì I Sinh học 10, đề số 3 (câu 1).',N'SPT-SINH-MAU01',N'TN',0.25,N''),
(N'Lĩnh vực nào của Sinh học nghiên cứu cấu tạo và hoạt động của tế bào?',N'Sinh thái học',N'Sinh học tế bào',N'Di truyền học quần thể',N'Sinh học tiến hóa',N'B',N'Sinh học',N'Đáp án B theo hướng dẫn chấm của đề kiểm tra giữa học kì I Sinh học 10, mã đề 01 (câu 1).',N'SPT-SINH-MAU01',N'TN',0.25,N''),
(N'Hoạt động nào thể hiện ứng dụng Sinh học góp phần bảo vệ môi trường?',N'Khai thác không giới hạn các loài quý hiếm',N'Phá bỏ hoàn toàn khu vực cư trú tự nhiên',N'Dùng vi sinh vật phù hợp xử lí một số chất thải',N'Loại bỏ tất cả sinh vật phân giải trong đất',N'C',N'Sinh học',N'Đáp án C theo hướng dẫn chấm của đề kiểm tra giữa học kì I Sinh học 10, mã đề 02 (câu 1).',N'SPT-SINH-MAU01',N'TN',0.25,N''),
(N'Thuốc thử nào sau đây được sử dụng để nhận biết glucose?',N'Dung dịch iodine',N'Thuốc thử Benedict',N'Thuốc thử Biuret',N'Dung dịch ethanol',N'B',N'Sinh học',N'Đáp án B theo hướng dẫn chấm của bộ 20 câu nhận biết glucose, lipid, protein (câu 1).',N'SPT-SINH-MAU01',N'TN',0.25,N''),
(N'Để kiểm tra ảnh hưởng của lượng nước tưới đến chiều cao cây, đại lượng nào phải được đo làm biến phụ thuộc?',N'Loại đất trồng cây',N'Thể tích nước tưới',N'Chiều cao cây sau thời gian xác định',N'Số lần tưới được quy định',N'C',N'Sinh học',N'Đáp án C theo hướng dẫn chấm của đề tham khảo giữa học kì I Sinh học 10, đề số 3 (câu 2).',N'SPT-SINH-MAU01',N'TN',0.25,N''),
(N'Một học sinh dùng kính hiển vi để ghi lại hình dạng của tế bào biểu bì hành mà không tác động làm thay đổi mẫu. Phương pháp chủ yếu được sử dụng là gì?',N'Thực nghiệm có đối chứng',N'Mô hình hóa toán học',N'Quan sát',N'Điều tra bằng bảng hỏi',N'C',N'Sinh học',N'Đáp án C theo hướng dẫn chấm của đề kiểm tra giữa học kì I Sinh học 10, mã đề 01 (câu 2).',N'SPT-SINH-MAU01',N'TN',0.25,N''),
(N'Để nghiên cứu ảnh hưởng của ánh sáng đến sinh trưởng cây, hoạt động nào là một bước của phương pháp thực nghiệm?',N'Thay đổi ánh sáng và đồng thời thay mọi điều kiện khác',N'Bố trí các nhóm cây tương đồng, thay đổi mức chiếu sáng cần khảo sát',N'Chỉ lựa chọn kết quả đúng với dự đoán ban đầu',N'Bỏ qua việc ghi lại chiều cao cây theo thời gian',N'B',N'Sinh học',N'Đáp án B theo hướng dẫn chấm của đề kiểm tra giữa học kì I Sinh học 10, mã đề 02 (câu 2).',N'SPT-SINH-MAU01',N'TN',0.25,N''),
(N'Thuốc thử Benedict ban đầu có màu gì?',N'Xanh lam',N'Đỏ gạch',N'Tím',N'Vàng',N'A',N'Sinh học',N'Đáp án A theo hướng dẫn chấm của bộ 20 câu nhận biết glucose, lipid, protein (câu 2).',N'SPT-SINH-MAU01',N'TN',0.25,N''),
(N'Cấp tổ chức sống nào hình thành trực tiếp từ các cơ thể cùng loài có khả năng sinh sản trong một khu vực?',N'Quần thể',N'Quần xã',N'Hệ sinh thái',N'Sinh quyển',N'A',N'Sinh học',N'Đáp án A theo hướng dẫn chấm của đề tham khảo giữa học kì I Sinh học 10, đề số 3 (câu 3).',N'SPT-SINH-MAU01',N'TN',0.25,N''),
(N'Dãy nào xếp đúng các cấp độ tổ chức sống từ thấp đến cao?',N'Tế bào → cơ thể → quần thể → quần xã → hệ sinh thái',N'Tế bào → quần thể → cơ thể → hệ sinh thái → quần xã',N'Cơ thể → tế bào → quần thể → quần xã → hệ sinh thái',N'Tế bào → cơ thể → quần xã → quần thể → hệ sinh thái',N'A',N'Sinh học',N'Đáp án A theo hướng dẫn chấm của đề kiểm tra giữa học kì I Sinh học 10, mã đề 01 (câu 3).',N'SPT-SINH-MAU01',N'TN',0.25,N''),
(N'Cấp tổ chức nào gồm các cá thể cùng loài sống trong một khu vực xác định ở cùng thời điểm?',N'Quần xã',N'Hệ sinh thái',N'Sinh quyển',N'Quần thể',N'D',N'Sinh học',N'Đáp án D theo hướng dẫn chấm của đề kiểm tra giữa học kì I Sinh học 10, mã đề 02 (câu 3).',N'SPT-SINH-MAU01',N'TN',0.25,N''),
(N'Khi thực hiện phép thử Benedict để nhận biết glucose, cần thực hiện thao tác nào sau đây?',N'Làm lạnh hỗn hợp',N'Đặt hỗn hợp trong bóng tối',N'Đun nóng hỗn hợp trong bể nước nóng',N'Chiếu ánh sáng vào hỗn hợp',N'C',N'Sinh học',N'Đáp án C theo hướng dẫn chấm của bộ 20 câu nhận biết glucose, lipid, protein (câu 3).',N'SPT-SINH-MAU01',N'TN',0.25,N''),
(N'Nói về tế bào nhân sơ:',N'Chưa có nhân hoàn chỉnh.',N'Có ti thể để hô hấp.',N'Có ribosome.',N'Thường lớn hơn tế bào nhân thực.',N'DSDS',N'Sinh học',N'Tế bào nhân sơ không có bào quan có màng như ti thể và có kích thước nhỏ hơn tế bào nhân thực.',N'SPT-SINH-MAU01',N'DS',1,N''),
(N'Nói về phân tử DNA:',N'Được cấu tạo từ các nucleotide A, T, G, C.',N'A liên kết với T bằng 2 liên kết hydrogen.',N'G liên kết với C bằng 2 liên kết hydrogen.',N'Nhân đôi theo nguyên tắc bổ sung và bán bảo tồn.',N'DDSD',N'Sinh học',N'Cặp G – C liên kết với nhau bằng 3 liên kết hydrogen.',N'SPT-SINH-MAU01',N'DS',1,N''),
(N'Nói về quang hợp ở thực vật:',N'Diễn ra trong lục lạp.',N'Pha sáng diễn ra ở chất nền (stroma).',N'O2 thải ra có nguồn gốc từ nước.',N'Pha tối không cần sản phẩm của pha sáng.',N'DSDS',N'Sinh học',N'Pha sáng diễn ra trên màng thylakoid; pha tối dùng ATP và NADPH do pha sáng tạo ra.',N'SPT-SINH-MAU01',N'DS',1,N''),
(N'Một gene có tổng 3000 nucleotide, trong đó A = 600. Số nucleotide loại G là bao nhiêu?',N'',N'',N'',N'',N'900',N'Sinh học',N'G = (3000 − 2·600)/2 = 900.',N'SPT-SINH-MAU01',N'NG',0.25,N''),
(N'Một tế bào nguyên phân liên tiếp 4 lần tạo ra bao nhiêu tế bào con?',N'',N'',N'',N'',N'16',N'Sinh học',N'2⁴ = 16.',N'SPT-SINH-MAU01',N'NG',0.25,N''),
(N'Ở người 2n = 46. Mỗi giao tử bình thường có bao nhiêu nhiễm sắc thể?',N'',N'',N'',N'',N'23',N'Sinh học',N'Giao tử mang bộ đơn bội n = 23.',N'SPT-SINH-MAU01',N'NG',0.25,N''),
(N'Một đoạn DNA dài 5100 Å có bao nhiêu cặp nucleotide?',N'',N'',N'',N'',N'1500',N'Sinh học',N'5100 / 3,4 = 1500 cặp.',N'SPT-SINH-MAU01',N'NG',0.25,N''),
(N'Phân biệt kết quả của nguyên phân và giảm phân (số tế bào con và bộ nhiễm sắc thể) từ một tế bào 2n.',N'',N'',N'',N'',N'',N'Sinh học',N'Nguyên phân: 2 tế bào con, mỗi tế bào 2n. Giảm phân: 4 tế bào con, mỗi tế bào n.',N'SPT-SINH-MAU01',N'TL',1,N'0.5|Nguyên phân tạo 2 tế bào con 2n|2tếbào;haitếbào
0.5|Giảm phân tạo 4 tế bào con n|4tếbào;bốntếbào'),
(N'Vì sao nước có vai trò quan trọng đối với tế bào?',N'',N'',N'',N'',N'',N'Sinh học',N'Nước là dung môi, là môi trường và nguyên liệu của các phản ứng sinh hóa, giúp điều hòa nhiệt độ.',N'SPT-SINH-MAU01',N'TL',1,N'0.5|Là dung môi hòa tan nhiều chất|dung môi
0.25|Là môi trường cho phản ứng|phản ứng
0.25|Góp phần điều hòa nhiệt độ|nhiệt'),
(N'Nêu vai trò của enzyme trong chuyển hóa vật chất.',N'',N'',N'',N'',N'',N'Sinh học',N'Enzyme là chất xúc tác sinh học, làm giảm năng lượng hoạt hóa nên tăng tốc độ phản ứng và không bị tiêu hao.',N'SPT-SINH-MAU01',N'TL',1,N'0.5|Xúc tác, làm tăng tốc độ phản ứng|xúc tác;tăng tốc
0.5|Làm giảm năng lượng hoạt hóa|năng lượng hoạt hóa');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'SPT-LICHSU-MAU01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'SPT-LICHSU-MAU01', N'Đề mẫu SPT môn Lịch sử', N'Lịch sử', 60, N'Đề mẫu theo cấu trúc SPT, thang 10 điểm. Nhóm biên soạn, chưa được giáo viên thẩm định. Điểm từng phần do nhóm đặt.', N'SPT', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'SPT-LICHSU-MAU01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Hội nghị thành lập Đảng Cộng sản Việt Nam (1930) do ai chủ trì?',N'Nguyễn Ái Quốc',N'Trần Phú',N'Trường Chinh',N'Lê Hồng Phong',N'A',N'Lịch sử',N'Nguyễn Ái Quốc chủ trì hội nghị hợp nhất tại Hương Cảng (Trung Quốc).',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Nhà nước đầu tiên của người Việt là:',N'Âu Lạc',N'Văn Lang',N'Đại Việt',N'Đại Cồ Việt',N'B',N'Lịch sử',N'Nhà nước Văn Lang do các vua Hùng đứng đầu.',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Thực dân Pháp nổ súng xâm lược nước ta tại Đà Nẵng vào năm:',N'1884',N'1945',N'1802',N'1858',N'D',N'Lịch sử',N'Ngày 1/9/1858 liên quân Pháp – Tây Ban Nha tấn công Đà Nẵng.',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Chiến tranh thế giới thứ nhất diễn ra trong khoảng thời gian:',N'1939 – 1945',N'1905 – 1910',N'1914 – 1918',N'1920 – 1925',N'C',N'Lịch sử',N'Chiến tranh thế giới thứ nhất kéo dài từ 1914 đến 1918.',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Lời kêu gọi toàn quốc kháng chiến của Chủ tịch Hồ Chí Minh ra đời ngày:',N'7/5/1954',N'2/9/1945',N'19/12/1946',N'6/1/1946',N'C',N'Lịch sử',N'Đêm 19/12/1946 cuộc kháng chiến toàn quốc bùng nổ.',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Kinh đô của nước Âu Lạc là:',N'Thăng Long',N'Phong Châu',N'Cổ Loa',N'Hoa Lư',N'C',N'Lịch sử',N'An Dương Vương đóng đô ở Cổ Loa.',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Nguyễn Tất Thành ra đi tìm đường cứu nước vào năm:',N'1930',N'1945',N'1920',N'1911',N'D',N'Lịch sử',N'Ngày 5/6/1911 tại bến cảng Nhà Rồng.',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Chiến tranh thế giới thứ hai kết thúc vào năm:',N'1950',N'1945',N'1939',N'1918',N'B',N'Lịch sử',N'Nhật Bản đầu hàng tháng 8/1945.',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Chiến dịch Việt Bắc thu – đông diễn ra năm:',N'1947',N'1953',N'1950',N'1946',N'A',N'Lịch sử',N'Chiến dịch Việt Bắc thu – đông 1947 đánh bại cuộc tấn công của Pháp lên căn cứ địa.',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Chiến thắng Bạch Đằng năm 938 gắn với tên tuổi của:',N'Lê Hoàn',N'Lý Thường Kiệt',N'Ngô Quyền',N'Trần Hưng Đạo',N'C',N'Lịch sử',N'Ngô Quyền đánh tan quân Nam Hán trên sông Bạch Đằng năm 938.',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Đảng Cộng sản Việt Nam được thành lập năm:',N'1925',N'1930',N'1941',N'1945',N'B',N'Lịch sử',N'Hội nghị thành lập Đảng đầu năm 1930.',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Tổ chức Liên hợp quốc được thành lập năm:',N'1945',N'1967',N'1949',N'1919',N'A',N'Lịch sử',N'Hiến chương Liên hợp quốc có hiệu lực ngày 24/10/1945.',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Chiến dịch Biên giới thu – đông diễn ra năm:',N'1954',N'1950',N'1951',N'1947',N'B',N'Lịch sử',N'Chiến dịch Biên giới 1950 khai thông biên giới Việt – Trung.',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Năm 1010, Lý Công Uẩn dời đô từ Hoa Lư về:',N'Cổ Loa',N'Tây Đô',N'Đại La (đổi tên là Thăng Long)',N'Phú Xuân',N'C',N'Lịch sử',N'Chiếu dời đô năm 1010, Đại La đổi tên là Thăng Long.',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Cách mạng tháng Tám thành công vào năm:',N'1954',N'1975',N'1930',N'1945',N'D',N'Lịch sử',N'Tổng khởi nghĩa giành chính quyền tháng 8/1945.',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Hiệp hội các quốc gia Đông Nam Á (ASEAN) được thành lập năm:',N'1975',N'1995',N'1945',N'1967',N'D',N'Lịch sử',N'Tuyên bố Băng Cốc ngày 8/8/1967.',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Chiến dịch Điện Biên Phủ diễn ra trong:',N'81 ngày đêm',N'30 ngày đêm',N'56 ngày đêm',N'60 ngày đêm',N'C',N'Lịch sử',N'Từ 13/3 đến 7/5/1954, tổng cộng 56 ngày đêm.',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Ba lần kháng chiến chống quân Mông – Nguyên diễn ra dưới triều đại:',N'Nhà Lê sơ',N'Nhà Hồ',N'Nhà Lý',N'Nhà Trần',N'D',N'Lịch sử',N'Nhà Trần ba lần đánh thắng Mông – Nguyên (1258, 1285, 1287–1288).',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Mặt trận Việt Minh được thành lập năm:',N'1936',N'1930',N'1945',N'1941',N'D',N'Lịch sử',N'Thành lập theo chủ trương của Hội nghị Trung ương 8 (5/1941).',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Cách mạng tháng Mười Nga thành công năm:',N'1789',N'1905',N'1945',N'1917',N'D',N'Lịch sử',N'Cách mạng tháng Mười Nga năm 1917.',N'SPT-LICHSU-MAU01',N'TN',0.25,N''),
(N'Nói về Cách mạng tháng Tám năm 1945 ở Việt Nam:',N'Giành thắng lợi trong tháng 8 năm 1945.',N'Dẫn tới sự ra đời của nước Việt Nam Dân chủ Cộng hòa ngày 2/9/1945.',N'Diễn ra khi phát xít Nhật chưa đầu hàng Đồng minh.',N'Lật đổ chế độ phong kiến ở Việt Nam.',N'DDSD',N'Lịch sử',N'Tổng khởi nghĩa nổ ra sau khi Nhật tuyên bố đầu hàng Đồng minh (giữa tháng 8/1945).',N'SPT-LICHSU-MAU01',N'DS',1,N''),
(N'Nói về chiến dịch Điện Biên Phủ năm 1954:',N'Kết thúc thắng lợi ngày 7/5/1954.',N'Đại tướng Võ Nguyên Giáp là Tư lệnh chiến dịch.',N'Địa bàn chiến dịch thuộc tỉnh Lạng Sơn.',N'Góp phần quyết định vào việc kí Hiệp định Genève.',N'DDSD',N'Lịch sử',N'Điện Biên Phủ nằm ở vùng Tây Bắc, nay thuộc tỉnh Điện Biên.',N'SPT-LICHSU-MAU01',N'DS',1,N''),
(N'Phân tích ý nghĩa lịch sử của Cách mạng tháng Tám năm 1945.',N'',N'',N'',N'',N'',N'Lịch sử',N'Phá bỏ ách thực dân – phát xít và chế độ phong kiến, đem lại độc lập, lập nước Việt Nam Dân chủ Cộng hòa, cổ vũ phong trào giải phóng dân tộc.',N'SPT-LICHSU-MAU01',N'TL',3,N'0.75|Giành độc lập cho dân tộc|độc lập
0.75|Lật đổ ách thực dân, phát xít và chế độ phong kiến|phong kiến;thực dân
0.75|Ra đời nhà nước dân chủ, nhân dân làm chủ|dân chủ cộng hòa;làm chủ
0.75|Cổ vũ phong trào giải phóng dân tộc trên thế giới|giải phóng dân tộc;thế giới');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'SPT-DIALY-MAU01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'SPT-DIALY-MAU01', N'Đề mẫu SPT môn Địa lý', N'Địa lý', 60, N'Đề mẫu theo cấu trúc SPT, thang 10 điểm. Nhóm biên soạn, chưa được giáo viên thẩm định. Điểm từng phần do nhóm đặt.', N'SPT', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'SPT-DIALY-MAU01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Thủ đô Hà Nội thuộc vùng:',N'Đồng bằng sông Hồng',N'Đông Nam Bộ',N'Trung du và miền núi Bắc Bộ',N'Bắc Trung Bộ',N'A',N'Địa lý',N'Hà Nội là trung tâm của vùng Đồng bằng sông Hồng.',N'SPT-DIALY-MAU01',N'TN',0.25,N''),
(N'Đường bờ biển nước ta (từ Móng Cái đến Hà Tiên) dài khoảng:',N'4550 km',N'3260 km',N'1650 km',N'2360 km',N'B',N'Địa lý',N'Đường bờ biển Việt Nam dài khoảng 3260 km, không tính các đảo.',N'SPT-DIALY-MAU01',N'TN',0.25,N''),
(N'Thành phố trực thuộc trung ương có số dân đông nhất nước ta là:',N'Đà Nẵng',N'TP. Hồ Chí Minh',N'Hà Nội',N'Hải Phòng',N'B',N'Địa lý',N'TP. Hồ Chí Minh là đô thị đông dân nhất cả nước.',N'SPT-DIALY-MAU01',N'TN',0.25,N''),
(N'Đại dương có diện tích lớn nhất thế giới là:',N'Đại Tây Dương',N'Ấn Độ Dương',N'Thái Bình Dương',N'Bắc Băng Dương',N'C',N'Địa lý',N'Thái Bình Dương chiếm khoảng một phần ba diện tích bề mặt Trái Đất.',N'SPT-DIALY-MAU01',N'TN',0.25,N''),
(N'TP. Hồ Chí Minh thuộc vùng:',N'Tây Nguyên',N'Đồng bằng sông Cửu Long',N'Duyên hải Nam Trung Bộ',N'Đông Nam Bộ',N'D',N'Địa lý',N'TP. Hồ Chí Minh là trung tâm kinh tế của Đông Nam Bộ.',N'SPT-DIALY-MAU01',N'TN',0.25,N''),
(N'Tổng diện tích lãnh thổ (đất liền và các đảo) của nước ta khoảng:',N'131 nghìn km²',N'431 nghìn km²',N'231 nghìn km²',N'331 nghìn km²',N'D',N'Địa lý',N'Diện tích nước ta khoảng 331 nghìn km².',N'SPT-DIALY-MAU01',N'TN',0.25,N''),
(N'Theo Tổng cục Thống kê, dân số trung bình của nước ta năm 2023 khoảng:',N'120 triệu người',N'100,3 triệu người',N'85 triệu người',N'70 triệu người',N'B',N'Địa lý',N'Dân số trung bình năm 2023 ước tính 100,3 triệu người.',N'SPT-DIALY-MAU01',N'TN',0.25,N''),
(N'Châu lục có diện tích lớn nhất là:',N'Châu Mỹ',N'Châu Âu',N'Châu Phi',N'Châu Á',N'D',N'Địa lý',N'Châu Á rộng khoảng 44 triệu km².',N'SPT-DIALY-MAU01',N'TN',0.25,N''),
(N'Thành phố Cần Thơ thuộc vùng:',N'Đồng bằng sông Cửu Long',N'Tây Nguyên',N'Đông Nam Bộ',N'Duyên hải Nam Trung Bộ',N'A',N'Địa lý',N'Cần Thơ là thành phố trung tâm của Đồng bằng sông Cửu Long.',N'SPT-DIALY-MAU01',N'TN',0.25,N''),
(N'Hai quần đảo xa bờ của Việt Nam trên Biển Đông là:',N'Côn Đảo và Phú Quốc',N'Cát Bà và Bạch Long Vĩ',N'Hoàng Sa và Trường Sa',N'Thổ Chu và Lý Sơn',N'C',N'Địa lý',N'Quần đảo Hoàng Sa và Trường Sa nằm xa bờ trên Biển Đông.',N'SPT-DIALY-MAU01',N'TN',0.25,N''),
(N'Dân tộc có số dân đông nhất ở nước ta là:',N'Thái',N'Mường',N'Kinh',N'Tày',N'C',N'Địa lý',N'Người Kinh chiếm khoảng 85% dân số.',N'SPT-DIALY-MAU01',N'TN',0.25,N''),
(N'Đỉnh núi cao nhất thế giới là:',N'Kilimanjaro',N'Mont Blanc',N'Phan-xi-păng',N'Everest',N'D',N'Địa lý',N'Đỉnh Everest (dãy Himalaya) cao khoảng 8849 m.',N'SPT-DIALY-MAU01',N'TN',0.25,N''),
(N'Nói về vị trí địa lí của Việt Nam:',N'Nằm ở rìa phía đông bán đảo Đông Dương.',N'Phần đất liền nằm trong vùng nội chí tuyến bán cầu Bắc.',N'Không tiếp giáp biển.',N'Phần lớn lãnh thổ thuộc múi giờ số 7.',N'DDSD',N'Địa lý',N'Việt Nam có đường bờ biển dài, tiếp giáp Biển Đông.',N'SPT-DIALY-MAU01',N'DS',1,N''),
(N'Nói về khí hậu Việt Nam:',N'Mang tính chất nhiệt đới ẩm gió mùa.',N'Gió mùa Đông Bắc ảnh hưởng mạnh nhất ở Nam Bộ.',N'Lượng mưa trung bình năm lớn.',N'Tổng số giờ nắng thấp hơn các nước vùng ôn đới.',N'DSDS',N'Địa lý',N'Gió mùa Đông Bắc ảnh hưởng mạnh nhất ở miền Bắc; nước ta nhận lượng nhiệt, nắng dồi dào.',N'SPT-DIALY-MAU01',N'DS',1,N''),
(N'Nói về dân cư Việt Nam:',N'Có 54 dân tộc cùng sinh sống.',N'Dân cư phân bố đồng đều giữa đồng bằng và miền núi.',N'Đồng bằng sông Hồng có mật độ dân số cao.',N'Tỉ lệ dân thành thị đang giảm dần.',N'DSDS',N'Địa lý',N'Dân cư tập trung đông ở đồng bằng; tỉ lệ dân thành thị có xu hướng tăng.',N'SPT-DIALY-MAU01',N'DS',1,N''),
(N'Một địa phương có 200 000 người, diện tích 500 km². Mật độ dân số là bao nhiêu người/km²?',N'',N'',N'',N'',N'400',N'Địa lý',N'200 000 / 500 = 400.',N'SPT-DIALY-MAU01',N'NG',0.5,N''),
(N'Nơi có nhiệt độ trung bình tháng cao nhất 29°C và thấp nhất 17°C thì biên độ nhiệt năm là bao nhiêu °C?',N'',N'',N'',N'',N'12',N'Địa lý',N'29 − 17 = 12.',N'SPT-DIALY-MAU01',N'NG',0.5,N''),
(N'Tỉ suất sinh 15‰, tỉ suất tử 6‰. Tỉ lệ gia tăng dân số tự nhiên là bao nhiêu %?',N'',N'',N'',N'',N'0,9',N'Địa lý',N'(15 − 6)‰ = 9‰ = 0,9%.',N'SPT-DIALY-MAU01',N'NG',0.5,N''),
(N'Trên bản đồ tỉ lệ 1 : 1 000 000, khoảng cách 5 cm ứng với bao nhiêu km ngoài thực địa?',N'',N'',N'',N'',N'50',N'Địa lý',N'5 cm × 1 000 000 = 5 000 000 cm = 50 km.',N'SPT-DIALY-MAU01',N'NG',0.5,N''),
(N'Nêu những thuận lợi của biển đối với phát triển kinh tế Việt Nam.',N'',N'',N'',N'',N'',N'Địa lý',N'Biển cho nguồn lợi thủy sản, du lịch, giao thông hàng hải và khoáng sản (dầu khí, muối, cát).',N'SPT-DIALY-MAU01',N'TL',2,N'0.5|Khai thác và nuôi trồng thủy sản|thủy sản;hải sản;đánh bắt
0.5|Du lịch biển đảo|du lịch
0.5|Giao thông vận tải biển, cảng|cảng;giao thông;vận tải
0.5|Khoáng sản: dầu khí, muối|dầu;khí đốt;muối');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'SPT-TIENGANH-MAU01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'SPT-TIENGANH-MAU01', N'Đề mẫu SPT môn Tiếng Anh', N'Tiếng Anh', 60, N'Đề mẫu theo cấu trúc SPT, thang 10 điểm. Nhóm biên soạn, chưa được giáo viên thẩm định. Điểm từng phần do nhóm đặt.', N'SPT', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'SPT-TIENGANH-MAU01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'The ___ of the bridge took two years. (CONSTRUCT)',N'constructive',N'construct',N'construction',N'constructed',N'C',N'Tiếng Anh',N'After “the” we need a noun: construction.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'I ___ to the cinema last night.',N'am going',N'go',N'went',N'have gone',N'C',N'Tiếng Anh',N'“Last night” → past simple: went.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'Choose the word OPPOSITE in meaning to “ancient”.',N'old',N'modern',N'antique',N'historic',N'B',N'Tiếng Anh',N'“Ancient” means very old; the opposite is “modern”.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'A: “How are you?” – B: “___”',N'I''m a student.',N'I''m from Hanoi.',N'I''m 18 years old.',N'I''m fine, thank you.',N'D',N'Tiếng Anh',N'The usual reply to “How are you?” is about your health or feelings.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'She sings ___. (BEAUTIFUL)',N'beauty',N'beautiful',N'beautifully',N'beautify',N'C',N'Tiếng Anh',N'An adverb modifies the verb “sings”.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'They ___ football at the moment.',N'play',N'played',N'are playing',N'have played',N'C',N'Tiếng Anh',N'“At the moment” → present continuous.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'Choose the word CLOSEST in meaning to “happy”.',N'angry',N'sad',N'tired',N'glad',N'D',N'Tiếng Anh',N'“Glad” is a synonym of “happy”.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'A: “Would you like a cup of tea?” – B: “___”',N'Good luck.',N'Never mind.',N'Yes, please.',N'You''re welcome.',N'C',N'Tiếng Anh',N'“Yes, please” accepts an offer politely.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'He is a ___ driver; he never has accidents. (CARE)',N'carefully',N'care',N'careful',N'carelessness',N'C',N'Tiếng Anh',N'An adjective goes before the noun “driver”.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'She has worked here ___ five years.',N'for',N'in',N'ago',N'since',N'A',N'Tiếng Anh',N'“For” + a period of time with the present perfect.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'A person who treats sick animals is called a ___.',N'chef',N'dentist',N'pilot',N'vet',N'D',N'Tiếng Anh',N'A vet (veterinarian) is an animal doctor.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'A: “Thank you for your help.” – B: “___”',N'Yes, please.',N'You''re welcome.',N'Good luck.',N'Same to you.',N'B',N'Tiếng Anh',N'“You''re welcome” is the reply to thanks.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'Choose the noun form of “happy”.',N'happily',N'happiness',N'unhappy',N'happier',N'B',N'Tiếng Anh',N'The suffix -ness forms the noun: happiness.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'Water ___ at 100 degrees Celsius.',N'is boiling',N'boils',N'has boiled',N'boiled',N'B',N'Tiếng Anh',N'A general truth → present simple.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'Which word means “to make something smaller or less”?',N'increase',N'reduce',N'extend',N'expand',N'B',N'Tiếng Anh',N'“Reduce” means to make smaller; the others mean to make bigger.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'A: “Can I borrow your pen?” – B: “___”',N'I''m sorry to hear that.',N'Sure, here you are.',N'Bless you.',N'Congratulations!',N'B',N'Tiếng Anh',N'Agreeing to lend something: “Sure, here you are.”',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'Choose the adjective form of “danger”.',N'dangers',N'dangerously',N'endanger',N'dangerous',N'D',N'Tiếng Anh',N'The suffix -ous forms the adjective: dangerous.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'By the time we arrived, the film ___.',N'has started',N'is starting',N'starts',N'had started',N'D',N'Tiếng Anh',N'An action before another past action → past perfect.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'She is very ___; she always helps other people.',N'selfish',N'kind',N'rude',N'lazy',N'B',N'Tiếng Anh',N'Helping others shows that she is kind.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'A: “I passed the exam!” – B: “___”',N'Same to you.',N'Bless you.',N'Never mind.',N'Congratulations!',N'D',N'Tiếng Anh',N'We congratulate someone on good news.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'The opposite of “possible” is ___.',N'inpossible',N'impossible',N'unpossible',N'dispossible',N'B',N'Tiếng Anh',N'Prefix im- is used before p: impossible.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'I will call you when I ___ home.',N'got',N'am getting',N'get',N'will get',N'C',N'Tiếng Anh',N'Time clauses with “when” use the present simple for the future.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'Choose the word OPPOSITE in meaning to “expensive”.',N'valuable',N'costly',N'precious',N'cheap',N'D',N'Tiếng Anh',N'“Cheap” is the opposite of “expensive”.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'The question “What does she look like?” asks about her ___.',N'address',N'appearance',N'hobbies',N'job',N'B',N'Tiếng Anh',N'“What does … look like?” asks about physical appearance.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'The opposite of “agree” is ___.',N'unagree',N'inagree',N'disagree',N'imagree',N'C',N'Tiếng Anh',N'Prefix dis- with the verb agree: disagree.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'If it rains tomorrow, we ___ at home.',N'stay',N'would stay',N'stayed',N'will stay',N'D',N'Tiếng Anh',N'First conditional: If + present simple, will + V.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'The ___ of this city is about eight million people.',N'population',N'position',N'popular',N'pollution',N'A',N'Tiếng Anh',N'“Population” is the number of people living in a place.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'A: “How often do you go swimming?” – B: “___”',N'By bus.',N'For two hours.',N'Since 2020.',N'Twice a week.',N'D',N'Tiếng Anh',N'“How often” asks about frequency.',N'SPT-TIENGANH-MAU01',N'TN',0.25,N''),
(N'Write the correct form of the word in brackets: She sings very ______. (BEAUTIFUL)',N'',N'',N'',N'',N'beautifully',N'Tiếng Anh',N'Cần trạng từ bổ nghĩa cho động từ sings.',N'SPT-TIENGANH-MAU01',N'NG',0.25,N''),
(N'Write the correct form of the word in brackets: He is the ______ student in my class. (TALL)',N'',N'',N'',N'',N'tallest',N'Tiếng Anh',N'So sánh nhất sau mạo từ the.',N'SPT-TIENGANH-MAU01',N'NG',0.25,N''),
(N'Write the correct form of the verb in brackets: I look forward to ______ you soon. (SEE)',N'',N'',N'',N'',N'seeing',N'Tiếng Anh',N'look forward to + V-ing.',N'SPT-TIENGANH-MAU01',N'NG',0.25,N''),
(N'Write the correct form of the verb in brackets: If I ______ rich, I would travel around the world. (BE)',N'',N'',N'',N'',N'were;was',N'Tiếng Anh',N'Câu điều kiện loại 2.',N'SPT-TIENGANH-MAU01',N'NG',0.25,N''),
(N'Write a paragraph of about 80–100 words about the benefits of reading books.',N'',N'',N'',N'',N'',N'Tiếng Anh',N'Gợi ý: reading widens knowledge, improves vocabulary, helps readers relax and trains imagination and concentration.',N'SPT-TIENGANH-MAU01',N'TL',2,N'0.5|Mentions knowledge|knowledge
0.5|Mentions vocabulary or language|vocabulary;language;words
0.5|Mentions relaxation or reducing stress|relax;stress;entertain
0.5|Mentions imagination or concentration|imagination;focus;concentrat;creativ');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'TOAN-TULUAN01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'TOAN-TULUAN01', N'Đề tự luận Toán số 01', N'Toán', 60, N'3 câu tự luận, AI hoặc giáo viên chấm. Nhóm biên soạn, chưa được giáo viên thẩm định.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'TOAN-TULUAN01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Tính đạo hàm và xét tính đơn điệu của hàm số y = x³ − 3x² + 1.',N'',N'',N'',N'',N'',N'Toán',N'y'' = 3x(x − 2). Đồng biến trên (−∞; 0) và (2; +∞), nghịch biến trên (0; 2).',N'TOAN-TULUAN01',N'TL',2.5,N'0.75|Đạo hàm y'' = 3x² − 6x|3x²-6x;3x^2-6x
0.75|Nghiệm x = 0 và x = 2|x=2
1|Nghịch biến trên (0; 2), đồng biến trên các khoảng còn lại|(0;2)'),
(N'Cho cấp số nhân có u1 = 2 và công bội q = 3. Tính u5 và tổng 5 số hạng đầu. Trình bày công thức.',N'',N'',N'',N'',N'',N'Toán',N'u5 = 2·3⁴ = 162; S5 = 2(3⁵ − 1)/(3 − 1) = 242.',N'TOAN-TULUAN01',N'TL',2,N'1|u5 = 162|162
1|S5 = 242|242'),
(N'Một hộp có 4 bi đỏ và 6 bi xanh. Lấy ngẫu nhiên 2 bi. Tính xác suất lấy được 2 bi cùng màu.',N'',N'',N'',N'',N'',N'Toán',N'n(Ω) = C(10,2) = 45; thuận lợi C(4,2) + C(6,2) = 21; P = 21/45 = 7/15.',N'TOAN-TULUAN01',N'TL',2.5,N'1|Số phần tử không gian mẫu 45|45
1|Số kết quả thuận lợi 6 + 15 = 21|21
0.5|Xác suất 7/15|7/15;21/45');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'NGUVAN-TULUAN01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'NGUVAN-TULUAN01', N'Đề tự luận Ngữ văn số 01', N'Ngữ văn', 60, N'3 câu tự luận, AI hoặc giáo viên chấm. Nhóm biên soạn, chưa được giáo viên thẩm định.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'NGUVAN-TULUAN01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Viết bài văn ngắn (khoảng 300 chữ) bàn về trách nhiệm của người trẻ đối với môi trường.',N'',N'',N'',N'',N'',N'Ngữ văn',N'Nêu thực trạng, khẳng định trách nhiệm của người trẻ, đưa việc làm cụ thể và dẫn chứng.',N'NGUVAN-TULUAN01',N'TL',2.5,N'0.75|Nêu được vấn đề môi trường|ô nhiễm;rác;biến đổi khí hậu
1|Trách nhiệm và việc làm cụ thể|trách nhiệm;phân loại;trồng cây;tiết kiệm
0.75|Dẫn chứng|ví dụ;chẳng hạn'),
(N'Phân tích tình cảm gia đình trong một tác phẩm văn học em đã học.',N'',N'',N'',N'',N'',N'Ngữ văn',N'Chọn tác phẩm phù hợp (ví dụ Chiếc lược ngà, Bếp lửa), phân tích chi tiết, nhận xét nghệ thuật.',N'NGUVAN-TULUAN01',N'TL',2.5,N'0.75|Giới thiệu đúng tác phẩm, tác giả|tác phẩm;tác giả;bài thơ;truyện
1.25|Phân tích biểu hiện tình cảm|tình cha;tình mẹ;tình bà;yêu thương
0.5|Nhận xét nghệ thuật|nghệ thuật;hình ảnh;giọng điệu'),
(N'Nêu cảm nhận về ý nghĩa của quê hương đối với mỗi con người.',N'',N'',N'',N'',N'',N'Ngữ văn',N'Quê hương gắn với tuổi thơ, là nguồn cội nâng đỡ tinh thần; cần biết trân trọng và đóng góp.',N'NGUVAN-TULUAN01',N'TL',2.5,N'1|Quê hương là nơi sinh ra, lớn lên, lưu giữ kỉ niệm|sinh ra;lớn lên;kỉ niệm;kỷ niệm
1|Nguồn nâng đỡ tinh thần|tinh thần;nguồn cội;trở về
0.5|Liên hệ bản thân|em;bản thân');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'TIENGANH-TULUAN01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'TIENGANH-TULUAN01', N'Đề tự luận Tiếng Anh số 01', N'Tiếng Anh', 60, N'3 câu tự luận, AI hoặc giáo viên chấm. Nhóm biên soạn, chưa được giáo viên thẩm định.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'TIENGANH-TULUAN01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Write a paragraph (100–120 words) about the advantages and disadvantages of studying online.',N'',N'',N'',N'',N'',N'Tiếng Anh',N'Mention flexibility and saving time; then distraction and unstable internet; link ideas clearly.',N'TIENGANH-TULUAN01',N'TL',2.5,N'1|At least one advantage|flexible;save;convenient;anywhere
1|At least one disadvantage|distract;lonely;internet;health;discipline
0.5|Linking words|however;firstly;in addition;on the other hand;moreover'),
(N'Write an email (80–100 words) to ask your teacher for advice about preparing for the aptitude test.',N'',N'',N'',N'',N'',N'Tiếng Anh',N'Dear Mr/Ms…, state the reason, ask two specific questions, thank the teacher and sign off.',N'TIENGANH-TULUAN01',N'TL',2,N'0.5|Greeting|dear
1|Asks for advice clearly|advice;could you;would you
0.5|Closing|regards;sincerely;thank you'),
(N'Describe a book or film you like and explain why (about 100 words).',N'',N'',N'',N'',N'',N'Tiếng Anh',N'Name the work, summarise briefly, give two reasons and your opinion.',N'TIENGANH-TULUAN01',N'TL',2.5,N'1|Names and describes the work|book;film;movie;story
1|Gives reasons|because;since;reason
0.5|Opinion|i think;i like;i love;favourite;favorite');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'VATLY-TULUAN01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'VATLY-TULUAN01', N'Đề tự luận Vật lý số 01', N'Vật lý', 60, N'3 câu tự luận, AI hoặc giáo viên chấm. Nhóm biên soạn, chưa được giáo viên thẩm định.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'VATLY-TULUAN01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Một con lắc lò xo gồm vật 100 g và lò xo k = 40 N/m. Tính tần số góc và chu kì dao động.',N'',N'',N'',N'',N'',N'Vật lý',N'ω = √(k/m) = √400 = 20 rad/s; T = 2π/ω ≈ 0,314 s.',N'VATLY-TULUAN01',N'TL',2.5,N'1.25|ω = 20 rad/s|20rad;ω=20
1.25|T = π/10 ≈ 0,314 s|0,314;0,31;π/10'),
(N'Hai điện trở 4 Ω và 6 Ω mắc nối tiếp vào hiệu điện thế 10 V. Tính cường độ dòng điện và hiệu điện thế trên mỗi điện trở.',N'',N'',N'',N'',N'',N'Vật lý',N'R = 10 Ω; I = 1 A; U1 = 4 V, U2 = 6 V.',N'VATLY-TULUAN01',N'TL',2.5,N'1|I = 1 A|i=1;1a
1.5|U1 = 4 V và U2 = 6 V|4v'),
(N'Nêu và giải thích một ứng dụng của hiện tượng phản xạ toàn phần.',N'',N'',N'',N'',N'',N'Vật lý',N'Cáp quang: ánh sáng truyền trong lõi chiết suất lớn, góc tới lớn hơn góc giới hạn nên bị phản xạ toàn phần liên tiếp.',N'VATLY-TULUAN01',N'TL',2.5,N'1|Nêu ứng dụng: cáp quang, lăng kính|cáp quang;sợi quang;lăng kính;nội soi
1.5|Điều kiện: từ môi trường chiết quang hơn, góc tới lớn hơn góc giới hạn|góc giới hạn;chiết suất');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'HOAHOC-TULUAN01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'HOAHOC-TULUAN01', N'Đề tự luận Hóa học số 01', N'Hóa học', 60, N'3 câu tự luận, AI hoặc giáo viên chấm. Nhóm biên soạn, chưa được giáo viên thẩm định.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'HOAHOC-TULUAN01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Hòa tan 5,6 g Fe vào dung dịch HCl dư. Tính khối lượng muối thu được (Fe = 56, Cl = 35,5).',N'',N'',N'',N'',N'',N'Hóa học',N'Fe + 2HCl → FeCl2 + H2; n = 0,1 mol; m = 0,1·127 = 12,7 g.',N'HOAHOC-TULUAN01',N'TL',2.5,N'0.75|Phương trình tạo FeCl2|fecl2
0.75|Số mol Fe = 0,1|0,1mol;=0,1
1|Khối lượng muối 12,7 g|12,7;12.7'),
(N'Giải thích nguyên nhân gây mưa acid và nêu một biện pháp hạn chế.',N'',N'',N'',N'',N'',N'Hóa học',N'SO2, NOx từ đốt nhiên liệu tạo H2SO4, HNO3 theo mưa; hạn chế bằng xử lí khí thải, dùng năng lượng sạch.',N'HOAHOC-TULUAN01',N'TL',2.5,N'1|Khí SO2, NOx|so2;nox;lưu huỳnh;nitrogen;nito
0.75|Tạo acid trong khí quyển|h2so4;hno3;axit;acid
0.75|Biện pháp|xử lí khí thải;xử lý khí thải;lọc;năng lượng sạch'),
(N'So sánh tính kim loại của Na, Mg và Al, giải thích dựa vào bảng tuần hoàn.',N'',N'',N'',N'',N'',N'Hóa học',N'Na > Mg > Al vì cùng chu kì 3, điện tích hạt nhân tăng, bán kính giảm nên khó nhường electron hơn.',N'HOAHOC-TULUAN01',N'TL',2.5,N'1.25|Thứ tự Na > Mg > Al|na>mg>al;na > mg
1.25|Cùng chu kì, điện tích hạt nhân tăng thì tính kim loại giảm|chu kì;chu kỳ;điện tích hạt nhân');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'SINH-TULUAN01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'SINH-TULUAN01', N'Đề tự luận Sinh học số 01', N'Sinh học', 60, N'3 câu tự luận, AI hoặc giáo viên chấm. Nhóm biên soạn, chưa được giáo viên thẩm định.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'SINH-TULUAN01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Trình bày vai trò của hô hấp tế bào.',N'',N'',N'',N'',N'',N'Sinh học',N'Hô hấp phân giải chất hữu cơ, tạo ATP cho mọi hoạt động sống và tạo sản phẩm trung gian.',N'SINH-TULUAN01',N'TL',2.5,N'1.25|Giải phóng năng lượng, tạo ATP|atp;năng lượng
1.25|Tạo sản phẩm trung gian cho tổng hợp chất|trung gian;tổng hợp'),
(N'Giải thích cơ chế đáp ứng miễn dịch khi tiêm vaccine.',N'',N'',N'',N'',N'',N'Sinh học',N'Vaccine mang kháng nguyên kích thích tạo kháng thể và tế bào nhớ, giúp phản ứng nhanh khi gặp mầm bệnh.',N'SINH-TULUAN01',N'TL',2.5,N'1|Đưa kháng nguyên đã giảm độc vào cơ thể|kháng nguyên
0.75|Cơ thể tạo kháng thể|kháng thể
0.75|Hình thành tế bào nhớ|tế bào nhớ;trí nhớ miễn dịch'),
(N'Nêu biện pháp bảo vệ đa dạng sinh học ở địa phương.',N'',N'',N'',N'',N'',N'Sinh học',N'Bảo vệ rừng và nơi sống, lập khu bảo tồn, cấm săn bắt trái phép, tuyên truyền cộng đồng.',N'SINH-TULUAN01',N'TL',2.5,N'1.25|Bảo vệ môi trường sống, rừng|rừng;môi trường sống;khu bảo tồn
1.25|Chống săn bắt, khai thác quá mức; tuyên truyền|săn bắt;khai thác;tuyên truyền');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'DIALY-TULUAN01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'DIALY-TULUAN01', N'Đề tự luận Địa lý số 01', N'Địa lý', 60, N'3 câu tự luận, AI hoặc giáo viên chấm. Nhóm biên soạn, chưa được giáo viên thẩm định.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'DIALY-TULUAN01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Phân tích thế mạnh để phát triển cây công nghiệp ở Tây Nguyên.',N'',N'',N'',N'',N'',N'Địa lý',N'Đất badan rộng, khí hậu cận xích đạo có hai mùa, phân hóa theo độ cao, lao động và thị trường.',N'DIALY-TULUAN01',N'TL',2.5,N'1|Đất ba dan màu mỡ|ba dan;bazan
0.75|Khí hậu cận xích đạo, phân mùa|khí hậu;mùa
0.75|Lao động, thị trường, cơ sở chế biến|lao động;thị trường;chế biến'),
(N'Nêu đặc điểm phân bố dân cư nước ta và hệ quả.',N'',N'',N'',N'',N'',N'Địa lý',N'Dân cư tập trung ở đồng bằng, thưa ở miền núi; gây khó khăn cho sử dụng lao động và khai thác tài nguyên.',N'DIALY-TULUAN01',N'TL',2.5,N'1.25|Không đều giữa đồng bằng và miền núi, thành thị và nông thôn|không đều;đồng bằng;miền núi
1.25|Hệ quả đến sử dụng lao động, tài nguyên|lao động;tài nguyên;sức ép'),
(N'Vì sao cần phát triển giao thông vận tải ở miền núi?',N'',N'',N'',N'',N'',N'Địa lý',N'Giao thông phá thế cô lập, thúc đẩy kinh tế, nâng cao đời sống và bảo đảm an ninh quốc phòng.',N'DIALY-TULUAN01',N'TL',2.5,N'1.25|Thúc đẩy kinh tế, giao lưu|kinh tế;giao lưu;trao đổi
1.25|Nâng cao đời sống, củng cố quốc phòng|đời sống;quốc phòng;an ninh');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'LICHSU-TULUAN01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'LICHSU-TULUAN01', N'Đề tự luận Lịch sử số 01', N'Lịch sử', 60, N'3 câu tự luận, AI hoặc giáo viên chấm. Nhóm biên soạn, chưa được giáo viên thẩm định.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'LICHSU-TULUAN01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Phân tích nguyên nhân thắng lợi của cuộc kháng chiến chống Pháp (1945 – 1954).',N'',N'',N'',N'',N'',N'Lịch sử',N'Đường lối lãnh đạo đúng, toàn dân đoàn kết, hậu phương vững chắc, liên minh Đông Dương và sự ủng hộ quốc tế.',N'LICHSU-TULUAN01',N'TL',2.5,N'0.75|Sự lãnh đạo đúng đắn của Đảng và Chủ tịch Hồ Chí Minh|lãnh đạo;hồ chí minh
0.75|Tinh thần đoàn kết, yêu nước|đoàn kết;yêu nước
0.5|Hậu phương, lực lượng vũ trang|hậu phương;quân đội;lực lượng vũ trang
0.5|Sự giúp đỡ quốc tế|quốc tế;trung quốc;liên xô;lào'),
(N'Trình bày ý nghĩa của công cuộc Đổi mới từ năm 1986.',N'',N'',N'',N'',N'',N'Lịch sử',N'Đưa đất nước thoát khủng hoảng, kinh tế tăng trưởng, đời sống cải thiện, mở rộng hội nhập.',N'LICHSU-TULUAN01',N'TL',2.5,N'1.25|Kinh tế phát triển, thoát khủng hoảng|kinh tế;khủng hoảng;tăng trưởng
0.75|Đời sống nâng cao|đời sống
0.5|Hội nhập quốc tế|hội nhập;quốc tế'),
(N'Nêu vai trò của ASEAN đối với khu vực Đông Nam Á.',N'',N'',N'',N'',N'',N'Lịch sử',N'ASEAN góp phần giữ hòa bình, ổn định và thúc đẩy hợp tác kinh tế, văn hóa giữa các nước.',N'LICHSU-TULUAN01',N'TL',2.5,N'1.25|Duy trì hòa bình, ổn định|hòa bình;ổn định
1.25|Thúc đẩy hợp tác phát triển kinh tế|hợp tác;kinh tế');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'TOAN-LT01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'TOAN-LT01', N'Luyện tính toán Toán số 01', N'Toán', 30, N'20 câu trắc nghiệm tính toán, đáp án được tính bằng chương trình.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'TOAN-LT01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Cấp số cộng (un) có u1 = 9 và công sai d = 7. Số hạng u24 bằng:',N'163',N'177',N'178',N'170',N'D',N'Toán',N'u24 = u1 + 23d = 170.',N'TOAN-LT01',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 2 và công bội q = 2. Số hạng u6 bằng:',N'64',N'128',N'12',N'32',N'A',N'Toán',N'u6 = 2·2^5 = 64.',N'TOAN-LT01',N'TN',1,N''),
(N'Cho f(x) = 1x³ + 6x² − 3x. Giá trị f′(1) bằng:',N'12',N'0',N'18',N'15',N'A',N'Toán',N'f′(x) = 3x² + 12x − 3.',N'TOAN-LT01',N'TN',1,N''),
(N'Tích phân của hàm số y = 2x + 3 trên đoạn [0; 4] bằng:',N'44',N'31',N'11',N'28',N'D',N'Toán',N'Nguyên hàm 1x² + 3x, thay x = 4 được 28.',N'TOAN-LT01',N'TN',1,N''),
(N'Số cách chọn 4 bạn từ một nhóm 7 bạn là:',N'70',N'28',N'840',N'35',N'D',N'Toán',N'C(7, 4) = 35.',N'TOAN-LT01',N'TN',1,N''),
(N'Hộp có 5 bi đỏ và 5 bi xanh. Lấy ngẫu nhiên 2 bi. Xác suất lấy được 2 bi đỏ là:',N'7/9',N'2/9',N'1/4',N'1/2',N'B',N'Toán',N'C(5,2)/C(10,2) = 2/9.',N'TOAN-LT01',N'TN',1,N''),
(N'Nghiệm của phương trình log cơ số 3 của (x − 9) bằng 2 là:',N'x = 18',N'x = 0',N'x = 9',N'x = 15',N'A',N'Toán',N'x − 9 = 3^2 nên x = 18.',N'TOAN-LT01',N'TN',1,N''),
(N'Nghiệm của phương trình 3^(x + 3) = 729 là:',N'x = 3',N'x = 2',N'x = 9',N'x = 6',N'A',N'Toán',N'x + 3 = 6.',N'TOAN-LT01',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (4; −3; −2) và v = (−1; −4; −3) bằng:',N'14',N'−14',N'16',N'11',N'A',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'TOAN-LT01',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² + 8x + 15 = 0. Giá trị x1² + x2² bằng:',N'34',N'94',N'35',N'64',N'A',N'Toán',N'S = -8, P = 15; S² − 2P = 34.',N'TOAN-LT01',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = −2 và công sai d = 5. Số hạng u28 bằng:',N'133',N'138',N'139',N'128',N'A',N'Toán',N'u28 = u1 + 27d = 133.',N'TOAN-LT01',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 3 và công bội q = 2. Số hạng u4 bằng:',N'12',N'48',N'9',N'24',N'D',N'Toán',N'u4 = 3·2^3 = 24.',N'TOAN-LT01',N'TN',1,N''),
(N'Cho f(x) = 2x³ + 5x² − 2x. Giá trị f′(3) bằng:',N'84',N'86',N'82',N'52',N'C',N'Toán',N'f′(x) = 6x² + 10x − 2.',N'TOAN-LT01',N'TN',1,N''),
(N'Tích phân của hàm số y = 8x + 8 trên đoạn [0; 3] bằng:',N'68',N'60',N'96',N'32',N'B',N'Toán',N'Nguyên hàm 4x² + 8x, thay x = 3 được 60.',N'TOAN-LT01',N'TN',1,N''),
(N'Số cách chọn 2 bạn từ một nhóm 7 bạn là:',N'28',N'21',N'42',N'7',N'B',N'Toán',N'C(7, 2) = 21.',N'TOAN-LT01',N'TN',1,N''),
(N'Hộp có 4 bi đỏ và 5 bi xanh. Lấy ngẫu nhiên 2 bi. Xác suất lấy được 2 bi đỏ là:',N'5/18',N'16/81',N'1/6',N'4/9',N'C',N'Toán',N'C(4,2)/C(9,2) = 1/6.',N'TOAN-LT01',N'TN',1,N''),
(N'Nghiệm của phương trình 5^(x + 2) = 78125 là:',N'x = 9',N'x = 5',N'x = 7',N'x = 4',N'B',N'Toán',N'x + 2 = 7.',N'TOAN-LT01',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (−4; 2; −4) và v = (−2; −2; 0) bằng:',N'1',N'6',N'−4',N'4',N'D',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'TOAN-LT01',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² − 5x + 4 = 0. Giá trị x1² + x2² bằng:',N'33',N'17',N'25',N'18',N'B',N'Toán',N'S = 5, P = 4; S² − 2P = 17.',N'TOAN-LT01',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = 12 và công sai d = 7. Số hạng u24 bằng:',N'173',N'180',N'181',N'166',N'A',N'Toán',N'u24 = u1 + 23d = 173.',N'TOAN-LT01',N'TN',1,N'');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'TOAN-LT02')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'TOAN-LT02', N'Luyện tính toán Toán số 02', N'Toán', 30, N'20 câu trắc nghiệm tính toán, đáp án được tính bằng chương trình.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'TOAN-LT02')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Cấp số cộng (un) có u1 = 3 và công sai d = 7. Số hạng u8 bằng:',N'60',N'52',N'45',N'59',N'B',N'Toán',N'u8 = u1 + 7d = 52.',N'TOAN-LT02',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 5 và công bội q = 3. Số hạng u6 bằng:',N'3645',N'405',N'20',N'1215',N'D',N'Toán',N'u6 = 5·3^5 = 1215.',N'TOAN-LT02',N'TN',1,N''),
(N'Cho f(x) = 3x³ + 2x² − 5x. Giá trị f′(1) bằng:',N'4',N'18',N'8',N'13',N'C',N'Toán',N'f′(x) = 9x² + 4x − 5.',N'TOAN-LT02',N'TN',1,N''),
(N'Tích phân của hàm số y = 2x + 6 trên đoạn [0; 3] bằng:',N'27',N'12',N'36',N'33',N'A',N'Toán',N'Nguyên hàm 1x² + 6x, thay x = 3 được 27.',N'TOAN-LT02',N'TN',1,N''),
(N'Số cách chọn 2 bạn từ một nhóm 9 bạn là:',N'9',N'36',N'45',N'72',N'B',N'Toán',N'C(9, 2) = 36.',N'TOAN-LT02',N'TN',1,N''),
(N'Hộp có 6 bi đỏ và 3 bi xanh. Lấy ngẫu nhiên 2 bi. Xác suất lấy được 2 bi đỏ là:',N'5/12',N'4/9',N'1/12',N'2/3',N'A',N'Toán',N'C(6,2)/C(9,2) = 5/12.',N'TOAN-LT02',N'TN',1,N''),
(N'Nghiệm của phương trình log cơ số 3 của (x − 8) bằng 4 là:',N'x = 89',N'x = 20',N'x = 81',N'x = 73',N'A',N'Toán',N'x − 8 = 3^4 nên x = 89.',N'TOAN-LT02',N'TN',1,N''),
(N'Nghiệm của phương trình 3^(x + 3) = 6561 là:',N'x = 8',N'x = 4',N'x = 5',N'x = 11',N'C',N'Toán',N'x + 3 = 8.',N'TOAN-LT02',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (2; 1; −2) và v = (2; 2; −4) bằng:',N'11',N'14',N'16',N'−14',N'B',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'TOAN-LT02',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² + 2x − 24 = 0. Giá trị x1² + x2² bằng:',N'52',N'53',N'−44',N'4',N'A',N'Toán',N'S = -2, P = -24; S² − 2P = 52.',N'TOAN-LT02',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = −2 và công sai d = 3. Số hạng u25 bằng:',N'70',N'74',N'73',N'67',N'A',N'Toán',N'u25 = u1 + 24d = 70.',N'TOAN-LT02',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 1 và công bội q = 2. Số hạng u4 bằng:',N'4',N'7',N'8',N'16',N'C',N'Toán',N'u4 = 1·2^3 = 8.',N'TOAN-LT02',N'TN',1,N''),
(N'Cho f(x) = 1x³ + 2x² − 4x. Giá trị f′(2) bằng:',N'20',N'24',N'16',N'8',N'C',N'Toán',N'f′(x) = 3x² + 4x − 4.',N'TOAN-LT02',N'TN',1,N''),
(N'Tích phân của hàm số y = 2x + 5 trên đoạn [0; 4] bằng:',N'41',N'13',N'52',N'36',N'D',N'Toán',N'Nguyên hàm 1x² + 5x, thay x = 4 được 36.',N'TOAN-LT02',N'TN',1,N''),
(N'Số cách chọn 4 bạn từ một nhóm 8 bạn là:',N'56',N'70',N'126',N'1680',N'B',N'Toán',N'C(8, 4) = 70.',N'TOAN-LT02',N'TN',1,N''),
(N'Hộp có 3 bi đỏ và 6 bi xanh. Lấy ngẫu nhiên 2 bi. Xác suất lấy được 2 bi đỏ là:',N'5/12',N'1/9',N'1/12',N'1/3',N'C',N'Toán',N'C(3,2)/C(9,2) = 1/12.',N'TOAN-LT02',N'TN',1,N''),
(N'Nghiệm của phương trình log cơ số 5 của (x − 9) bằng 3 là:',N'x = 134',N'x = 24',N'x = 125',N'x = 116',N'A',N'Toán',N'x − 9 = 5^3 nên x = 134.',N'TOAN-LT02',N'TN',1,N''),
(N'Nghiệm của phương trình 5^(x + 2) = 625 là:',N'x = 2',N'x = 4',N'x = 1',N'x = 6',N'A',N'Toán',N'x + 2 = 4.',N'TOAN-LT02',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (−1; 3; −2) và v = (0; 3; 3) bằng:',N'0',N'3',N'−3',N'5',N'B',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'TOAN-LT02',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² + 3x − 18 = 0. Giá trị x1² + x2² bằng:',N'9',N'−27',N'46',N'45',N'D',N'Toán',N'S = -3, P = -18; S² − 2P = 45.',N'TOAN-LT02',N'TN',1,N'');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'TOAN-LT03')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'TOAN-LT03', N'Luyện tính toán Toán số 03', N'Toán', 30, N'20 câu trắc nghiệm tính toán, đáp án được tính bằng chương trình.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'TOAN-LT03')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Cấp số cộng (un) có u1 = −2 và công sai d = 2. Số hạng u14 bằng:',N'22',N'24',N'26',N'27',N'B',N'Toán',N'u14 = u1 + 13d = 24.',N'TOAN-LT03',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 5 và công bội q = 3. Số hạng u5 bằng:',N'135',N'1215',N'405',N'17',N'C',N'Toán',N'u5 = 5·3^4 = 405.',N'TOAN-LT03',N'TN',1,N''),
(N'Cho f(x) = 4x³ + 4x² − 2x. Giá trị f′(3) bằng:',N'132',N'134',N'106',N'130',N'D',N'Toán',N'f′(x) = 12x² + 8x − 2.',N'TOAN-LT03',N'TN',1,N''),
(N'Tích phân của hàm số y = 8x + 6 trên đoạn [0; 5] bằng:',N'46',N'130',N'136',N'230',N'B',N'Toán',N'Nguyên hàm 4x² + 6x, thay x = 5 được 130.',N'TOAN-LT03',N'TN',1,N''),
(N'Số cách chọn 3 bạn từ một nhóm 8 bạn là:',N'336',N'28',N'56',N'84',N'C',N'Toán',N'C(8, 3) = 56.',N'TOAN-LT03',N'TN',1,N''),
(N'Nghiệm của phương trình log cơ số 5 của (x − 6) bằng 4 là:',N'x = 26',N'x = 625',N'x = 631',N'x = 619',N'C',N'Toán',N'x − 6 = 5^4 nên x = 631.',N'TOAN-LT03',N'TN',1,N''),
(N'Nghiệm của phương trình 3^(x + 3) = 243 là:',N'x = 2',N'x = 5',N'x = 1',N'x = 8',N'A',N'Toán',N'x + 3 = 5.',N'TOAN-LT03',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (3; 3; 1) và v = (−1; 3; −1) bằng:',N'−5',N'5',N'2',N'7',N'B',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'TOAN-LT03',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² − 5x − 6 = 0. Giá trị x1² + x2² bằng:',N'25',N'13',N'37',N'38',N'C',N'Toán',N'S = 5, P = -6; S² − 2P = 37.',N'TOAN-LT03',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = 3 và công sai d = 5. Số hạng u24 bằng:',N'124',N'118',N'113',N'123',N'B',N'Toán',N'u24 = u1 + 23d = 118.',N'TOAN-LT03',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 2 và công bội q = 3. Số hạng u6 bằng:',N'1458',N'162',N'486',N'17',N'C',N'Toán',N'u6 = 2·3^5 = 486.',N'TOAN-LT03',N'TN',1,N''),
(N'Cho f(x) = 3x³ + 2x² − 4x. Giá trị f′(1) bằng:',N'5',N'17',N'9',N'13',N'C',N'Toán',N'f′(x) = 9x² + 4x − 4.',N'TOAN-LT03',N'TN',1,N''),
(N'Tích phân của hàm số y = 8x + 3 trên đoạn [0; 4] bằng:',N'140',N'79',N'35',N'76',N'D',N'Toán',N'Nguyên hàm 4x² + 3x, thay x = 4 được 76.',N'TOAN-LT03',N'TN',1,N''),
(N'Số cách chọn 2 bạn từ một nhóm 6 bạn là:',N'21',N'30',N'6',N'15',N'D',N'Toán',N'C(6, 2) = 15.',N'TOAN-LT03',N'TN',1,N''),
(N'Hộp có 5 bi đỏ và 6 bi xanh. Lấy ngẫu nhiên 2 bi. Xác suất lấy được 2 bi đỏ là:',N'2/11',N'3/11',N'25/121',N'5/11',N'A',N'Toán',N'C(5,2)/C(11,2) = 2/11.',N'TOAN-LT03',N'TN',1,N''),
(N'Nghiệm của phương trình log cơ số 5 của (x − 2) bằng 2 là:',N'x = 25',N'x = 23',N'x = 27',N'x = 12',N'C',N'Toán',N'x − 2 = 5^2 nên x = 27.',N'TOAN-LT03',N'TN',1,N''),
(N'Nghiệm của phương trình 2^(x + 3) = 256 là:',N'x = 8',N'x = 4',N'x = 11',N'x = 5',N'D',N'Toán',N'x + 3 = 8.',N'TOAN-LT03',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (−1; −1; 3) và v = (−1; 4; −1) bằng:',N'−9',N'−4',N'6',N'−6',N'D',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'TOAN-LT03',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² − 3x + 2 = 0. Giá trị x1² + x2² bằng:',N'9',N'6',N'5',N'13',N'C',N'Toán',N'S = 3, P = 2; S² − 2P = 5.',N'TOAN-LT03',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = 9 và công sai d = 3. Số hạng u16 bằng:',N'51',N'54',N'58',N'57',N'B',N'Toán',N'u16 = u1 + 15d = 54.',N'TOAN-LT03',N'TN',1,N'');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'TOAN-LT04')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'TOAN-LT04', N'Luyện tính toán Toán số 04', N'Toán', 30, N'20 câu trắc nghiệm tính toán, đáp án được tính bằng chương trình.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'TOAN-LT04')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Cấp số cộng (un) có u1 = 12 và công sai d = 5. Số hạng u29 bằng:',N'152',N'147',N'158',N'157',N'A',N'Toán',N'u29 = u1 + 28d = 152.',N'TOAN-LT04',N'TN',1,N''),
(N'Cho f(x) = 2x³ + 4x² − 5x. Giá trị f′(2) bằng:',N'40',N'45',N'19',N'35',N'D',N'Toán',N'f′(x) = 6x² + 8x − 5.',N'TOAN-LT04',N'TN',1,N''),
(N'Tích phân của hàm số y = 2x + 1 trên đoạn [0; 5] bằng:',N'55',N'30',N'11',N'31',N'B',N'Toán',N'Nguyên hàm 1x² + 1x, thay x = 5 được 30.',N'TOAN-LT04',N'TN',1,N''),
(N'Số cách chọn 4 bạn từ một nhóm 6 bạn là:',N'360',N'15',N'20',N'35',N'B',N'Toán',N'C(6, 4) = 15.',N'TOAN-LT04',N'TN',1,N''),
(N'Hộp có 6 bi đỏ và 6 bi xanh. Lấy ngẫu nhiên 2 bi. Xác suất lấy được 2 bi đỏ là:',N'5/22',N'1/4',N'17/22',N'1/2',N'A',N'Toán',N'C(6,2)/C(12,2) = 5/22.',N'TOAN-LT04',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (2; 1; −3) và v = (−2; −4; −4) bằng:',N'−4',N'6',N'4',N'1',N'C',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'TOAN-LT04',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = 9 và công sai d = 5. Số hạng u27 bằng:',N'145',N'139',N'144',N'134',N'B',N'Toán',N'u27 = u1 + 26d = 139.',N'TOAN-LT04',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 1 và công bội q = 3. Số hạng u7 bằng:',N'2187',N'19',N'729',N'243',N'C',N'Toán',N'u7 = 1·3^6 = 729.',N'TOAN-LT04',N'TN',1,N''),
(N'Cho f(x) = 1x³ + 5x² − 9x. Giá trị f′(1) bằng:',N'13',N'4',N'−6',N'22',N'B',N'Toán',N'f′(x) = 3x² + 10x − 9.',N'TOAN-LT04',N'TN',1,N''),
(N'Hộp có 5 bi đỏ và 4 bi xanh. Lấy ngẫu nhiên 2 bi. Xác suất lấy được 2 bi đỏ là:',N'25/81',N'1/6',N'5/18',N'5/9',N'C',N'Toán',N'C(5,2)/C(9,2) = 5/18.',N'TOAN-LT04',N'TN',1,N''),
(N'Nghiệm của phương trình log cơ số 5 của (x − 7) bằng 4 là:',N'x = 625',N'x = 632',N'x = 27',N'x = 618',N'B',N'Toán',N'x − 7 = 5^4 nên x = 632.',N'TOAN-LT04',N'TN',1,N''),
(N'Nghiệm của phương trình 5^(x + 1) = 15625 là:',N'x = 5',N'x = 6',N'x = 4',N'x = 7',N'A',N'Toán',N'x + 1 = 6.',N'TOAN-LT04',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (4; 2; −2) và v = (−1; −2; 4) bằng:',N'16',N'−16',N'−19',N'−14',N'B',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'TOAN-LT04',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² + 5x + 4 = 0. Giá trị x1² + x2² bằng:',N'17',N'33',N'18',N'25',N'A',N'Toán',N'S = -5, P = 4; S² − 2P = 17.',N'TOAN-LT04',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = 9 và công sai d = 3. Số hạng u14 bằng:',N'52',N'48',N'51',N'45',N'B',N'Toán',N'u14 = u1 + 13d = 48.',N'TOAN-LT04',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 2 và công bội q = 3. Số hạng u4 bằng:',N'18',N'54',N'162',N'11',N'B',N'Toán',N'u4 = 2·3^3 = 54.',N'TOAN-LT04',N'TN',1,N''),
(N'Cho f(x) = 3x³ + 2x² − 1x. Giá trị f′(2) bằng:',N'45',N'43',N'44',N'35',N'B',N'Toán',N'f′(x) = 9x² + 4x − 1.',N'TOAN-LT04',N'TN',1,N''),
(N'Tích phân của hàm số y = 4x + 7 trên đoạn [0; 3] bằng:',N'39',N'57',N'46',N'19',N'A',N'Toán',N'Nguyên hàm 2x² + 7x, thay x = 3 được 39.',N'TOAN-LT04',N'TN',1,N''),
(N'Số cách chọn 4 bạn từ một nhóm 9 bạn là:',N'210',N'126',N'3024',N'84',N'B',N'Toán',N'C(9, 4) = 126.',N'TOAN-LT04',N'TN',1,N''),
(N'Hộp có 4 bi đỏ và 6 bi xanh. Lấy ngẫu nhiên 2 bi. Xác suất lấy được 2 bi đỏ là:',N'2/5',N'4/25',N'1/3',N'2/15',N'D',N'Toán',N'C(4,2)/C(10,2) = 2/15.',N'TOAN-LT04',N'TN',1,N'');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'TOAN-LT05')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'TOAN-LT05', N'Luyện tính toán Toán số 05', N'Toán', 30, N'20 câu trắc nghiệm tính toán, đáp án được tính bằng chương trình.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'TOAN-LT05')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Cấp số cộng (un) có u1 = −3 và công sai d = 5. Số hạng u25 bằng:',N'122',N'112',N'123',N'117',N'D',N'Toán',N'u25 = u1 + 24d = 117.',N'TOAN-LT05',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 2 và công bội q = 2. Số hạng u4 bằng:',N'18',N'8',N'32',N'16',N'D',N'Toán',N'u4 = 2·2^3 = 16.',N'TOAN-LT05',N'TN',1,N''),
(N'Cho f(x) = 3x³ + 4x² − 6x. Giá trị f′(3) bằng:',N'111',N'105',N'75',N'99',N'D',N'Toán',N'f′(x) = 9x² + 8x − 6.',N'TOAN-LT05',N'TN',1,N''),
(N'Tích phân của hàm số y = 6x + 1 trên đoạn [0; 2] bằng:',N'15',N'26',N'14',N'13',N'C',N'Toán',N'Nguyên hàm 3x² + 1x, thay x = 2 được 14.',N'TOAN-LT05',N'TN',1,N''),
(N'Hộp có 4 bi đỏ và 3 bi xanh. Lấy ngẫu nhiên 2 bi. Xác suất lấy được 2 bi đỏ là:',N'4/7',N'2/7',N'16/49',N'1/7',N'B',N'Toán',N'C(4,2)/C(7,2) = 2/7.',N'TOAN-LT05',N'TN',1,N''),
(N'Nghiệm của phương trình log cơ số 5 của (x − 9) bằng 4 là:',N'x = 634',N'x = 625',N'x = 29',N'x = 616',N'A',N'Toán',N'x − 9 = 5^4 nên x = 634.',N'TOAN-LT05',N'TN',1,N''),
(N'Nghiệm của phương trình 2^(x + 2) = 64 là:',N'x = 4',N'x = 3',N'x = 6',N'x = 8',N'A',N'Toán',N'x + 2 = 6.',N'TOAN-LT05',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (0; −3; −2) và v = (−4; 2; −3) bằng:',N'0',N'5',N'2',N'−3',N'A',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'TOAN-LT05',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² − 9x + 18 = 0. Giá trị x1² + x2² bằng:',N'117',N'46',N'45',N'81',N'C',N'Toán',N'S = 9, P = 18; S² − 2P = 45.',N'TOAN-LT05',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = 9 và công sai d = 7. Số hạng u10 bằng:',N'72',N'80',N'79',N'65',N'A',N'Toán',N'u10 = u1 + 9d = 72.',N'TOAN-LT05',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 4 và công bội q = 2. Số hạng u4 bằng:',N'16',N'64',N'10',N'32',N'D',N'Toán',N'u4 = 4·2^3 = 32.',N'TOAN-LT05',N'TN',1,N''),
(N'Cho f(x) = 3x³ + 6x² − 1x. Giá trị f′(3) bằng:',N'118',N'80',N'117',N'116',N'D',N'Toán',N'f′(x) = 9x² + 12x − 1.',N'TOAN-LT05',N'TN',1,N''),
(N'Tích phân của hàm số y = 6x + 2 trên đoạn [0; 5] bằng:',N'160',N'87',N'85',N'32',N'C',N'Toán',N'Nguyên hàm 3x² + 2x, thay x = 5 được 85.',N'TOAN-LT05',N'TN',1,N''),
(N'Số cách chọn 4 bạn từ một nhóm 11 bạn là:',N'7920',N'495',N'330',N'165',N'C',N'Toán',N'C(11, 4) = 330.',N'TOAN-LT05',N'TN',1,N''),
(N'Hộp có 3 bi đỏ và 4 bi xanh. Lấy ngẫu nhiên 2 bi. Xác suất lấy được 2 bi đỏ là:',N'1/7',N'2/7',N'3/7',N'9/49',N'A',N'Toán',N'C(3,2)/C(7,2) = 1/7.',N'TOAN-LT05',N'TN',1,N''),
(N'Nghiệm của phương trình log cơ số 5 của (x − 2) bằng 4 là:',N'x = 627',N'x = 625',N'x = 22',N'x = 623',N'A',N'Toán',N'x − 2 = 5^4 nên x = 627.',N'TOAN-LT05',N'TN',1,N''),
(N'Nghiệm của phương trình 3^(x + 1) = 729 là:',N'x = 7',N'x = 4',N'x = 6',N'x = 5',N'D',N'Toán',N'x + 1 = 6.',N'TOAN-LT05',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (−4; 4; 3) và v = (−2; −1; 4) bằng:',N'−16',N'18',N'16',N'13',N'C',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'TOAN-LT05',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² − 11x + 30 = 0. Giá trị x1² + x2² bằng:',N'121',N'181',N'61',N'62',N'C',N'Toán',N'S = 11, P = 30; S² − 2P = 61.',N'TOAN-LT05',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = −5 và công sai d = 7. Số hạng u21 bằng:',N'128',N'135',N'143',N'142',N'B',N'Toán',N'u21 = u1 + 20d = 135.',N'TOAN-LT05',N'TN',1,N'');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'TOAN-LT06')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'TOAN-LT06', N'Luyện tính toán Toán số 06', N'Toán', 30, N'20 câu trắc nghiệm tính toán, đáp án được tính bằng chương trình.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'TOAN-LT06')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Cấp số cộng (un) có u1 = −1 và công sai d = 2. Số hạng u22 bằng:',N'43',N'41',N'39',N'44',N'B',N'Toán',N'u22 = u1 + 21d = 41.',N'TOAN-LT06',N'TN',1,N''),
(N'Cho f(x) = 4x³ + 2x² − 3x. Giá trị f′(1) bằng:',N'16',N'13',N'19',N'9',N'B',N'Toán',N'f′(x) = 12x² + 4x − 3.',N'TOAN-LT06',N'TN',1,N''),
(N'Tích phân của hàm số y = 2x + 5 trên đoạn [0; 2] bằng:',N'14',N'9',N'19',N'18',N'A',N'Toán',N'Nguyên hàm 1x² + 5x, thay x = 2 được 14.',N'TOAN-LT06',N'TN',1,N''),
(N'Số cách chọn 3 bạn từ một nhóm 9 bạn là:',N'504',N'84',N'120',N'36',N'B',N'Toán',N'C(9, 3) = 84.',N'TOAN-LT06',N'TN',1,N''),
(N'Hộp có 3 bi đỏ và 5 bi xanh. Lấy ngẫu nhiên 2 bi. Xác suất lấy được 2 bi đỏ là:',N'3/28',N'9/64',N'5/14',N'3/8',N'A',N'Toán',N'C(3,2)/C(8,2) = 3/28.',N'TOAN-LT06',N'TN',1,N''),
(N'Nghiệm của phương trình 2^(x + 2) = 32 là:',N'x = 2',N'x = 7',N'x = 5',N'x = 3',N'D',N'Toán',N'x + 2 = 5.',N'TOAN-LT06',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (0; 2; −4) và v = (−3; 3; −1) bằng:',N'7',N'10',N'12',N'−10',N'B',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'TOAN-LT06',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² + 4x + 3 = 0. Giá trị x1² + x2² bằng:',N'22',N'10',N'11',N'16',N'B',N'Toán',N'S = -4, P = 3; S² − 2P = 10.',N'TOAN-LT06',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = 6 và công sai d = 3. Số hạng u29 bằng:',N'90',N'87',N'93',N'94',N'A',N'Toán',N'u29 = u1 + 28d = 90.',N'TOAN-LT06',N'TN',1,N''),
(N'Cho f(x) = 3x³ + 4x² − 3x. Giá trị f′(1) bằng:',N'14',N'17',N'6',N'20',N'A',N'Toán',N'f′(x) = 9x² + 8x − 3.',N'TOAN-LT06',N'TN',1,N''),
(N'Tích phân của hàm số y = 8x + 5 trên đoạn [0; 5] bằng:',N'225',N'130',N'45',N'125',N'D',N'Toán',N'Nguyên hàm 4x² + 5x, thay x = 5 được 125.',N'TOAN-LT06',N'TN',1,N''),
(N'Nghiệm của phương trình log cơ số 2 của (x − 3) bằng 3 là:',N'x = 9',N'x = 5',N'x = 8',N'x = 11',N'D',N'Toán',N'x − 3 = 2^3 nên x = 11.',N'TOAN-LT06',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (4; −3; 2) và v = (0; 1; −1) bằng:',N'−5',N'−8',N'−3',N'5',N'A',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'TOAN-LT06',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² − 3x − 10 = 0. Giá trị x1² + x2² bằng:',N'−11',N'9',N'30',N'29',N'D',N'Toán',N'S = 3, P = -10; S² − 2P = 29.',N'TOAN-LT06',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = 9 và công sai d = 2. Số hạng u21 bằng:',N'52',N'51',N'49',N'47',N'C',N'Toán',N'u21 = u1 + 20d = 49.',N'TOAN-LT06',N'TN',1,N''),
(N'Cho f(x) = 2x³ + 5x² − 7x. Giá trị f′(3) bằng:',N'47',N'84',N'91',N'77',N'D',N'Toán',N'f′(x) = 6x² + 10x − 7.',N'TOAN-LT06',N'TN',1,N''),
(N'Số cách chọn 3 bạn từ một nhóm 6 bạn là:',N'120',N'35',N'20',N'15',N'C',N'Toán',N'C(6, 3) = 20.',N'TOAN-LT06',N'TN',1,N''),
(N'Hộp có 5 bi đỏ và 3 bi xanh. Lấy ngẫu nhiên 2 bi. Xác suất lấy được 2 bi đỏ là:',N'25/64',N'3/28',N'5/8',N'5/14',N'D',N'Toán',N'C(5,2)/C(8,2) = 5/14.',N'TOAN-LT06',N'TN',1,N''),
(N'Nghiệm của phương trình log cơ số 3 của (x − 6) bằng 4 là:',N'x = 87',N'x = 81',N'x = 18',N'x = 75',N'A',N'Toán',N'x − 6 = 3^4 nên x = 87.',N'TOAN-LT06',N'TN',1,N''),
(N'Nghiệm của phương trình 3^(x + 1) = 243 là:',N'x = 5',N'x = 3',N'x = 4',N'x = 6',N'C',N'Toán',N'x + 1 = 5.',N'TOAN-LT06',N'TN',1,N'');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'VATLY-LT01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'VATLY-LT01', N'Luyện tính toán Vật lý số 01', N'Vật lý', 30, N'20 câu trắc nghiệm tính toán, đáp án được tính bằng chương trình.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'VATLY-LT01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Một xe chuyển động thẳng đều với tốc độ 8 km/h trong 6 giờ. Quãng đường đi được là:',N'24 km',N'48 km',N'56 km',N'14 km',N'B',N'Vật lý',N's = v·t.',N'VATLY-LT01',N'TN',1,N''),
(N'Vật rơi tự do (g = 10 m/s²) trong 5 s. Quãng đường rơi được là:',N'250 m',N'125 m',N'50 m',N'25 m',N'B',N'Vật lý',N's = gt²/2.',N'VATLY-LT01',N'TN',1,N''),
(N'Lực 42 N tác dụng lên vật khối lượng 14 kg đứng yên trên mặt phẳng nhẵn. Gia tốc của vật là:',N'6 m/s²',N'4 m/s²',N'14 m/s²',N'3 m/s²',N'D',N'Vật lý',N'a = F/m.',N'VATLY-LT01',N'TN',1,N''),
(N'Vật khối lượng 4 kg chuyển động với tốc độ 5 m/s có động năng:',N'20 J',N'100 J',N'25 J',N'50 J',N'D',N'Vật lý',N'Wđ = mv²/2.',N'VATLY-LT01',N'TN',1,N''),
(N'Đặt hiệu điện thế 15 V vào hai đầu điện trở 3 Ω. Cường độ dòng điện là:',N'10 A',N'3 A',N'5 A',N'8 A',N'C',N'Vật lý',N'I = U/R.',N'VATLY-LT01',N'TN',1,N''),
(N'Hai điện trở 8 Ω và 5 Ω mắc nối tiếp. Điện trở tương đương là:',N'13 Ω',N'40/13 Ω',N'3 Ω',N'40 Ω',N'A',N'Vật lý',N'R = R1 + R2.',N'VATLY-LT01',N'TN',1,N''),
(N'Một thiết bị hoạt động ở 24 V với dòng điện 4 A. Công suất tiêu thụ là:',N'384 W',N'28 W',N'6 W',N'96 W',N'D',N'Vật lý',N'P = UI.',N'VATLY-LT01',N'TN',1,N''),
(N'Sóng có tần số 200 Hz, bước sóng 3 m truyền với tốc độ:',N'1200 m/s',N'66,667 m/s',N'600 m/s',N'203 m/s',N'C',N'Vật lý',N'v = λf.',N'VATLY-LT01',N'TN',1,N''),
(N'Động lượng của vật 8 kg đang chuyển động 12 m/s có độ lớn:',N'1152 kg·m/s',N'192 kg·m/s',N'20 kg·m/s',N'96 kg·m/s',N'D',N'Vật lý',N'p = mv.',N'VATLY-LT01',N'TN',1,N''),
(N'Lực 72 N cùng hướng chuyển động làm vật đi được 2 m. Công của lực là:',N'36 J',N'72 J',N'144 J',N'74 J',N'C',N'Vật lý',N'A = F·s.',N'VATLY-LT01',N'TN',1,N''),
(N'Một xe chuyển động thẳng đều với tốc độ 16 km/h trong 2 giờ. Quãng đường đi được là:',N'16 km',N'18 km',N'48 km',N'32 km',N'D',N'Vật lý',N's = v·t.',N'VATLY-LT01',N'TN',1,N''),
(N'Vật rơi tự do (g = 10 m/s²) trong 3 s. Quãng đường rơi được là:',N'90 m',N'45 m',N'30 m',N'15 m',N'B',N'Vật lý',N's = gt²/2.',N'VATLY-LT01',N'TN',1,N''),
(N'Lực 72 N tác dụng lên vật khối lượng 12 kg đứng yên trên mặt phẳng nhẵn. Gia tốc của vật là:',N'12 m/s²',N'864 m/s²',N'6 m/s²',N'7 m/s²',N'C',N'Vật lý',N'a = F/m.',N'VATLY-LT01',N'TN',1,N''),
(N'Vật khối lượng 16 kg chuyển động với tốc độ 7 m/s có động năng:',N'196 J',N'784 J',N'112 J',N'392 J',N'D',N'Vật lý',N'Wđ = mv²/2.',N'VATLY-LT01',N'TN',1,N''),
(N'Đặt hiệu điện thế 20 V vào hai đầu điện trở 10 Ω. Cường độ dòng điện là:',N'5 A',N'10 A',N'2 A',N'4 A',N'C',N'Vật lý',N'I = U/R.',N'VATLY-LT01',N'TN',1,N''),
(N'Hai điện trở 20 Ω và 14 Ω mắc nối tiếp. Điện trở tương đương là:',N'6 Ω',N'34 Ω',N'280 Ω',N'140/17 Ω',N'B',N'Vật lý',N'R = R1 + R2.',N'VATLY-LT01',N'TN',1,N''),
(N'Một thiết bị hoạt động ở 24 V với dòng điện 5 A. Công suất tiêu thụ là:',N'120 W',N'29 W',N'600 W',N'4 W',N'A',N'Vật lý',N'P = UI.',N'VATLY-LT01',N'TN',1,N''),
(N'Sóng có tần số 20 Hz, bước sóng 1,5 m truyền với tốc độ:',N'30 m/s',N'13,333 m/s',N'60 m/s',N'21,5 m/s',N'A',N'Vật lý',N'v = λf.',N'VATLY-LT01',N'TN',1,N''),
(N'Động lượng của vật 5 kg đang chuyển động 3 m/s có độ lớn:',N'15 kg·m/s',N'45 kg·m/s',N'8 kg·m/s',N'30 kg·m/s',N'A',N'Vật lý',N'p = mv.',N'VATLY-LT01',N'TN',1,N''),
(N'Lực 70 N cùng hướng chuyển động làm vật đi được 9 m. Công của lực là:',N'79 J',N'35 J',N'630 J',N'315 J',N'C',N'Vật lý',N'A = F·s.',N'VATLY-LT01',N'TN',1,N'');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'VATLY-LT02')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'VATLY-LT02', N'Luyện tính toán Vật lý số 02', N'Vật lý', 30, N'20 câu trắc nghiệm tính toán, đáp án được tính bằng chương trình.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'VATLY-LT02')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Một xe chuyển động thẳng đều với tốc độ 10 km/h trong 8 giờ. Quãng đường đi được là:',N'90 km',N'40 km',N'80 km',N'18 km',N'C',N'Vật lý',N's = v·t.',N'VATLY-LT02',N'TN',1,N''),
(N'Vật rơi tự do (g = 10 m/s²) trong 4 s. Quãng đường rơi được là:',N'80 m',N'40 m',N'20 m',N'160 m',N'A',N'Vật lý',N's = gt²/2.',N'VATLY-LT02',N'TN',1,N''),
(N'Lực 30 N tác dụng lên vật khối lượng 10 kg đứng yên trên mặt phẳng nhẵn. Gia tốc của vật là:',N'6 m/s²',N'3 m/s²',N'10 m/s²',N'4 m/s²',N'B',N'Vật lý',N'a = F/m.',N'VATLY-LT02',N'TN',1,N''),
(N'Vật khối lượng 16 kg chuyển động với tốc độ 8 m/s có động năng:',N'256 J',N'128 J',N'512 J',N'1024 J',N'C',N'Vật lý',N'Wđ = mv²/2.',N'VATLY-LT02',N'TN',1,N''),
(N'Đặt hiệu điện thế 16 V vào hai đầu điện trở 8 Ω. Cường độ dòng điện là:',N'5 A',N'2 A',N'8 A',N'4 A',N'B',N'Vật lý',N'I = U/R.',N'VATLY-LT02',N'TN',1,N''),
(N'Hai điện trở 18 Ω và 8 Ω mắc nối tiếp. Điện trở tương đương là:',N'144 Ω',N'26 Ω',N'10 Ω',N'72/13 Ω',N'B',N'Vật lý',N'R = R1 + R2.',N'VATLY-LT02',N'TN',1,N''),
(N'Một thiết bị hoạt động ở 110 V với dòng điện 4 A. Công suất tiêu thụ là:',N'114 W',N'27 W',N'1760 W',N'440 W',N'D',N'Vật lý',N'P = UI.',N'VATLY-LT02',N'TN',1,N''),
(N'Sóng có tần số 200 Hz, bước sóng 1,5 m truyền với tốc độ:',N'600 m/s',N'201,5 m/s',N'133,333 m/s',N'300 m/s',N'D',N'Vật lý',N'v = λf.',N'VATLY-LT02',N'TN',1,N''),
(N'Động lượng của vật 4 kg đang chuyển động 8 m/s có độ lớn:',N'64 kg·m/s',N'32 kg·m/s',N'12 kg·m/s',N'256 kg·m/s',N'B',N'Vật lý',N'p = mv.',N'VATLY-LT02',N'TN',1,N''),
(N'Lực 30 N cùng hướng chuyển động làm vật đi được 6 m. Công của lực là:',N'90 J',N'36 J',N'15 J',N'180 J',N'D',N'Vật lý',N'A = F·s.',N'VATLY-LT02',N'TN',1,N''),
(N'Một xe chuyển động thẳng đều với tốc độ 40 km/h trong 2 giờ. Quãng đường đi được là:',N'120 km',N'40 km',N'42 km',N'80 km',N'D',N'Vật lý',N's = v·t.',N'VATLY-LT02',N'TN',1,N''),
(N'Vật rơi tự do (g = 10 m/s²) trong 2 s. Quãng đường rơi được là:',N'10 m',N'40 m',N'20 m',N'30 m',N'C',N'Vật lý',N's = gt²/2.',N'VATLY-LT02',N'TN',1,N''),
(N'Lực 72 N tác dụng lên vật khối lượng 18 kg đứng yên trên mặt phẳng nhẵn. Gia tốc của vật là:',N'18 m/s²',N'8 m/s²',N'4 m/s²',N'5 m/s²',N'C',N'Vật lý',N'a = F/m.',N'VATLY-LT02',N'TN',1,N''),
(N'Vật khối lượng 14 kg chuyển động với tốc độ 10 m/s có động năng:',N'140 J',N'1400 J',N'350 J',N'700 J',N'D',N'Vật lý',N'Wđ = mv²/2.',N'VATLY-LT02',N'TN',1,N''),
(N'Đặt hiệu điện thế 90 V vào hai đầu điện trở 18 Ω. Cường độ dòng điện là:',N'8 A',N'18 A',N'5 A',N'10 A',N'C',N'Vật lý',N'I = U/R.',N'VATLY-LT02',N'TN',1,N''),
(N'Hai điện trở 14 Ω và 4 Ω mắc nối tiếp. Điện trở tương đương là:',N'18 Ω',N'56 Ω',N'28/9 Ω',N'10 Ω',N'A',N'Vật lý',N'R = R1 + R2.',N'VATLY-LT02',N'TN',1,N''),
(N'Một thiết bị hoạt động ở 220 V với dòng điện 5 A. Công suất tiêu thụ là:',N'225 W',N'5500 W',N'44 W',N'1100 W',N'D',N'Vật lý',N'P = UI.',N'VATLY-LT02',N'TN',1,N''),
(N'Sóng có tần số 20 Hz, bước sóng 2 m truyền với tốc độ:',N'22 m/s',N'10 m/s',N'40 m/s',N'80 m/s',N'C',N'Vật lý',N'v = λf.',N'VATLY-LT02',N'TN',1,N''),
(N'Động lượng của vật 13 kg đang chuyển động 6 m/s có độ lớn:',N'19 kg·m/s',N'78 kg·m/s',N'156 kg·m/s',N'468 kg·m/s',N'B',N'Vật lý',N'p = mv.',N'VATLY-LT02',N'TN',1,N''),
(N'Lực 20 N cùng hướng chuyển động làm vật đi được 12 m. Công của lực là:',N'240 J',N'10 J',N'32 J',N'120 J',N'A',N'Vật lý',N'A = F·s.',N'VATLY-LT02',N'TN',1,N'');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'VATLY-LT03')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'VATLY-LT03', N'Luyện tính toán Vật lý số 03', N'Vật lý', 30, N'20 câu trắc nghiệm tính toán, đáp án được tính bằng chương trình.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'VATLY-LT03')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Một xe chuyển động thẳng đều với tốc độ 38 km/h trong 6 giờ. Quãng đường đi được là:',N'228 km',N'44 km',N'114 km',N'266 km',N'A',N'Vật lý',N's = v·t.',N'VATLY-LT03',N'TN',1,N''),
(N'Vật rơi tự do (g = 10 m/s²) trong 7 s. Quãng đường rơi được là:',N'70 m',N'35 m',N'245 m',N'490 m',N'C',N'Vật lý',N's = gt²/2.',N'VATLY-LT03',N'TN',1,N''),
(N'Lực 24 N tác dụng lên vật khối lượng 4 kg đứng yên trên mặt phẳng nhẵn. Gia tốc của vật là:',N'7 m/s²',N'12 m/s²',N'6 m/s²',N'4 m/s²',N'C',N'Vật lý',N'a = F/m.',N'VATLY-LT03',N'TN',1,N''),
(N'Vật khối lượng 8 kg chuyển động với tốc độ 8 m/s có động năng:',N'128 J',N'256 J',N'512 J',N'64 J',N'B',N'Vật lý',N'Wđ = mv²/2.',N'VATLY-LT03',N'TN',1,N''),
(N'Đặt hiệu điện thế 150 V vào hai đầu điện trở 25 Ω. Cường độ dòng điện là:',N'6 A',N'9 A',N'12 A',N'25 A',N'A',N'Vật lý',N'I = U/R.',N'VATLY-LT03',N'TN',1,N''),
(N'Hai điện trở 14 Ω và 15 Ω mắc nối tiếp. Điện trở tương đương là:',N'210 Ω',N'1 Ω',N'210/29 Ω',N'29 Ω',N'D',N'Vật lý',N'R = R1 + R2.',N'VATLY-LT03',N'TN',1,N''),
(N'Một thiết bị hoạt động ở 24 V với dòng điện 3 A. Công suất tiêu thụ là:',N'8 W',N'72 W',N'27 W',N'216 W',N'B',N'Vật lý',N'P = UI.',N'VATLY-LT03',N'TN',1,N''),
(N'Sóng có tần số 50 Hz, bước sóng 0,5 m truyền với tốc độ:',N'25 m/s',N'100 m/s',N'50 m/s',N'50,5 m/s',N'A',N'Vật lý',N'v = λf.',N'VATLY-LT03',N'TN',1,N''),
(N'Lực 16 N cùng hướng chuyển động làm vật đi được 11 m. Công của lực là:',N'176 J',N'88 J',N'8 J',N'27 J',N'A',N'Vật lý',N'A = F·s.',N'VATLY-LT03',N'TN',1,N''),
(N'Một xe chuyển động thẳng đều với tốc độ 50 km/h trong 3 giờ. Quãng đường đi được là:',N'75 km',N'150 km',N'200 km',N'53 km',N'B',N'Vật lý',N's = v·t.',N'VATLY-LT03',N'TN',1,N''),
(N'Lực 28 N tác dụng lên vật khối lượng 7 kg đứng yên trên mặt phẳng nhẵn. Gia tốc của vật là:',N'4 m/s²',N'7 m/s²',N'5 m/s²',N'8 m/s²',N'A',N'Vật lý',N'a = F/m.',N'VATLY-LT03',N'TN',1,N''),
(N'Vật khối lượng 6 kg chuyển động với tốc độ 3 m/s có động năng:',N'13 J',N'54 J',N'18 J',N'27 J',N'D',N'Vật lý',N'Wđ = mv²/2.',N'VATLY-LT03',N'TN',1,N''),
(N'Đặt hiệu điện thế 57 V vào hai đầu điện trở 19 Ω. Cường độ dòng điện là:',N'19 A',N'57 A',N'3 A',N'6 A',N'C',N'Vật lý',N'I = U/R.',N'VATLY-LT03',N'TN',1,N''),
(N'Hai điện trở 6 Ω và 12 Ω mắc nối tiếp. Điện trở tương đương là:',N'72 Ω',N'6 Ω',N'4 Ω',N'18 Ω',N'D',N'Vật lý',N'R = R1 + R2.',N'VATLY-LT03',N'TN',1,N''),
(N'Sóng có tần số 100 Hz, bước sóng 0,2 m truyền với tốc độ:',N'100,2 m/s',N'20 m/s',N'500 m/s',N'40 m/s',N'B',N'Vật lý',N'v = λf.',N'VATLY-LT03',N'TN',1,N''),
(N'Động lượng của vật 9 kg đang chuyển động 7 m/s có độ lớn:',N'16 kg·m/s',N'441 kg·m/s',N'63 kg·m/s',N'126 kg·m/s',N'C',N'Vật lý',N'p = mv.',N'VATLY-LT03',N'TN',1,N''),
(N'Lực 76 N cùng hướng chuyển động làm vật đi được 5 m. Công của lực là:',N'81 J',N'190 J',N'380 J',N'38 J',N'C',N'Vật lý',N'A = F·s.',N'VATLY-LT03',N'TN',1,N''),
(N'Một xe chuyển động thẳng đều với tốc độ 42 km/h trong 8 giờ. Quãng đường đi được là:',N'336 km',N'168 km',N'50 km',N'378 km',N'A',N'Vật lý',N's = v·t.',N'VATLY-LT03',N'TN',1,N''),
(N'Lực 30 N tác dụng lên vật khối lượng 5 kg đứng yên trên mặt phẳng nhẵn. Gia tốc của vật là:',N'6 m/s²',N'7 m/s²',N'12 m/s²',N'5 m/s²',N'A',N'Vật lý',N'a = F/m.',N'VATLY-LT03',N'TN',1,N''),
(N'Đặt hiệu điện thế 90 V vào hai đầu điện trở 15 Ω. Cường độ dòng điện là:',N'6 A',N'12 A',N'9 A',N'15 A',N'A',N'Vật lý',N'I = U/R.',N'VATLY-LT03',N'TN',1,N'');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'VATLY-LT04')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'VATLY-LT04', N'Luyện tính toán Vật lý số 04', N'Vật lý', 30, N'20 câu trắc nghiệm tính toán, đáp án được tính bằng chương trình.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'VATLY-LT04')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Một xe chuyển động thẳng đều với tốc độ 46 km/h trong 6 giờ. Quãng đường đi được là:',N'276 km',N'138 km',N'52 km',N'322 km',N'A',N'Vật lý',N's = v·t.',N'VATLY-LT04',N'TN',1,N''),
(N'Lực 20 N tác dụng lên vật khối lượng 10 kg đứng yên trên mặt phẳng nhẵn. Gia tốc của vật là:',N'10 m/s²',N'2 m/s²',N'4 m/s²',N'3 m/s²',N'B',N'Vật lý',N'a = F/m.',N'VATLY-LT04',N'TN',1,N''),
(N'Đặt hiệu điện thế 24 V vào hai đầu điện trở 4 Ω. Cường độ dòng điện là:',N'4 A',N'6 A',N'12 A',N'9 A',N'B',N'Vật lý',N'I = U/R.',N'VATLY-LT04',N'TN',1,N''),
(N'Hai điện trở 2 Ω và 6 Ω mắc nối tiếp. Điện trở tương đương là:',N'8 Ω',N'12 Ω',N'4 Ω',N'3/2 Ω',N'A',N'Vật lý',N'R = R1 + R2.',N'VATLY-LT04',N'TN',1,N''),
(N'Sóng có tần số 20 Hz, bước sóng 0,2 m truyền với tốc độ:',N'100 m/s',N'4 m/s',N'20,2 m/s',N'8 m/s',N'B',N'Vật lý',N'v = λf.',N'VATLY-LT04',N'TN',1,N''),
(N'Động lượng của vật 8 kg đang chuyển động 5 m/s có độ lớn:',N'80 kg·m/s',N'40 kg·m/s',N'200 kg·m/s',N'13 kg·m/s',N'B',N'Vật lý',N'p = mv.',N'VATLY-LT04',N'TN',1,N''),
(N'Lực 18 N cùng hướng chuyển động làm vật đi được 3 m. Công của lực là:',N'21 J',N'27 J',N'54 J',N'9 J',N'C',N'Vật lý',N'A = F·s.',N'VATLY-LT04',N'TN',1,N''),
(N'Một xe chuyển động thẳng đều với tốc độ 50 km/h trong 8 giờ. Quãng đường đi được là:',N'400 km',N'450 km',N'200 km',N'58 km',N'A',N'Vật lý',N's = v·t.',N'VATLY-LT04',N'TN',1,N''),
(N'Lực 60 N tác dụng lên vật khối lượng 10 kg đứng yên trên mặt phẳng nhẵn. Gia tốc của vật là:',N'10 m/s²',N'7 m/s²',N'6 m/s²',N'12 m/s²',N'C',N'Vật lý',N'a = F/m.',N'VATLY-LT04',N'TN',1,N''),
(N'Vật khối lượng 12 kg chuyển động với tốc độ 6 m/s có động năng:',N'432 J',N'216 J',N'72 J',N'108 J',N'B',N'Vật lý',N'Wđ = mv²/2.',N'VATLY-LT04',N'TN',1,N''),
(N'Đặt hiệu điện thế 39 V vào hai đầu điện trở 13 Ω. Cường độ dòng điện là:',N'6 A',N'3 A',N'39 A',N'13 A',N'B',N'Vật lý',N'I = U/R.',N'VATLY-LT04',N'TN',1,N''),
(N'Hai điện trở 10 Ω và 14 Ω mắc nối tiếp. Điện trở tương đương là:',N'140 Ω',N'24 Ω',N'4 Ω',N'35/6 Ω',N'B',N'Vật lý',N'R = R1 + R2.',N'VATLY-LT04',N'TN',1,N''),
(N'Một thiết bị hoạt động ở 110 V với dòng điện 3 A. Công suất tiêu thụ là:',N'36 W',N'113 W',N'990 W',N'330 W',N'D',N'Vật lý',N'P = UI.',N'VATLY-LT04',N'TN',1,N''),
(N'Sóng có tần số 40 Hz, bước sóng 2 m truyền với tốc độ:',N'160 m/s',N'20 m/s',N'42 m/s',N'80 m/s',N'D',N'Vật lý',N'v = λf.',N'VATLY-LT04',N'TN',1,N''),
(N'Động lượng của vật 4 kg đang chuyển động 3 m/s có độ lớn:',N'7 kg·m/s',N'24 kg·m/s',N'36 kg·m/s',N'12 kg·m/s',N'D',N'Vật lý',N'p = mv.',N'VATLY-LT04',N'TN',1,N''),
(N'Lực 78 N cùng hướng chuyển động làm vật đi được 12 m. Công của lực là:',N'90 J',N'39 J',N'468 J',N'936 J',N'D',N'Vật lý',N'A = F·s.',N'VATLY-LT04',N'TN',1,N''),
(N'Một xe chuyển động thẳng đều với tốc độ 32 km/h trong 2 giờ. Quãng đường đi được là:',N'34 km',N'32 km',N'96 km',N'64 km',N'D',N'Vật lý',N's = v·t.',N'VATLY-LT04',N'TN',1,N''),
(N'Vật rơi tự do (g = 10 m/s²) trong 6 s. Quãng đường rơi được là:',N'60 m',N'30 m',N'360 m',N'180 m',N'D',N'Vật lý',N's = gt²/2.',N'VATLY-LT04',N'TN',1,N''),
(N'Lực 4 N tác dụng lên vật khối lượng 2 kg đứng yên trên mặt phẳng nhẵn. Gia tốc của vật là:',N'3 m/s²',N'8 m/s²',N'4 m/s²',N'2 m/s²',N'D',N'Vật lý',N'a = F/m.',N'VATLY-LT04',N'TN',1,N''),
(N'Vật khối lượng 6 kg chuyển động với tốc độ 5 m/s có động năng:',N'75 J',N'150 J',N'37 J',N'30 J',N'A',N'Vật lý',N'Wđ = mv²/2.',N'VATLY-LT04',N'TN',1,N'');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'HOAHOC-LT01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'HOAHOC-LT01', N'Luyện tính toán Hóa học số 01', N'Hóa học', 30, N'20 câu trắc nghiệm tính toán, đáp án được tính bằng chương trình.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'HOAHOC-LT01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Số mol có trong 4,5 g H2O (M = 18) là:',N'0,35 mol',N'0,5 mol',N'0,25 mol',N'0,125 mol',N'C',N'Hóa học',N'n = m/M.',N'HOAHOC-LT01',N'TN',1,N''),
(N'Khối lượng của 0,5 mol CO2 (M = 44) là:',N'32 g',N'22 g',N'88 g',N'44 g',N'B',N'Hóa học',N'm = n·M.',N'HOAHOC-LT01',N'TN',1,N''),
(N'Thể tích của 2 mol khí ở điều kiện chuẩn (24,79 L/mol) là:',N'99,16 L',N'44,8 L',N'49,58 L',N'13,395 L',N'C',N'Hóa học',N'V = n·24,79.',N'HOAHOC-LT01',N'TN',1,N''),
(N'Hòa tan 0,02 mol chất tan thành 0,1 lít dung dịch. Nồng độ mol là:',N'0,002 M',N'0,2 M',N'0,1 M',N'0,4 M',N'B',N'Hóa học',N'CM = n/V.',N'HOAHOC-LT01',N'TN',1,N''),
(N'pH của dung dịch HCl 0,001 M ở 25 °C là:',N'3',N'4',N'11',N'2',N'A',N'Hóa học',N'pH = −log[H⁺]; với base thì pH = 14 − pOH.',N'HOAHOC-LT01',N'TN',1,N''),
(N'Phần trăm khối lượng của Mg trong MgO (M = 40) gần nhất với:',N'40%',N'60%',N'67,5%',N'33%',N'B',N'Hóa học',N'%Mg = 1·24/40·100%.',N'HOAHOC-LT01',N'TN',1,N''),
(N'Pha loãng 50 mL dung dịch 4 M thành 250 mL. Nồng độ mới là:',N'0,667 M',N'3,5 M',N'0,8 M',N'20 M',N'C',N'Hóa học',N'C1V1 = C2V2.',N'HOAHOC-LT01',N'TN',1,N''),
(N'Số mol có trong 97,5 g Zn (M = 65) là:',N'1,6 mol',N'3 mol',N'0,75 mol',N'1,5 mol',N'D',N'Hóa học',N'n = m/M.',N'HOAHOC-LT01',N'TN',1,N''),
(N'Khối lượng của 0,1 mol Al (M = 27) là:',N'270 g',N'2,7 g',N'5,4 g',N'12,7 g',N'B',N'Hóa học',N'm = n·M.',N'HOAHOC-LT01',N'TN',1,N''),
(N'Hòa tan 0,5 mol chất tan thành 0,25 lít dung dịch. Nồng độ mol là:',N'2 M',N'0,125 M',N'1 M',N'4 M',N'A',N'Hóa học',N'CM = n/V.',N'HOAHOC-LT01',N'TN',1,N''),
(N'pH của dung dịch NaOH 10^(−5) M ở 25 °C là:',N'5',N'9',N'10',N'8',N'B',N'Hóa học',N'pH = −log[H⁺]; với base thì pH = 14 − pOH.',N'HOAHOC-LT01',N'TN',1,N''),
(N'Phần trăm khối lượng của S trong SO2 (M = 64) gần nhất với:',N'28%',N'50%',N'37,5%',N'57,5%',N'B',N'Hóa học',N'%S = 1·32/64·100%.',N'HOAHOC-LT01',N'TN',1,N''),
(N'Pha loãng 100 mL dung dịch 2 M thành 400 mL. Nồng độ mới là:',N'0,4 M',N'0,5 M',N'8 M',N'1,6 M',N'B',N'Hóa học',N'C1V1 = C2V2.',N'HOAHOC-LT01',N'TN',1,N''),
(N'Số mol có trong 18,25 g HCl (M = 36,5) là:',N'0,25 mol',N'0,6 mol',N'0,5 mol',N'1 mol',N'C',N'Hóa học',N'n = m/M.',N'HOAHOC-LT01',N'TN',1,N''),
(N'Khối lượng của 0,5 mol CuSO4 (M = 160) là:',N'80 g',N'160 g',N'320 g',N'90 g',N'A',N'Hóa học',N'm = n·M.',N'HOAHOC-LT01',N'TN',1,N''),
(N'Thể tích của 0,3 mol khí ở điều kiện chuẩn (24,79 L/mol) là:',N'14,874 L',N'6,72 L',N'83,633 L',N'7,437 L',N'D',N'Hóa học',N'V = n·24,79.',N'HOAHOC-LT01',N'TN',1,N''),
(N'Hòa tan 0,04 mol chất tan thành 0,2 lít dung dịch. Nồng độ mol là:',N'0,1 M',N'0,4 M',N'0,2 M',N'0,008 M',N'C',N'Hóa học',N'CM = n/V.',N'HOAHOC-LT01',N'TN',1,N''),
(N'pH của dung dịch HCl 0,1 M ở 25 °C là:',N'13',N'0',N'1',N'2',N'C',N'Hóa học',N'pH = −log[H⁺]; với base thì pH = 14 − pOH.',N'HOAHOC-LT01',N'TN',1,N''),
(N'Phần trăm khối lượng của Cu trong CuSO4 (M = 160) gần nhất với:',N'23%',N'60%',N'40%',N'47,5%',N'C',N'Hóa học',N'%Cu = 1·64/160·100%.',N'HOAHOC-LT01',N'TN',1,N''),
(N'Pha loãng 50 mL dung dịch 1 M thành 200 mL. Nồng độ mới là:',N'0,25 M',N'0,2 M',N'4 M',N'0,6 M',N'A',N'Hóa học',N'C1V1 = C2V2.',N'HOAHOC-LT01',N'TN',1,N'');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'HOAHOC-LT02')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'HOAHOC-LT02', N'Luyện tính toán Hóa học số 02', N'Hóa học', 30, N'20 câu trắc nghiệm tính toán, đáp án được tính bằng chương trình.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'HOAHOC-LT02')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Số mol có trong 4 g NaOH (M = 40) là:',N'1 mol',N'0,2 mol',N'0,1 mol',N'0,05 mol',N'C',N'Hóa học',N'n = m/M.',N'HOAHOC-LT02',N'TN',1,N''),
(N'Thể tích của 1,5 mol khí ở điều kiện chuẩn (24,79 L/mol) là:',N'37,185 L',N'33,6 L',N'17,527 L',N'74,37 L',N'A',N'Hóa học',N'V = n·24,79.',N'HOAHOC-LT02',N'TN',1,N''),
(N'Hòa tan 0,2 mol chất tan thành 0,4 lít dung dịch. Nồng độ mol là:',N'0,5 M',N'0,25 M',N'1 M',N'0,08 M',N'A',N'Hóa học',N'CM = n/V.',N'HOAHOC-LT02',N'TN',1,N''),
(N'pH của dung dịch HCl 10^(−5) M ở 25 °C là:',N'6',N'4',N'5',N'9',N'C',N'Hóa học',N'pH = −log[H⁺]; với base thì pH = 14 − pOH.',N'HOAHOC-LT02',N'TN',1,N''),
(N'Phần trăm khối lượng của C trong CO2 (M = 44) gần nhất với:',N'27,3%',N'34,8%',N'16,6%',N'72,7%',N'A',N'Hóa học',N'%C = 1·12/44·100%.',N'HOAHOC-LT02',N'TN',1,N''),
(N'Pha loãng 200 mL dung dịch 2 M thành 1000 mL. Nồng độ mới là:',N'10 M',N'0,333 M',N'0,4 M',N'1,5 M',N'C',N'Hóa học',N'C1V1 = C2V2.',N'HOAHOC-LT02',N'TN',1,N''),
(N'Số mol có trong 73 g HCl (M = 36,5) là:',N'1 mol',N'2 mol',N'4 mol',N'2,1 mol',N'B',N'Hóa học',N'n = m/M.',N'HOAHOC-LT02',N'TN',1,N''),
(N'Khối lượng của 0,3 mol NaCl (M = 58,5) là:',N'195 g',N'35,1 g',N'27,55 g',N'17,55 g',N'D',N'Hóa học',N'm = n·M.',N'HOAHOC-LT02',N'TN',1,N''),
(N'Hòa tan 3 mol chất tan thành 2 lít dung dịch. Nồng độ mol là:',N'3 M',N'6 M',N'1,5 M',N'0,75 M',N'C',N'Hóa học',N'CM = n/V.',N'HOAHOC-LT02',N'TN',1,N''),
(N'Pha loãng 100 mL dung dịch 1 M thành 400 mL. Nồng độ mới là:',N'0,2 M',N'0,6 M',N'4 M',N'0,25 M',N'D',N'Hóa học',N'C1V1 = C2V2.',N'HOAHOC-LT02',N'TN',1,N''),
(N'Số mol có trong 3,65 g HCl (M = 36,5) là:',N'0,2 mol',N'1 mol',N'0,05 mol',N'0,1 mol',N'D',N'Hóa học',N'n = m/M.',N'HOAHOC-LT02',N'TN',1,N''),
(N'Khối lượng của 0,5 mol Cu (M = 64) là:',N'32 g',N'64 g',N'42 g',N'128 g',N'A',N'Hóa học',N'm = n·M.',N'HOAHOC-LT02',N'TN',1,N''),
(N'Thể tích của 0,5 mol khí ở điều kiện chuẩn (24,79 L/mol) là:',N'11,2 L',N'50,58 L',N'12,395 L',N'24,79 L',N'C',N'Hóa học',N'V = n·24,79.',N'HOAHOC-LT02',N'TN',1,N''),
(N'Hòa tan 0,04 mol chất tan thành 0,4 lít dung dịch. Nồng độ mol là:',N'0,2 M',N'0,016 M',N'0,1 M',N'0,05 M',N'C',N'Hóa học',N'CM = n/V.',N'HOAHOC-LT02',N'TN',1,N''),
(N'pH của dung dịch NaOH 10^(−4) M ở 25 °C là:',N'11',N'10',N'4',N'9',N'B',N'Hóa học',N'pH = −log[H⁺]; với base thì pH = 14 − pOH.',N'HOAHOC-LT02',N'TN',1,N''),
(N'Phần trăm khối lượng của Fe trong Fe2O3 (M = 160) gần nhất với:',N'30%',N'70%',N'77,5%',N'38%',N'B',N'Hóa học',N'%Fe = 2·56/160·100%.',N'HOAHOC-LT02',N'TN',1,N''),
(N'Pha loãng 50 mL dung dịch 1 M thành 250 mL. Nồng độ mới là:',N'0,167 M',N'0,5 M',N'0,2 M',N'5 M',N'C',N'Hóa học',N'C1V1 = C2V2.',N'HOAHOC-LT02',N'TN',1,N''),
(N'Số mol có trong 32,5 g Zn (M = 65) là:',N'0,25 mol',N'0,5 mol',N'0,6 mol',N'1 mol',N'B',N'Hóa học',N'n = m/M.',N'HOAHOC-LT02',N'TN',1,N''),
(N'Khối lượng của 0,1 mol NaCl (M = 58,5) là:',N'5,85 g',N'585 g',N'15,85 g',N'11,7 g',N'A',N'Hóa học',N'm = n·M.',N'HOAHOC-LT02',N'TN',1,N''),
(N'Hòa tan 0,1 mol chất tan thành 0,1 lít dung dịch. Nồng độ mol là:',N'0,5 M',N'1 M',N'0,01 M',N'2 M',N'B',N'Hóa học',N'CM = n/V.',N'HOAHOC-LT02',N'TN',1,N'');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'HOAHOC-LT03')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'HOAHOC-LT03', N'Luyện tính toán Hóa học số 03', N'Hóa học', 30, N'20 câu trắc nghiệm tính toán, đáp án được tính bằng chương trình.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'HOAHOC-LT03')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Số mol có trong 6,5 g Zn (M = 65) là:',N'0,1 mol',N'0,05 mol',N'1 mol',N'0,2 mol',N'A',N'Hóa học',N'n = m/M.',N'HOAHOC-LT03',N'TN',1,N''),
(N'Khối lượng của 3 mol Cu (M = 64) là:',N'192 g',N'202 g',N'21,333 g',N'384 g',N'A',N'Hóa học',N'm = n·M.',N'HOAHOC-LT03',N'TN',1,N''),
(N'Thể tích của 0,75 mol khí ở điều kiện chuẩn (24,79 L/mol) là:',N'37,185 L',N'16,8 L',N'18,593 L',N'34,053 L',N'C',N'Hóa học',N'V = n·24,79.',N'HOAHOC-LT03',N'TN',1,N''),
(N'Hòa tan 0,6 mol chất tan thành 0,4 lít dung dịch. Nồng độ mol là:',N'0,24 M',N'1,5 M',N'3 M',N'0,75 M',N'B',N'Hóa học',N'CM = n/V.',N'HOAHOC-LT03',N'TN',1,N''),
(N'pH của dung dịch HCl 10^(−4) M ở 25 °C là:',N'4',N'10',N'3',N'5',N'A',N'Hóa học',N'pH = −log[H⁺]; với base thì pH = 14 − pOH.',N'HOAHOC-LT03',N'TN',1,N''),
(N'Phần trăm khối lượng của N trong NH4NO3 (M = 80) gần nhất với:',N'35%',N'20,5%',N'42,5%',N'65%',N'A',N'Hóa học',N'%N = 2·14/80·100%.',N'HOAHOC-LT03',N'TN',1,N''),
(N'Pha loãng 50 mL dung dịch 2 M thành 100 mL. Nồng độ mới là:',N'0,667 M',N'1 M',N'1,8 M',N'4 M',N'B',N'Hóa học',N'C1V1 = C2V2.',N'HOAHOC-LT03',N'TN',1,N''),
(N'Khối lượng của 2 mol CuSO4 (M = 160) là:',N'330 g',N'80 g',N'320 g',N'640 g',N'C',N'Hóa học',N'm = n·M.',N'HOAHOC-LT03',N'TN',1,N''),
(N'Thể tích của 0,1 mol khí ở điều kiện chuẩn (24,79 L/mol) là:',N'4,958 L',N'2,24 L',N'2,479 L',N'248,9 L',N'C',N'Hóa học',N'V = n·24,79.',N'HOAHOC-LT03',N'TN',1,N''),
(N'Pha loãng 50 mL dung dịch 2 M thành 250 mL. Nồng độ mới là:',N'0,4 M',N'0,333 M',N'10 M',N'1,5 M',N'A',N'Hóa học',N'C1V1 = C2V2.',N'HOAHOC-LT03',N'TN',1,N''),
(N'Số mol có trong 196 g H2SO4 (M = 98) là:',N'2,1 mol',N'4 mol',N'2 mol',N'1 mol',N'C',N'Hóa học',N'n = m/M.',N'HOAHOC-LT03',N'TN',1,N''),
(N'Khối lượng của 0,5 mol Zn (M = 65) là:',N'65 g',N'130 g',N'42,5 g',N'32,5 g',N'D',N'Hóa học',N'm = n·M.',N'HOAHOC-LT03',N'TN',1,N''),
(N'Hòa tan 0,375 mol chất tan thành 0,25 lít dung dịch. Nồng độ mol là:',N'3 M',N'0,094 M',N'0,75 M',N'1,5 M',N'D',N'Hóa học',N'CM = n/V.',N'HOAHOC-LT03',N'TN',1,N''),
(N'pH của dung dịch HCl 0,01 M ở 25 °C là:',N'2',N'3',N'12',N'1',N'A',N'Hóa học',N'pH = −log[H⁺]; với base thì pH = 14 − pOH.',N'HOAHOC-LT03',N'TN',1,N''),
(N'Pha loãng 50 mL dung dịch 2 M thành 200 mL. Nồng độ mới là:',N'8 M',N'0,5 M',N'0,4 M',N'1,6 M',N'B',N'Hóa học',N'C1V1 = C2V2.',N'HOAHOC-LT03',N'TN',1,N''),
(N'Số mol có trong 10 g NaOH (M = 40) là:',N'0,35 mol',N'0,25 mol',N'0,125 mol',N'0,5 mol',N'B',N'Hóa học',N'n = m/M.',N'HOAHOC-LT03',N'TN',1,N''),
(N'Khối lượng của 0,3 mol H2O (M = 18) là:',N'15,4 g',N'5,4 g',N'60 g',N'10,8 g',N'B',N'Hóa học',N'm = n·M.',N'HOAHOC-LT03',N'TN',1,N''),
(N'Pha loãng 200 mL dung dịch 4 M thành 400 mL. Nồng độ mới là:',N'2 M',N'3,8 M',N'8 M',N'1,333 M',N'A',N'Hóa học',N'C1V1 = C2V2.',N'HOAHOC-LT03',N'TN',1,N''),
(N'Số mol có trong 12 g Mg (M = 24) là:',N'1 mol',N'0,6 mol',N'0,5 mol',N'0,25 mol',N'C',N'Hóa học',N'n = m/M.',N'HOAHOC-LT03',N'TN',1,N''),
(N'Khối lượng của 0,2 mol Cu (M = 64) là:',N'25,6 g',N'22,8 g',N'320 g',N'12,8 g',N'D',N'Hóa học',N'm = n·M.',N'HOAHOC-LT03',N'TN',1,N'');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'HOAHOC-LT04')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'HOAHOC-LT04', N'Luyện tính toán Hóa học số 04', N'Hóa học', 30, N'20 câu trắc nghiệm tính toán, đáp án được tính bằng chương trình.', N'CD', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'HOAHOC-LT04')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Số mol có trong 16 g CuSO4 (M = 160) là:',N'0,1 mol',N'1 mol',N'0,05 mol',N'0,2 mol',N'A',N'Hóa học',N'n = m/M.',N'HOAHOC-LT04',N'TN',1,N''),
(N'Khối lượng của 3 mol O2 (M = 32) là:',N'106 g',N'96 g',N'10,667 g',N'192 g',N'B',N'Hóa học',N'm = n·M.',N'HOAHOC-LT04',N'TN',1,N''),
(N'Số mol có trong 6 g Mg (M = 24) là:',N'0,35 mol',N'0,5 mol',N'0,25 mol',N'0,125 mol',N'C',N'Hóa học',N'n = m/M.',N'HOAHOC-LT04',N'TN',1,N''),
(N'Khối lượng của 0,4 mol NaOH (M = 40) là:',N'32 g',N'100 g',N'16 g',N'26 g',N'C',N'Hóa học',N'm = n·M.',N'HOAHOC-LT04',N'TN',1,N''),
(N'Hòa tan 0,125 mol chất tan thành 0,25 lít dung dịch. Nồng độ mol là:',N'1 M',N'0,031 M',N'0,25 M',N'0,5 M',N'D',N'Hóa học',N'CM = n/V.',N'HOAHOC-LT04',N'TN',1,N''),
(N'pH của dung dịch NaOH 0,1 M ở 25 °C là:',N'13',N'14',N'1',N'12',N'A',N'Hóa học',N'pH = −log[H⁺]; với base thì pH = 14 − pOH.',N'HOAHOC-LT04',N'TN',1,N''),
(N'Pha loãng 150 mL dung dịch 1 M thành 750 mL. Nồng độ mới là:',N'5 M',N'0,167 M',N'0,5 M',N'0,2 M',N'D',N'Hóa học',N'C1V1 = C2V2.',N'HOAHOC-LT04',N'TN',1,N''),
(N'Số mol có trong 80 g CuSO4 (M = 160) là:',N'0,5 mol',N'1 mol',N'0,6 mol',N'0,25 mol',N'A',N'Hóa học',N'n = m/M.',N'HOAHOC-LT04',N'TN',1,N''),
(N'Khối lượng của 0,3 mol CuSO4 (M = 160) là:',N'48 g',N'58 g',N'533,333 g',N'96 g',N'A',N'Hóa học',N'm = n·M.',N'HOAHOC-LT04',N'TN',1,N''),
(N'Pha loãng 100 mL dung dịch 2 M thành 200 mL. Nồng độ mới là:',N'1 M',N'4 M',N'1,8 M',N'0,667 M',N'A',N'Hóa học',N'C1V1 = C2V2.',N'HOAHOC-LT04',N'TN',1,N''),
(N'Số mol có trong 16,25 g Zn (M = 65) là:',N'0,5 mol',N'0,125 mol',N'0,35 mol',N'0,25 mol',N'D',N'Hóa học',N'n = m/M.',N'HOAHOC-LT04',N'TN',1,N''),
(N'Khối lượng của 2 mol H2SO4 (M = 98) là:',N'392 g',N'49 g',N'196 g',N'206 g',N'C',N'Hóa học',N'm = n·M.',N'HOAHOC-LT04',N'TN',1,N''),
(N'Hòa tan 0,25 mol chất tan thành 0,25 lít dung dịch. Nồng độ mol là:',N'0,062 M',N'1 M',N'0,5 M',N'2 M',N'B',N'Hóa học',N'CM = n/V.',N'HOAHOC-LT04',N'TN',1,N''),
(N'Phần trăm khối lượng của Na trong NaOH (M = 40) gần nhất với:',N'65%',N'57,5%',N'31,8%',N'42,5%',N'B',N'Hóa học',N'%Na = 1·23/40·100%.',N'HOAHOC-LT04',N'TN',1,N''),
(N'Pha loãng 150 mL dung dịch 2 M thành 750 mL. Nồng độ mới là:',N'10 M',N'0,4 M',N'0,333 M',N'1,5 M',N'B',N'Hóa học',N'C1V1 = C2V2.',N'HOAHOC-LT04',N'TN',1,N''),
(N'Số mol có trong 87,75 g NaCl (M = 58,5) là:',N'1,5 mol',N'1,6 mol',N'0,75 mol',N'3 mol',N'A',N'Hóa học',N'n = m/M.',N'HOAHOC-LT04',N'TN',1,N''),
(N'Khối lượng của 2 mol CaCO3 (M = 100) là:',N'210 g',N'200 g',N'50 g',N'400 g',N'B',N'Hóa học',N'm = n·M.',N'HOAHOC-LT04',N'TN',1,N''),
(N'Pha loãng 150 mL dung dịch 2 M thành 300 mL. Nồng độ mới là:',N'4 M',N'0,667 M',N'1,8 M',N'1 M',N'D',N'Hóa học',N'C1V1 = C2V2.',N'HOAHOC-LT04',N'TN',1,N''),
(N'Số mol có trong 20 g CaCO3 (M = 100) là:',N'0,1 mol',N'0,2 mol',N'0,4 mol',N'0,3 mol',N'B',N'Hóa học',N'n = m/M.',N'HOAHOC-LT04',N'TN',1,N''),
(N'Khối lượng của 0,2 mol NaCl (M = 58,5) là:',N'21,7 g',N'292,5 g',N'11,7 g',N'23,4 g',N'C',N'Hóa học',N'm = n·M.',N'HOAHOC-LT04',N'TN',1,N'');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'HSA-TH01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'HSA-TH01', N'Đề luyện HSA rút gọn số 01', N'Tổng hợp', 65, N'Đề rút gọn ghép từ ngân hàng câu hỏi của nhóm để luyện tốc độ; không phải đề chính thức.', N'HSA', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'HSA-TH01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Cấp số cộng (un) có u1 = −5 và công sai d = 7. Số hạng u11 bằng:',N'65',N'58',N'73',N'72',N'A',N'Toán',N'u11 = u1 + 10d = 65.',N'HSA-TH01',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 4 và công bội q = 3. Số hạng u7 bằng:',N'972',N'8748',N'2916',N'22',N'C',N'Toán',N'u7 = 4·3^6 = 2916.',N'HSA-TH01',N'TN',1,N''),
(N'Cho f(x) = 1x³ + 2x² − 5x. Giá trị f′(2) bằng:',N'25',N'20',N'7',N'15',N'D',N'Toán',N'f′(x) = 3x² + 4x − 5.',N'HSA-TH01',N'TN',1,N''),
(N'Nghiệm của phương trình log cơ số 3 của (x − 4) bằng 3 là:',N'x = 31',N'x = 27',N'x = 13',N'x = 23',N'A',N'Toán',N'x − 4 = 3^3 nên x = 31.',N'HSA-TH01',N'TN',1,N''),
(N'Nghiệm của phương trình 2^(x + 1) = 16 là:',N'x = 5',N'x = 4',N'x = 3',N'x = 2',N'C',N'Toán',N'x + 1 = 4.',N'HSA-TH01',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (1; −2; 1) và v = (−4; 1; −1) bằng:',N'−5',N'−7',N'7',N'−10',N'B',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'HSA-TH01',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = 3 và công sai d = 2. Số hạng u30 bằng:',N'59',N'64',N'61',N'63',N'C',N'Toán',N'u30 = u1 + 29d = 61.',N'HSA-TH01',N'TN',1,N''),
(N'Cho f(x) = 4x³ + 5x² − 6x. Giá trị f′(2) bằng:',N'62',N'74',N'42',N'68',N'A',N'Toán',N'f′(x) = 12x² + 10x − 6.',N'HSA-TH01',N'TN',1,N''),
(N'Tích phân của hàm số y = 2x + 6 trên đoạn [0; 5] bằng:',N'80',N'61',N'16',N'55',N'D',N'Toán',N'Nguyên hàm 1x² + 6x, thay x = 5 được 55.',N'HSA-TH01',N'TN',1,N''),
(N'Số cách chọn 2 bạn từ một nhóm 8 bạn là:',N'56',N'28',N'8',N'36',N'B',N'Toán',N'C(8, 2) = 28.',N'HSA-TH01',N'TN',1,N''),
(N'Nghiệm của phương trình log cơ số 3 của (x − 4) bằng 2 là:',N'x = 5',N'x = 10',N'x = 9',N'x = 13',N'D',N'Toán',N'x − 4 = 3^2 nên x = 13.',N'HSA-TH01',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (1; 0; −1) và v = (0; 4; −3) bằng:',N'3',N'5',N'−3',N'0',N'A',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'HSA-TH01',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² − 3x − 4 = 0. Giá trị x1² + x2² bằng:',N'18',N'9',N'17',N'1',N'C',N'Toán',N'S = 3, P = -4; S² − 2P = 17.',N'HSA-TH01',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = −4 và công sai d = 4. Số hạng u25 bằng:',N'97',N'92',N'88',N'96',N'B',N'Toán',N'u25 = u1 + 24d = 92.',N'HSA-TH01',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 1 và công bội q = 3. Số hạng u5 bằng:',N'27',N'243',N'81',N'13',N'C',N'Toán',N'u5 = 1·3^4 = 81.',N'HSA-TH01',N'TN',1,N''),
(N'Cho f(x) = 4x³ + 6x² − 7x. Giá trị f′(3) bằng:',N'151',N'137',N'144',N'101',N'B',N'Toán',N'f′(x) = 12x² + 12x − 7.',N'HSA-TH01',N'TN',1,N''),
(N'Tích phân của hàm số y = 4x + 9 trên đoạn [0; 5] bằng:',N'145',N'95',N'29',N'104',N'B',N'Toán',N'Nguyên hàm 2x² + 9x, thay x = 5 được 95.',N'HSA-TH01',N'TN',1,N''),
(N'Nghiệm của phương trình log cơ số 2 của (x − 7) bằng 4 là:',N'x = 16',N'x = 9',N'x = 23',N'x = 15',N'C',N'Toán',N'x − 7 = 2^4 nên x = 23.',N'HSA-TH01',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (−2; 2; −1) và v = (1; 4; 0) bằng:',N'6',N'−6',N'3',N'8',N'A',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'HSA-TH01',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² − 9x + 20 = 0. Giá trị x1² + x2² bằng:',N'42',N'81',N'121',N'41',N'D',N'Toán',N'S = 9, P = 20; S² − 2P = 41.',N'HSA-TH01',N'TN',1,N''),
(N'Bài thơ “Nói với con” là của nhà thơ:',N'Nguyễn Khoa Điềm',N'Y Phương',N'Hữu Thỉnh',N'Bằng Việt',N'B',N'Ngữ văn',N'Y Phương, nhà thơ dân tộc Tày.',N'HSA-TH01',N'TN',1,N''),
(N'Bài thơ “Bếp lửa” là của nhà thơ:',N'Bằng Việt',N'Y Phương',N'Nguyễn Duy',N'Tế Hanh',N'A',N'Ngữ văn',N'Bằng Việt viết năm 1963 khi đang học ở Liên Xô.',N'HSA-TH01',N'TN',1,N''),
(N'Bài thơ “Khúc hát ru những em bé lớn trên lưng mẹ” là của nhà thơ:',N'Thanh Hải',N'Bằng Việt',N'Nguyễn Khoa Điềm',N'Chính Hữu',N'C',N'Ngữ văn',N'Nguyễn Khoa Điềm viết năm 1971 ở chiến khu Trị – Thiên.',N'HSA-TH01',N'TN',1,N''),
(N'Truyện ngắn “Làng” là của nhà văn:',N'Nguyễn Quang Sáng',N'Nguyễn Thành Long',N'Kim Lân',N'Nam Cao',N'C',N'Ngữ văn',N'Truyện về nhân vật ông Hai của Kim Lân.',N'HSA-TH01',N'TN',1,N''),
(N'Truyện ngắn “Lặng lẽ Sa Pa” là của nhà văn:',N'Kim Lân',N'Nguyễn Thành Long',N'Lê Minh Khuê',N'Nguyễn Minh Châu',N'B',N'Ngữ văn',N'Nguyễn Thành Long viết năm 1970.',N'HSA-TH01',N'TN',1,N''),
(N'Truyện ngắn “Chiếc lược ngà” là của nhà văn:',N'Nguyễn Quang Sáng',N'Nguyễn Thành Long',N'Lê Minh Khuê',N'Kim Lân',N'A',N'Ngữ văn',N'Truyện về tình cha con ông Sáu và bé Thu.',N'HSA-TH01',N'TN',1,N''),
(N'Truyện ngắn “Những ngôi sao xa xôi” là của nhà văn:',N'Bảo Ninh',N'Lê Minh Khuê',N'Nguyễn Minh Châu',N'Nguyễn Quang Sáng',N'B',N'Ngữ văn',N'Truyện về ba cô gái thanh niên xung phong trên tuyến đường Trường Sơn.',N'HSA-TH01',N'TN',1,N''),
(N'Truyện ngắn “Bến quê” là của nhà văn:',N'Kim Lân',N'Lê Minh Khuê',N'Nguyễn Khải',N'Nguyễn Minh Châu',N'D',N'Ngữ văn',N'Truyện in trong tập “Bến quê” (1985) của Nguyễn Minh Châu.',N'HSA-TH01',N'TN',1,N''),
(N'Đoạn trích “Đất Nước” (trường ca “Mặt đường khát vọng”) là của nhà thơ:',N'Nguyễn Khoa Điềm',N'Chế Lan Viên',N'Nguyễn Đình Thi',N'Tố Hữu',N'A',N'Ngữ văn',N'Trường ca “Mặt đường khát vọng” viết năm 1971.',N'HSA-TH01',N'TN',1,N''),
(N'Truyện ngắn “Rừng xà nu” là của nhà văn:',N'Nguyễn Minh Châu',N'Nguyễn Thi',N'Anh Đức',N'Nguyễn Trung Thành',N'D',N'Ngữ văn',N'Nguyễn Trung Thành (Nguyên Ngọc) viết năm 1965.',N'HSA-TH01',N'TN',1,N''),
(N'He apologized ___ being late.',N'of',N'to',N'with',N'for',N'D',N'Tiếng Anh',N'Collocation: apologize for something.',N'HSA-TH01',N'TN',1,N''),
(N'The comparative form of “good” is ___.',N'more good',N'best',N'gooder',N'better',N'D',N'Tiếng Anh',N'Irregular: good – better – best.',N'HSA-TH01',N'TN',1,N''),
(N'The superlative form of “big” is ___.',N'the most big',N'bigger',N'the bigest',N'the biggest',N'D',N'Tiếng Anh',N'Double the final consonant: big → the biggest.',N'HSA-TH01',N'TN',1,N''),
(N'She is ___ than her sister. (TALL)',N'taller',N'the tallest',N'tallest',N'more tall',N'A',N'Tiếng Anh',N'Comparative with “than”: taller.',N'HSA-TH01',N'TN',1,N''),
(N'This is the most ___ film I have ever seen.',N'interesting',N'interestingly',N'interest',N'interested',N'A',N'Tiếng Anh',N'“-ing” adjectives describe things that cause the feeling.',N'HSA-TH01',N'TN',1,N''),
(N'I am very ___ in history.',N'interesting',N'interested',N'interestingly',N'interest',N'B',N'Tiếng Anh',N'“-ed” adjectives describe how a person feels.',N'HSA-TH01',N'TN',1,N''),
(N'He suggested ___ to the beach.',N'go',N'going',N'to go',N'went',N'B',N'Tiếng Anh',N'“Suggest” + V-ing.',N'HSA-TH01',N'TN',1,N''),
(N'She decided ___ abroad.',N'to study',N'studying',N'study',N'studied',N'A',N'Tiếng Anh',N'“Decide” + to V.',N'HSA-TH01',N'TN',1,N''),
(N'He has lived in Hanoi ___ 2015.',N'from',N'since',N'in',N'for',N'B',N'Tiếng Anh',N'“Since” + a point in time with the present perfect.',N'HSA-TH01',N'TN',1,N''),
(N'I ___ to the cinema last night.',N'am going',N'go',N'went',N'have gone',N'C',N'Tiếng Anh',N'“Last night” → past simple: went.',N'HSA-TH01',N'TN',1,N''),
(N'Một xe chuyển động thẳng đều với tốc độ 24 km/h trong 6 giờ. Quãng đường đi được là:',N'144 km',N'168 km',N'72 km',N'30 km',N'A',N'Vật lý',N's = v·t.',N'HSA-TH01',N'TN',1,N''),
(N'Lực 18 N tác dụng lên vật khối lượng 9 kg đứng yên trên mặt phẳng nhẵn. Gia tốc của vật là:',N'9 m/s²',N'2 m/s²',N'3 m/s²',N'4 m/s²',N'B',N'Vật lý',N'a = F/m.',N'HSA-TH01',N'TN',1,N''),
(N'Vật khối lượng 6 kg chuyển động với tốc độ 6 m/s có động năng:',N'108 J',N'216 J',N'36 J',N'54 J',N'A',N'Vật lý',N'Wđ = mv²/2.',N'HSA-TH01',N'TN',1,N''),
(N'Đặt hiệu điện thế 162 V vào hai đầu điện trở 27 Ω. Cường độ dòng điện là:',N'9 A',N'27 A',N'12 A',N'6 A',N'D',N'Vật lý',N'I = U/R.',N'HSA-TH01',N'TN',1,N''),
(N'Hai điện trở 19 Ω và 8 Ω mắc nối tiếp. Điện trở tương đương là:',N'152/27 Ω',N'27 Ω',N'152 Ω',N'11 Ω',N'B',N'Vật lý',N'R = R1 + R2.',N'HSA-TH01',N'TN',1,N''),
(N'Số mol có trong 54 g Al (M = 27) là:',N'2 mol',N'4 mol',N'1 mol',N'2,1 mol',N'A',N'Hóa học',N'n = m/M.',N'HSA-TH01',N'TN',1,N''),
(N'Khối lượng của 0,2 mol CuSO4 (M = 160) là:',N'64 g',N'32 g',N'42 g',N'800 g',N'B',N'Hóa học',N'm = n·M.',N'HSA-TH01',N'TN',1,N''),
(N'Hòa tan 0,05 mol chất tan thành 0,5 lít dung dịch. Nồng độ mol là:',N'0,025 M',N'0,05 M',N'0,2 M',N'0,1 M',N'D',N'Hóa học',N'CM = n/V.',N'HSA-TH01',N'TN',1,N''),
(N'Số mol có trong 66 g CO2 (M = 44) là:',N'1,6 mol',N'1,5 mol',N'3 mol',N'0,75 mol',N'B',N'Hóa học',N'n = m/M.',N'HSA-TH01',N'TN',1,N''),
(N'Khối lượng của 0,5 mol H2O (M = 18) là:',N'19 g',N'18 g',N'9 g',N'36 g',N'C',N'Hóa học',N'm = n·M.',N'HSA-TH01',N'TN',1,N'');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'VACT-TH01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'VACT-TH01', N'Đề luyện V-ACT rút gọn số 01', N'Tổng hợp', 50, N'Đề rút gọn ghép từ ngân hàng câu hỏi của nhóm để luyện tốc độ; không phải đề chính thức.', N'VACT', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'VACT-TH01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Truyện ngắn “Những ngôi sao xa xôi” là của nhà văn:',N'Bảo Ninh',N'Lê Minh Khuê',N'Nguyễn Minh Châu',N'Nguyễn Quang Sáng',N'B',N'Ngữ văn',N'Truyện về ba cô gái thanh niên xung phong trên tuyến đường Trường Sơn.',N'VACT-TH01',N'TN',1,N''),
(N'Truyện ngắn “Bến quê” là của nhà văn:',N'Kim Lân',N'Lê Minh Khuê',N'Nguyễn Khải',N'Nguyễn Minh Châu',N'D',N'Ngữ văn',N'Truyện in trong tập “Bến quê” (1985) của Nguyễn Minh Châu.',N'VACT-TH01',N'TN',1,N''),
(N'Đoạn trích “Đất Nước” (trường ca “Mặt đường khát vọng”) là của nhà thơ:',N'Nguyễn Khoa Điềm',N'Chế Lan Viên',N'Nguyễn Đình Thi',N'Tố Hữu',N'A',N'Ngữ văn',N'Trường ca “Mặt đường khát vọng” viết năm 1971.',N'VACT-TH01',N'TN',1,N''),
(N'Truyện ngắn “Rừng xà nu” là của nhà văn:',N'Nguyễn Minh Châu',N'Nguyễn Thi',N'Anh Đức',N'Nguyễn Trung Thành',N'D',N'Ngữ văn',N'Nguyễn Trung Thành (Nguyên Ngọc) viết năm 1965.',N'VACT-TH01',N'TN',1,N''),
(N'Truyện ngắn “Những đứa con trong gia đình” là của nhà văn:',N'Nguyễn Thi',N'Nguyễn Quang Sáng',N'Anh Đức',N'Nguyễn Trung Thành',N'A',N'Ngữ văn',N'Truyện về chị em Chiến và Việt của Nguyễn Thi.',N'VACT-TH01',N'TN',1,N''),
(N'“Người lái đò sông Đà” của Nguyễn Tuân thuộc thể loại:',N'Tiểu thuyết',N'Thơ',N'Tùy bút',N'Truyện ngắn',N'C',N'Ngữ văn',N'Đây là bài tùy bút trong tập “Sông Đà”.',N'VACT-TH01',N'TN',1,N''),
(N'“Hồn Trương Ba, da hàng thịt” của Lưu Quang Vũ thuộc thể loại:',N'Tùy bút',N'Kịch',N'Thơ',N'Truyện ngắn',N'B',N'Ngữ văn',N'Đây là vở kịch nổi tiếng của Lưu Quang Vũ.',N'VACT-TH01',N'TN',1,N''),
(N'Tác giả của “Bình Ngô đại cáo” là:',N'Nguyễn Trãi',N'Lý Thường Kiệt',N'Trần Quốc Tuấn',N'Nguyễn Du',N'A',N'Ngữ văn',N'“Bình Ngô đại cáo” do Nguyễn Trãi viết năm 1428 thay Lê Lợi.',N'VACT-TH01',N'TN',1,N''),
(N'Tác giả của “Hịch tướng sĩ” là:',N'Quang Trung',N'Lê Lợi',N'Nguyễn Trãi',N'Trần Quốc Tuấn',N'D',N'Ngữ văn',N'Hưng Đạo Đại Vương Trần Quốc Tuấn viết bài hịch trước cuộc kháng chiến chống Mông – Nguyên.',N'VACT-TH01',N'TN',1,N''),
(N'Truyện “Vợ chồng A Phủ” là của nhà văn:',N'Nam Cao',N'Kim Lân',N'Nguyễn Tuân',N'Tô Hoài',N'D',N'Ngữ văn',N'Truyện in trong tập “Truyện Tây Bắc” của Tô Hoài.',N'VACT-TH01',N'TN',1,N''),
(N'The opposite of “possible” is ___.',N'inpossible',N'impossible',N'unpossible',N'dispossible',N'B',N'Tiếng Anh',N'Prefix im- is used before p: impossible.',N'VACT-TH01',N'TN',1,N''),
(N'The opposite of “agree” is ___.',N'unagree',N'inagree',N'disagree',N'imagree',N'C',N'Tiếng Anh',N'Prefix dis- with the verb agree: disagree.',N'VACT-TH01',N'TN',1,N''),
(N'I was born ___ 2008.',N'in',N'since',N'on',N'at',N'A',N'Tiếng Anh',N'“In” is used with years.',N'VACT-TH01',N'TN',1,N''),
(N'The meeting starts ___ 9 o''clock.',N'in',N'on',N'at',N'for',N'C',N'Tiếng Anh',N'“At” is used with clock times.',N'VACT-TH01',N'TN',1,N''),
(N'We have English ___ Monday.',N'by',N'on',N'in',N'at',N'B',N'Tiếng Anh',N'“On” is used with days of the week.',N'VACT-TH01',N'TN',1,N''),
(N'She is afraid ___ dogs.',N'of',N'with',N'from',N'about',N'A',N'Tiếng Anh',N'Collocation: afraid of.',N'VACT-TH01',N'TN',1,N''),
(N'He apologized ___ being late.',N'of',N'to',N'with',N'for',N'D',N'Tiếng Anh',N'Collocation: apologize for something.',N'VACT-TH01',N'TN',1,N''),
(N'The comparative form of “good” is ___.',N'more good',N'best',N'gooder',N'better',N'D',N'Tiếng Anh',N'Irregular: good – better – best.',N'VACT-TH01',N'TN',1,N''),
(N'The superlative form of “big” is ___.',N'the most big',N'bigger',N'the bigest',N'the biggest',N'D',N'Tiếng Anh',N'Double the final consonant: big → the biggest.',N'VACT-TH01',N'TN',1,N''),
(N'She is ___ than her sister. (TALL)',N'taller',N'the tallest',N'tallest',N'more tall',N'A',N'Tiếng Anh',N'Comparative with “than”: taller.',N'VACT-TH01',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = 3 và công sai d = 2. Số hạng u22 bằng:',N'45',N'48',N'47',N'43',N'A',N'Toán',N'u22 = u1 + 21d = 45.',N'VACT-TH01',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 3 và công bội q = 3. Số hạng u7 bằng:',N'2187',N'21',N'6561',N'729',N'A',N'Toán',N'u7 = 3·3^6 = 2187.',N'VACT-TH01',N'TN',1,N''),
(N'Cho f(x) = 2x³ + 5x² − 7x. Giá trị f′(1) bằng:',N'9',N'16',N'−1',N'23',N'A',N'Toán',N'f′(x) = 6x² + 10x − 7.',N'VACT-TH01',N'TN',1,N''),
(N'Tích phân của hàm số y = 6x + 6 trên đoạn [0; 5] bằng:',N'111',N'105',N'36',N'180',N'B',N'Toán',N'Nguyên hàm 3x² + 6x, thay x = 5 được 105.',N'VACT-TH01',N'TN',1,N''),
(N'Số cách chọn 3 bạn từ một nhóm 11 bạn là:',N'990',N'220',N'55',N'165',N'D',N'Toán',N'C(11, 3) = 165.',N'VACT-TH01',N'TN',1,N''),
(N'Nghiệm của phương trình 2^(x + 2) = 16 là:',N'x = 6',N'x = 2',N'x = 4',N'x = 1',N'B',N'Toán',N'x + 2 = 4.',N'VACT-TH01',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (2; −3; 0) và v = (2; −2; 1) bằng:',N'12',N'7',N'−10',N'10',N'D',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'VACT-TH01',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² + 4x − 5 = 0. Giá trị x1² + x2² bằng:',N'6',N'27',N'26',N'16',N'C',N'Toán',N'S = -4, P = -5; S² − 2P = 26.',N'VACT-TH01',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = 12 và công sai d = 5. Số hạng u19 bằng:',N'102',N'97',N'108',N'107',N'A',N'Toán',N'u19 = u1 + 18d = 102.',N'VACT-TH01',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 3 và công bội q = 3. Số hạng u6 bằng:',N'729',N'2187',N'243',N'18',N'A',N'Toán',N'u6 = 3·3^5 = 729.',N'VACT-TH01',N'TN',1,N''),
(N'Một protein bị mất cấu trúc không gian do nhiệt nhưng chuỗi amino acid chưa bị cắt. Nhận định phù hợp nhất là',N'Protein vẫn luôn hoạt động bình thường vì bậc một không đổi',N'Mọi liên kết peptide đã bị phá vỡ',N'Chức năng có thể suy giảm vì hình dạng không gian bị thay đổi',N'Protein đã chuyển thành carbohydrate',N'C',N'Sinh học',N'Đáp án C theo hướng dẫn chấm của đề tham khảo giữa học kì I Sinh học 10, đề số 3 (câu 10).',N'VACT-TH01',N'TN',1,N''),
(N'Muốn phát hiện tinh bột trong dịch mẫu, nên ưu tiên sử dụng',N'dung dịch iodine/Lugol',N'thuốc thử Biuret',N'giấy thấm để phát hiện dầu',N'dung dịch Benedict đun nóng',N'A',N'Sinh học',N'Đáp án A theo hướng dẫn chấm của đề tham khảo giữa học kì I Sinh học 10, đề số 3 (câu 11).',N'VACT-TH01',N'TN',1,N''),
(N'Về tế bào nhân sơ, mô tả nào phân biệt chính xác vùng nhân và ribosome?',N'Cả hai đều là bào quan có màng kép',N'Vùng nhân tổng hợp protein, còn ribosome lưu giữ phần lớn DNA',N'Ribosome chứa DNA dạng vòng, còn vùng nhân chỉ chứa RNA',N'Vùng nhân chứa phần lớn DNA; ribosome là nơi tổng hợp protein',N'D',N'Sinh học',N'Đáp án D theo hướng dẫn chấm của đề tham khảo giữa học kì I Sinh học 10, đề số 3 (câu 12).',N'VACT-TH01',N'TN',1,N''),
(N'Lĩnh vực nào của Sinh học nghiên cứu cấu tạo và hoạt động của tế bào?',N'Sinh thái học',N'Sinh học tế bào',N'Di truyền học quần thể',N'Sinh học tiến hóa',N'B',N'Sinh học',N'Đáp án B theo hướng dẫn chấm của đề kiểm tra giữa học kì I Sinh học 10, mã đề 01 (câu 1).',N'VACT-TH01',N'TN',1,N''),
(N'Phong trào “Đồng khởi” ở miền Nam diễn ra trong những năm:',N'1954 – 1955',N'1959 – 1960',N'1965 – 1966',N'1968 – 1969',N'B',N'Lịch sử',N'Đồng khởi bùng nổ mạnh mẽ nhất ở Bến Tre (1/1960).',N'VACT-TH01',N'TN',1,N''),
(N'Chiến lược “Chiến tranh đặc biệt” của Mỹ được thực hiện ở miền Nam trong giai đoạn:',N'1961 – 1965',N'1954 – 1960',N'1965 – 1968',N'1969 – 1973',N'A',N'Lịch sử',N'Chiến tranh đặc biệt dùng quân đội Sài Gòn là chủ yếu, có cố vấn Mỹ.',N'VACT-TH01',N'TN',1,N''),
(N'Chiến thắng Ấp Bắc (1963) chứng tỏ quân dân miền Nam có khả năng đánh bại chiến lược:',N'“Việt Nam hóa chiến tranh”',N'“Chiến tranh tổng lực”',N'“Chiến tranh cục bộ”',N'“Chiến tranh đặc biệt”',N'D',N'Lịch sử',N'Ấp Bắc là trận thắng lớn trong thời kì Chiến tranh đặc biệt.',N'VACT-TH01',N'TN',1,N''),
(N'Thế mạnh nổi bật của vùng ven biển Nam Trung Bộ là:',N'Trồng lúa nước quy mô lớn nhất cả nước',N'Kinh tế biển: du lịch biển, khai thác hải sản, làm muối',N'Trồng chè quy mô lớn',N'Khai thác than đá',N'B',N'Địa lý',N'Vùng có đường bờ biển dài, nhiều bãi biển đẹp và ngư trường lớn.',N'VACT-TH01',N'TN',1,N''),
(N'Nghề làm muối phát triển mạnh ở ven biển Nam Trung Bộ chủ yếu nhờ:',N'Nhiệt độ cao, nhiều nắng, ít sông đổ ra biển',N'Mưa nhiều quanh năm',N'Có nhiều sông lớn đổ ra biển',N'Khí hậu lạnh, ít nắng',N'A',N'Địa lý',N'Nước biển mặn, nhiều nắng giúp bốc hơi nhanh.',N'VACT-TH01',N'TN',1,N''),
(N'Đất phèn và đất mặn chiếm diện tích lớn ở vùng:',N'Đồng bằng sông Hồng',N'Trung du và miền núi Bắc Bộ',N'Đồng bằng sông Cửu Long',N'Tây Nguyên',N'C',N'Địa lý',N'Địa hình thấp, chịu ảnh hưởng của thủy triều và nước biển.',N'VACT-TH01',N'TN',1,N'');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'HSA-TH02')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'HSA-TH02', N'Đề luyện HSA rút gọn số 02', N'Tổng hợp', 65, N'Đề rút gọn ghép từ ngân hàng câu hỏi của nhóm để luyện tốc độ; không phải đề chính thức.', N'HSA', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'HSA-TH02')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Cấp số cộng (un) có u1 = 6 và công sai d = 4. Số hạng u28 bằng:',N'114',N'119',N'110',N'118',N'A',N'Toán',N'u28 = u1 + 27d = 114.',N'HSA-TH02',N'TN',1,N''),
(N'Cho f(x) = 2x³ + 2x² − 1x. Giá trị f′(3) bằng:',N'53',N'65',N'67',N'66',N'B',N'Toán',N'f′(x) = 6x² + 4x − 1.',N'HSA-TH02',N'TN',1,N''),
(N'Tích phân của hàm số y = 8x + 9 trên đoạn [0; 4] bằng:',N'41',N'109',N'100',N'164',N'C',N'Toán',N'Nguyên hàm 4x² + 9x, thay x = 4 được 100.',N'HSA-TH02',N'TN',1,N''),
(N'Số cách chọn 4 bạn từ một nhóm 12 bạn là:',N'220',N'11880',N'495',N'715',N'C',N'Toán',N'C(12, 4) = 495.',N'HSA-TH02',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (2; 2; −2) và v = (2; −4; 0) bằng:',N'−7',N'4',N'−4',N'−2',N'C',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'HSA-TH02',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = −3 và công sai d = 5. Số hạng u14 bằng:',N'62',N'68',N'57',N'67',N'A',N'Toán',N'u14 = u1 + 13d = 62.',N'HSA-TH02',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 1 và công bội q = 3. Số hạng u6 bằng:',N'729',N'81',N'16',N'243',N'D',N'Toán',N'u6 = 1·3^5 = 243.',N'HSA-TH02',N'TN',1,N''),
(N'Cho f(x) = 1x³ + 6x² − 8x. Giá trị f′(2) bằng:',N'44',N'36',N'28',N'4',N'C',N'Toán',N'f′(x) = 3x² + 12x − 8.',N'HSA-TH02',N'TN',1,N''),
(N'Tích phân của hàm số y = 6x + 9 trên đoạn [0; 5] bằng:',N'195',N'120',N'39',N'129',N'B',N'Toán',N'Nguyên hàm 3x² + 9x, thay x = 5 được 120.',N'HSA-TH02',N'TN',1,N''),
(N'Số cách chọn 3 bạn từ một nhóm 7 bạn là:',N'35',N'21',N'210',N'56',N'A',N'Toán',N'C(7, 3) = 35.',N'HSA-TH02',N'TN',1,N''),
(N'Nghiệm của phương trình log cơ số 5 của (x − 3) bằng 4 là:',N'x = 23',N'x = 622',N'x = 625',N'x = 628',N'D',N'Toán',N'x − 3 = 5^4 nên x = 628.',N'HSA-TH02',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (0; −1; 3) và v = (−3; 3; 1) bằng:',N'5',N'0',N'−3',N'2',N'B',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'HSA-TH02',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² − 7x + 6 = 0. Giá trị x1² + x2² bằng:',N'49',N'37',N'61',N'38',N'B',N'Toán',N'S = 7, P = 6; S² − 2P = 37.',N'HSA-TH02',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = 2 và công sai d = 4. Số hạng u23 bằng:',N'95',N'86',N'94',N'90',N'D',N'Toán',N'u23 = u1 + 22d = 90.',N'HSA-TH02',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 4 và công bội q = 2. Số hạng u7 bằng:',N'128',N'256',N'16',N'512',N'B',N'Toán',N'u7 = 4·2^6 = 256.',N'HSA-TH02',N'TN',1,N''),
(N'Cho f(x) = 3x³ + 4x² − 5x. Giá trị f′(1) bằng:',N'22',N'17',N'12',N'4',N'C',N'Toán',N'f′(x) = 9x² + 8x − 5.',N'HSA-TH02',N'TN',1,N''),
(N'Hộp có 3 bi đỏ và 7 bi xanh. Lấy ngẫu nhiên 2 bi. Xác suất lấy được 2 bi đỏ là:',N'1/15',N'9/100',N'3/10',N'7/15',N'A',N'Toán',N'C(3,2)/C(10,2) = 1/15.',N'HSA-TH02',N'TN',1,N''),
(N'Nghiệm của phương trình log cơ số 3 của (x − 6) bằng 2 là:',N'x = 3',N'x = 15',N'x = 9',N'x = 12',N'B',N'Toán',N'x − 6 = 3^2 nên x = 15.',N'HSA-TH02',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (4; −1; 1) và v = (3; 2; −1) bằng:',N'11',N'6',N'9',N'−9',N'C',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'HSA-TH02',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² − 2x − 15 = 0. Giá trị x1² + x2² bằng:',N'−26',N'4',N'35',N'34',N'D',N'Toán',N'S = 2, P = -15; S² − 2P = 34.',N'HSA-TH02',N'TN',1,N''),
(N'Truyện ngắn “Bến quê” là của nhà văn:',N'Kim Lân',N'Lê Minh Khuê',N'Nguyễn Khải',N'Nguyễn Minh Châu',N'D',N'Ngữ văn',N'Truyện in trong tập “Bến quê” (1985) của Nguyễn Minh Châu.',N'HSA-TH02',N'TN',1,N''),
(N'Đoạn trích “Đất Nước” (trường ca “Mặt đường khát vọng”) là của nhà thơ:',N'Nguyễn Khoa Điềm',N'Chế Lan Viên',N'Nguyễn Đình Thi',N'Tố Hữu',N'A',N'Ngữ văn',N'Trường ca “Mặt đường khát vọng” viết năm 1971.',N'HSA-TH02',N'TN',1,N''),
(N'Truyện ngắn “Rừng xà nu” là của nhà văn:',N'Nguyễn Minh Châu',N'Nguyễn Thi',N'Anh Đức',N'Nguyễn Trung Thành',N'D',N'Ngữ văn',N'Nguyễn Trung Thành (Nguyên Ngọc) viết năm 1965.',N'HSA-TH02',N'TN',1,N''),
(N'Truyện ngắn “Những đứa con trong gia đình” là của nhà văn:',N'Nguyễn Thi',N'Nguyễn Quang Sáng',N'Anh Đức',N'Nguyễn Trung Thành',N'A',N'Ngữ văn',N'Truyện về chị em Chiến và Việt của Nguyễn Thi.',N'HSA-TH02',N'TN',1,N''),
(N'“Người lái đò sông Đà” của Nguyễn Tuân thuộc thể loại:',N'Tiểu thuyết',N'Thơ',N'Tùy bút',N'Truyện ngắn',N'C',N'Ngữ văn',N'Đây là bài tùy bút trong tập “Sông Đà”.',N'HSA-TH02',N'TN',1,N''),
(N'“Hồn Trương Ba, da hàng thịt” của Lưu Quang Vũ thuộc thể loại:',N'Tùy bút',N'Kịch',N'Thơ',N'Truyện ngắn',N'B',N'Ngữ văn',N'Đây là vở kịch nổi tiếng của Lưu Quang Vũ.',N'HSA-TH02',N'TN',1,N''),
(N'Tác giả của “Bình Ngô đại cáo” là:',N'Nguyễn Trãi',N'Lý Thường Kiệt',N'Trần Quốc Tuấn',N'Nguyễn Du',N'A',N'Ngữ văn',N'“Bình Ngô đại cáo” do Nguyễn Trãi viết năm 1428 thay Lê Lợi.',N'HSA-TH02',N'TN',1,N''),
(N'Tác giả của “Hịch tướng sĩ” là:',N'Quang Trung',N'Lê Lợi',N'Nguyễn Trãi',N'Trần Quốc Tuấn',N'D',N'Ngữ văn',N'Hưng Đạo Đại Vương Trần Quốc Tuấn viết bài hịch trước cuộc kháng chiến chống Mông – Nguyên.',N'HSA-TH02',N'TN',1,N''),
(N'Truyện “Vợ chồng A Phủ” là của nhà văn:',N'Nam Cao',N'Kim Lân',N'Nguyễn Tuân',N'Tô Hoài',N'D',N'Ngữ văn',N'Truyện in trong tập “Truyện Tây Bắc” của Tô Hoài.',N'HSA-TH02',N'TN',1,N''),
(N'Truyện ngắn “Vợ nhặt” là của nhà văn:',N'Nam Cao',N'Tô Hoài',N'Nguyễn Minh Châu',N'Kim Lân',N'D',N'Ngữ văn',N'“Vợ nhặt” của Kim Lân lấy bối cảnh nạn đói năm 1945.',N'HSA-TH02',N'TN',1,N''),
(N'She has worked here ___ five years.',N'for',N'in',N'ago',N'since',N'A',N'Tiếng Anh',N'“For” + a period of time with the present perfect.',N'HSA-TH02',N'TN',1,N''),
(N'Water ___ at 100 degrees Celsius.',N'is boiling',N'boils',N'has boiled',N'boiled',N'B',N'Tiếng Anh',N'A general truth → present simple.',N'HSA-TH02',N'TN',1,N''),
(N'By the time we arrived, the film ___.',N'has started',N'is starting',N'starts',N'had started',N'D',N'Tiếng Anh',N'An action before another past action → past perfect.',N'HSA-TH02',N'TN',1,N''),
(N'I will call you when I ___ home.',N'got',N'am getting',N'get',N'will get',N'C',N'Tiếng Anh',N'Time clauses with “when” use the present simple for the future.',N'HSA-TH02',N'TN',1,N''),
(N'If it rains tomorrow, we ___ at home.',N'stay',N'would stay',N'stayed',N'will stay',N'D',N'Tiếng Anh',N'First conditional: If + present simple, will + V.',N'HSA-TH02',N'TN',1,N''),
(N'If I were you, I ___ harder.',N'will study',N'would study',N'studied',N'study',N'B',N'Tiếng Anh',N'Second conditional: If + past (were), would + V.',N'HSA-TH02',N'TN',1,N''),
(N'The letter ___ yesterday.',N'has sent',N'is sent',N'was sent',N'sent',N'C',N'Tiếng Anh',N'Passive voice, past simple: was + V3.',N'HSA-TH02',N'TN',1,N''),
(N'English ___ all over the world.',N'spoke',N'is speaking',N'is spoken',N'speaks',N'C',N'Tiếng Anh',N'Passive voice, present simple: is + V3.',N'HSA-TH02',N'TN',1,N''),
(N'He asked me where I ___.',N'lived',N'live',N'living',N'lives',N'A',N'Tiếng Anh',N'Reported question: the tense moves back (live → lived).',N'HSA-TH02',N'TN',1,N''),
(N'I''m looking forward to ___ you.',N'be seen',N'see',N'seeing',N'saw',N'C',N'Tiếng Anh',N'“Look forward to” + V-ing.',N'HSA-TH02',N'TN',1,N''),
(N'Một xe chuyển động thẳng đều với tốc độ 32 km/h trong 8 giờ. Quãng đường đi được là:',N'288 km',N'256 km',N'40 km',N'128 km',N'B',N'Vật lý',N's = v·t.',N'HSA-TH02',N'TN',1,N''),
(N'Lực 26 N tác dụng lên vật khối lượng 13 kg đứng yên trên mặt phẳng nhẵn. Gia tốc của vật là:',N'4 m/s²',N'2 m/s²',N'3 m/s²',N'13 m/s²',N'B',N'Vật lý',N'a = F/m.',N'HSA-TH02',N'TN',1,N''),
(N'Đặt hiệu điện thế 46 V vào hai đầu điện trở 23 Ω. Cường độ dòng điện là:',N'2 A',N'4 A',N'23 A',N'5 A',N'A',N'Vật lý',N'I = U/R.',N'HSA-TH02',N'TN',1,N''),
(N'Hai điện trở 17 Ω và 10 Ω mắc nối tiếp. Điện trở tương đương là:',N'170/27 Ω',N'7 Ω',N'170 Ω',N'27 Ω',N'D',N'Vật lý',N'R = R1 + R2.',N'HSA-TH02',N'TN',1,N''),
(N'Một thiết bị hoạt động ở 110 V với dòng điện 2 A. Công suất tiêu thụ là:',N'220 W',N'112 W',N'440 W',N'55 W',N'A',N'Vật lý',N'P = UI.',N'HSA-TH02',N'TN',1,N''),
(N'Số mol có trong 30 g CaCO3 (M = 100) là:',N'0,15 mol',N'0,3 mol',N'0,4 mol',N'0,6 mol',N'B',N'Hóa học',N'n = m/M.',N'HSA-TH02',N'TN',1,N''),
(N'Khối lượng của 2 mol O2 (M = 32) là:',N'16 g',N'74 g',N'64 g',N'128 g',N'C',N'Hóa học',N'm = n·M.',N'HSA-TH02',N'TN',1,N''),
(N'Hòa tan 0,15 mol chất tan thành 0,1 lít dung dịch. Nồng độ mol là:',N'0,015 M',N'1,5 M',N'0,75 M',N'3 M',N'B',N'Hóa học',N'CM = n/V.',N'HSA-TH02',N'TN',1,N''),
(N'Hòa tan 0,1 mol chất tan thành 0,2 lít dung dịch. Nồng độ mol là:',N'1 M',N'0,5 M',N'0,25 M',N'0,02 M',N'B',N'Hóa học',N'CM = n/V.',N'HSA-TH02',N'TN',1,N''),
(N'Phần trăm khối lượng của H trong H2O (M = 18) gần nhất với:',N'8,6%',N'88,9%',N'18,6%',N'11,1%',N'D',N'Hóa học',N'%H = 2·1/18·100%.',N'HSA-TH02',N'TN',1,N'');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'VACT-TH02')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'VACT-TH02', N'Đề luyện V-ACT rút gọn số 02', N'Tổng hợp', 50, N'Đề rút gọn ghép từ ngân hàng câu hỏi của nhóm để luyện tốc độ; không phải đề chính thức.', N'VACT', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'VACT-TH02')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Bài thơ “Vội vàng” là của nhà thơ:',N'Huy Cận',N'Xuân Diệu',N'Hàn Mặc Tử',N'Xuân Quỳnh',N'B',N'Ngữ văn',N'“Vội vàng” in trong tập “Thơ thơ” của Xuân Diệu.',N'VACT-TH02',N'TN',1,N''),
(N'Bài thơ “Tràng giang” là của nhà thơ:',N'Xuân Diệu',N'Thế Lữ',N'Huy Cận',N'Chế Lan Viên',N'C',N'Ngữ văn',N'“Tràng giang” in trong tập “Lửa thiêng” của Huy Cận.',N'VACT-TH02',N'TN',1,N''),
(N'Bài thơ “Đây thôn Vĩ Dạ” là của nhà thơ:',N'Lưu Trọng Lư',N'Hàn Mặc Tử',N'Nguyễn Bính',N'Huy Cận',N'B',N'Ngữ văn',N'“Đây thôn Vĩ Dạ” là bài thơ nổi tiếng của Hàn Mặc Tử.',N'VACT-TH02',N'TN',1,N''),
(N'Truyện ngắn “Chiếc thuyền ngoài xa” là của nhà văn:',N'Nguyễn Tuân',N'Nguyễn Minh Châu',N'Nguyễn Khải',N'Kim Lân',N'B',N'Ngữ văn',N'Tác phẩm tiêu biểu của Nguyễn Minh Châu thời kì đổi mới.',N'VACT-TH02',N'TN',1,N''),
(N'Tùy bút “Người lái đò sông Đà” là của nhà văn:',N'Hoàng Phủ Ngọc Tường',N'Nguyễn Minh Châu',N'Thạch Lam',N'Nguyễn Tuân',N'D',N'Ngữ văn',N'Tác phẩm in trong tập “Sông Đà” của Nguyễn Tuân.',N'VACT-TH02',N'TN',1,N''),
(N'Bút kí “Ai đã đặt tên cho dòng sông?” là của nhà văn:',N'Thạch Lam',N'Hoàng Phủ Ngọc Tường',N'Tô Hoài',N'Nguyễn Tuân',N'B',N'Ngữ văn',N'Bút kí về sông Hương của Hoàng Phủ Ngọc Tường.',N'VACT-TH02',N'TN',1,N''),
(N'Câu thơ “Mặt trời xuống biển như hòn lửa” sử dụng biện pháp tu từ:',N'Nhân hóa',N'So sánh',N'Ẩn dụ',N'Hoán dụ',N'B',N'Ngữ văn',N'Có từ so sánh “như”.',N'VACT-TH02',N'TN',1,N''),
(N'Trong câu “Áo chàm đưa buổi phân li”, cụm từ “áo chàm” là biện pháp:',N'So sánh',N'Nhân hóa',N'Nói quá',N'Hoán dụ',N'D',N'Ngữ văn',N'“Áo chàm” chỉ người dân Việt Bắc (lấy trang phục để gọi người).',N'VACT-TH02',N'TN',1,N''),
(N'Câu ca dao “Trâu ơi, ta bảo trâu này” sử dụng biện pháp tu từ:',N'Liệt kê',N'Hoán dụ',N'So sánh',N'Nhân hóa',N'D',N'Ngữ văn',N'Trò chuyện với con trâu như với người.',N'VACT-TH02',N'TN',1,N''),
(N'Trong câu ca dao “Thuyền về có nhớ bến chăng / Bến thì một dạ khăng khăng đợi thuyền”, hình ảnh “thuyền”, “bến” là:',N'Ẩn dụ',N'Hoán dụ',N'So sánh',N'Điệp ngữ',N'A',N'Ngữ văn',N'“Thuyền” chỉ người con trai, “bến” chỉ người con gái dựa trên nét tương đồng.',N'VACT-TH02',N'TN',1,N''),
(N'She is afraid ___ dogs.',N'of',N'with',N'from',N'about',N'A',N'Tiếng Anh',N'Collocation: afraid of.',N'VACT-TH02',N'TN',1,N''),
(N'He apologized ___ being late.',N'of',N'to',N'with',N'for',N'D',N'Tiếng Anh',N'Collocation: apologize for something.',N'VACT-TH02',N'TN',1,N''),
(N'The comparative form of “good” is ___.',N'more good',N'best',N'gooder',N'better',N'D',N'Tiếng Anh',N'Irregular: good – better – best.',N'VACT-TH02',N'TN',1,N''),
(N'The superlative form of “big” is ___.',N'the most big',N'bigger',N'the bigest',N'the biggest',N'D',N'Tiếng Anh',N'Double the final consonant: big → the biggest.',N'VACT-TH02',N'TN',1,N''),
(N'She is ___ than her sister. (TALL)',N'taller',N'the tallest',N'tallest',N'more tall',N'A',N'Tiếng Anh',N'Comparative with “than”: taller.',N'VACT-TH02',N'TN',1,N''),
(N'This is the most ___ film I have ever seen.',N'interesting',N'interestingly',N'interest',N'interested',N'A',N'Tiếng Anh',N'“-ing” adjectives describe things that cause the feeling.',N'VACT-TH02',N'TN',1,N''),
(N'I am very ___ in history.',N'interesting',N'interested',N'interestingly',N'interest',N'B',N'Tiếng Anh',N'“-ed” adjectives describe how a person feels.',N'VACT-TH02',N'TN',1,N''),
(N'He suggested ___ to the beach.',N'go',N'going',N'to go',N'went',N'B',N'Tiếng Anh',N'“Suggest” + V-ing.',N'VACT-TH02',N'TN',1,N''),
(N'She decided ___ abroad.',N'to study',N'studying',N'study',N'studied',N'A',N'Tiếng Anh',N'“Decide” + to V.',N'VACT-TH02',N'TN',1,N''),
(N'He has lived in Hanoi ___ 2015.',N'from',N'since',N'in',N'for',N'B',N'Tiếng Anh',N'“Since” + a point in time with the present perfect.',N'VACT-TH02',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = 12 và công sai d = 2. Số hạng u27 bằng:',N'64',N'62',N'67',N'66',N'A',N'Toán',N'u27 = u1 + 26d = 64.',N'VACT-TH02',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 5 và công bội q = 3. Số hạng u4 bằng:',N'405',N'14',N'135',N'45',N'C',N'Toán',N'u4 = 5·3^3 = 135.',N'VACT-TH02',N'TN',1,N''),
(N'Cho f(x) = 4x³ + 6x² − 5x. Giá trị f′(2) bằng:',N'67',N'43',N'72',N'77',N'A',N'Toán',N'f′(x) = 12x² + 12x − 5.',N'VACT-TH02',N'TN',1,N''),
(N'Nghiệm của phương trình log cơ số 5 của (x − 1) bằng 2 là:',N'x = 26',N'x = 11',N'x = 24',N'x = 25',N'A',N'Toán',N'x − 1 = 5^2 nên x = 26.',N'VACT-TH02',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (3; 4; −1) và v = (−4; 2; 4) bằng:',N'−11',N'−8',N'8',N'−6',N'B',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'VACT-TH02',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² + 6x + 8 = 0. Giá trị x1² + x2² bằng:',N'36',N'20',N'21',N'52',N'B',N'Toán',N'S = -6, P = 8; S² − 2P = 20.',N'VACT-TH02',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = 6 và công sai d = 2. Số hạng u28 bằng:',N'62',N'63',N'58',N'60',N'D',N'Toán',N'u28 = u1 + 27d = 60.',N'VACT-TH02',N'TN',1,N''),
(N'Cho f(x) = 1x³ + 3x² − 1x. Giá trị f′(2) bằng:',N'23',N'24',N'25',N'11',N'A',N'Toán',N'f′(x) = 3x² + 6x − 1.',N'VACT-TH02',N'TN',1,N''),
(N'Tích phân của hàm số y = 2x + 2 trên đoạn [0; 2] bằng:',N'8',N'6',N'12',N'10',N'A',N'Toán',N'Nguyên hàm 1x² + 2x, thay x = 2 được 8.',N'VACT-TH02',N'TN',1,N''),
(N'Nghiệm của phương trình 3^(x + 1) = 81 là:',N'x = 3',N'x = 5',N'x = 2',N'x = 4',N'A',N'Toán',N'x + 1 = 4.',N'VACT-TH02',N'TN',1,N''),
(N'Vì sao muối ăn có thể phân tán trong nước khi được khuấy tan?',N'Các cực điện tích một phần của phân tử nước tương tác với ion của muối',N'Nước chuyển mọi ion thành chất không phân cực',N'Nước phá hủy hạt nhân của ion natri và chloride',N'Nước không tạo tương tác với các chất mang điện',N'A',N'Sinh học',N'Đáp án A theo hướng dẫn chấm của đề kiểm tra giữa học kì I Sinh học 10, mã đề 01 (câu 7).',N'VACT-TH02',N'TN',1,N''),
(N'Đơn phân tạo nên chuỗi polypeptide là gì?',N'Nucleotide',N'Monosaccharide',N'Acid béo',N'Amino acid',N'D',N'Sinh học',N'Đáp án D theo hướng dẫn chấm của đề kiểm tra giữa học kì I Sinh học 10, mã đề 01 (câu 8).',N'VACT-TH02',N'TN',1,N''),
(N'Phân tử nào tham gia chủ yếu vào cấu tạo thành tế bào thực vật?',N'Glycogen',N'Cellulose',N'Triglyceride',N'Tinh bột',N'B',N'Sinh học',N'Đáp án B theo hướng dẫn chấm của đề kiểm tra giữa học kì I Sinh học 10, mã đề 01 (câu 9).',N'VACT-TH02',N'TN',1,N''),
(N'Hai chất đều được cấu tạo từ các đơn vị glucose nhưng có chức năng chính khác nhau ở thực vật là',N'tinh bột dự trữ năng lượng và cellulose tạo cấu trúc thành tế bào',N'cellulose dự trữ năng lượng và tinh bột cấu tạo màng sinh chất',N'glycogen tạo thành tế bào và cellulose mang thông tin di truyền',N'tinh bột và cellulose đều là enzyme xúc tác',N'A',N'Sinh học',N'Đáp án A theo hướng dẫn chấm của đề kiểm tra giữa học kì I Sinh học 10, mã đề 01 (câu 10).',N'VACT-TH02',N'TN',1,N''),
(N'Xe tăng Quân giải phóng tiến vào Dinh Độc Lập, chính quyền Sài Gòn đầu hàng vào ngày:',N'30/4/1975',N'1/5/1975',N'2/9/1975',N'26/4/1975',N'A',N'Lịch sử',N'Trưa 30/4/1975, miền Nam hoàn toàn giải phóng.',N'VACT-TH02',N'TN',1,N''),
(N'Nước ta mang tên Cộng hòa xã hội chủ nghĩa Việt Nam từ năm:',N'1945',N'1976',N'1975',N'1986',N'B',N'Lịch sử',N'Quốc hội khóa VI (7/1976) quyết định đổi tên nước.',N'VACT-TH02',N'TN',1,N''),
(N'Nhà nước đầu tiên của người Việt là:',N'Âu Lạc',N'Văn Lang',N'Đại Việt',N'Đại Cồ Việt',N'B',N'Lịch sử',N'Nhà nước Văn Lang do các vua Hùng đứng đầu.',N'VACT-TH02',N'TN',1,N''),
(N'Tuyến đường sắt dài nhất nước ta là:',N'Hà Nội – Hải Phòng',N'Đường sắt Thống Nhất (Hà Nội – TP. Hồ Chí Minh)',N'Hà Nội – Lào Cai',N'Hà Nội – Lạng Sơn',N'B',N'Địa lý',N'Đường sắt Thống Nhất dài khoảng 1726 km.',N'VACT-TH02',N'TN',1,N''),
(N'Cảng hàng không quốc tế đang được xây dựng ở tỉnh Đồng Nai là:',N'Cam Ranh',N'Nội Bài',N'Long Thành',N'Tân Sơn Nhất',N'C',N'Địa lý',N'Dự án Cảng hàng không quốc tế Long Thành tại Đồng Nai.',N'VACT-TH02',N'TN',1,N''),
(N'Đường bờ biển nước ta (từ Móng Cái đến Hà Tiên) dài khoảng:',N'4550 km',N'3260 km',N'1650 km',N'2360 km',N'B',N'Địa lý',N'Đường bờ biển Việt Nam dài khoảng 3260 km, không tính các đảo.',N'VACT-TH02',N'TN',1,N'');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'TSA-TH01')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'TSA-TH01', N'Đề luyện tư duy Toán và Khoa học số 01', N'Tổng hợp', 60, N'Đề rút gọn ghép từ ngân hàng câu hỏi của nhóm để luyện tốc độ; không phải đề chính thức.', N'TSA', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'TSA-TH01')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Cấp số cộng (un) có u1 = −5 và công sai d = 5. Số hạng u24 bằng:',N'115',N'105',N'110',N'116',N'C',N'Toán',N'u24 = u1 + 23d = 110.',N'TSA-TH01',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 1 và công bội q = 2. Số hạng u7 bằng:',N'32',N'13',N'64',N'128',N'C',N'Toán',N'u7 = 1·2^6 = 64.',N'TSA-TH01',N'TN',1,N''),
(N'Cho f(x) = 3x³ + 4x² − 1x. Giá trị f′(3) bằng:',N'80',N'106',N'105',N'104',N'D',N'Toán',N'f′(x) = 9x² + 8x − 1.',N'TSA-TH01',N'TN',1,N''),
(N'Tích phân của hàm số y = 6x + 1 trên đoạn [0; 5] bằng:',N'31',N'155',N'80',N'81',N'C',N'Toán',N'Nguyên hàm 3x² + 1x, thay x = 5 được 80.',N'TSA-TH01',N'TN',1,N''),
(N'Nghiệm của phương trình log cơ số 5 của (x − 7) bằng 2 là:',N'x = 32',N'x = 18',N'x = 25',N'x = 17',N'A',N'Toán',N'x − 7 = 5^2 nên x = 32.',N'TSA-TH01',N'TN',1,N''),
(N'Nghiệm của phương trình 2^(x + 3) = 64 là:',N'x = 6',N'x = 3',N'x = 2',N'x = 9',N'B',N'Toán',N'x + 3 = 6.',N'TSA-TH01',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (−4; 1; 4) và v = (−1; 2; 3) bằng:',N'20',N'−18',N'18',N'15',N'C',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'TSA-TH01',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = −4 và công sai d = 3. Số hạng u22 bằng:',N'63',N'62',N'56',N'59',N'D',N'Toán',N'u22 = u1 + 21d = 59.',N'TSA-TH01',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 2 và công bội q = 3. Số hạng u5 bằng:',N'54',N'486',N'14',N'162',N'D',N'Toán',N'u5 = 2·3^4 = 162.',N'TSA-TH01',N'TN',1,N''),
(N'Cho f(x) = 4x³ + 4x² − 8x. Giá trị f′(1) bằng:',N'28',N'4',N'20',N'12',N'D',N'Toán',N'f′(x) = 12x² + 8x − 8.',N'TSA-TH01',N'TN',1,N''),
(N'Số cách chọn 2 bạn từ một nhóm 10 bạn là:',N'90',N'45',N'55',N'10',N'B',N'Toán',N'C(10, 2) = 45.',N'TSA-TH01',N'TN',1,N''),
(N'Nghiệm của phương trình log cơ số 5 của (x − 1) bằng 4 là:',N'x = 624',N'x = 625',N'x = 21',N'x = 626',N'D',N'Toán',N'x − 1 = 5^4 nên x = 626.',N'TSA-TH01',N'TN',1,N''),
(N'Nghiệm của phương trình 5^(x + 2) = 15625 là:',N'x = 3',N'x = 8',N'x = 4',N'x = 6',N'C',N'Toán',N'x + 2 = 6.',N'TSA-TH01',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (3; 4; −4) và v = (−1; −1; −4) bằng:',N'6',N'11',N'−9',N'9',N'D',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'TSA-TH01',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² − 2x − 8 = 0. Giá trị x1² + x2² bằng:',N'20',N'−12',N'4',N'21',N'A',N'Toán',N'S = 2, P = -8; S² − 2P = 20.',N'TSA-TH01',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = 3 và công sai d = 7. Số hạng u14 bằng:',N'87',N'102',N'101',N'94',N'D',N'Toán',N'u14 = u1 + 13d = 94.',N'TSA-TH01',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 1 và công bội q = 2. Số hạng u6 bằng:',N'16',N'64',N'32',N'11',N'C',N'Toán',N'u6 = 1·2^5 = 32.',N'TSA-TH01',N'TN',1,N''),
(N'Cho f(x) = 1x³ + 5x² − 2x. Giá trị f′(1) bằng:',N'13',N'11',N'1',N'15',N'B',N'Toán',N'f′(x) = 3x² + 10x − 2.',N'TSA-TH01',N'TN',1,N''),
(N'Nghiệm của phương trình 2^(x + 1) = 8 là:',N'x = 1',N'x = 3',N'x = 4',N'x = 2',N'D',N'Toán',N'x + 1 = 3.',N'TSA-TH01',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (−4; 1; 1) và v = (−1; −3; −4) bằng:',N'−6',N'−3',N'−1',N'3',N'B',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'TSA-TH01',N'TN',1,N''),
(N'Một xe chuyển động thẳng đều với tốc độ 22 km/h trong 5 giờ. Quãng đường đi được là:',N'27 km',N'55 km',N'132 km',N'110 km',N'D',N'Vật lý',N's = v·t.',N'TSA-TH01',N'TN',1,N''),
(N'Lực 85 N tác dụng lên vật khối lượng 17 kg đứng yên trên mặt phẳng nhẵn. Gia tốc của vật là:',N'6 m/s²',N'5 m/s²',N'10 m/s²',N'17 m/s²',N'B',N'Vật lý',N'a = F/m.',N'TSA-TH01',N'TN',1,N''),
(N'Vật khối lượng 4 kg chuyển động với tốc độ 3 m/s có động năng:',N'12 J',N'18 J',N'9 J',N'36 J',N'B',N'Vật lý',N'Wđ = mv²/2.',N'TSA-TH01',N'TN',1,N''),
(N'Hai điện trở 9 Ω và 9 Ω mắc nối tiếp. Điện trở tương đương là:',N'81 Ω',N'9/2 Ω',N'1 Ω',N'18 Ω',N'D',N'Vật lý',N'R = R1 + R2.',N'TSA-TH01',N'TN',1,N''),
(N'Sóng có tần số 40 Hz, bước sóng 0,5 m truyền với tốc độ:',N'40,5 m/s',N'20 m/s',N'80 m/s',N'40 m/s',N'B',N'Vật lý',N'v = λf.',N'TSA-TH01',N'TN',1,N''),
(N'Động lượng của vật 12 kg đang chuyển động 4 m/s có độ lớn:',N'96 kg·m/s',N'48 kg·m/s',N'192 kg·m/s',N'16 kg·m/s',N'B',N'Vật lý',N'p = mv.',N'TSA-TH01',N'TN',1,N''),
(N'Lực 32 N cùng hướng chuyển động làm vật đi được 9 m. Công của lực là:',N'41 J',N'288 J',N'16 J',N'144 J',N'B',N'Vật lý',N'A = F·s.',N'TSA-TH01',N'TN',1,N''),
(N'Một xe chuyển động thẳng đều với tốc độ 48 km/h trong 4 giờ. Quãng đường đi được là:',N'192 km',N'240 km',N'96 km',N'52 km',N'A',N'Vật lý',N's = v·t.',N'TSA-TH01',N'TN',1,N''),
(N'Lực 90 N tác dụng lên vật khối lượng 15 kg đứng yên trên mặt phẳng nhẵn. Gia tốc của vật là:',N'6 m/s²',N'7 m/s²',N'15 m/s²',N'12 m/s²',N'A',N'Vật lý',N'a = F/m.',N'TSA-TH01',N'TN',1,N''),
(N'Vật khối lượng 6 kg chuyển động với tốc độ 4 m/s có động năng:',N'96 J',N'12 J',N'24 J',N'48 J',N'D',N'Vật lý',N'Wđ = mv²/2.',N'TSA-TH01',N'TN',1,N''),
(N'Số mol có trong 5,4 g Al (M = 27) là:',N'0,3 mol',N'0,4 mol',N'0,2 mol',N'0,1 mol',N'C',N'Hóa học',N'n = m/M.',N'TSA-TH01',N'TN',1,N''),
(N'Khối lượng của 0,2 mol Zn (M = 65) là:',N'13 g',N'325 g',N'23 g',N'26 g',N'A',N'Hóa học',N'm = n·M.',N'TSA-TH01',N'TN',1,N''),
(N'Thể tích của 3 mol khí ở điều kiện chuẩn (24,79 L/mol) là:',N'67,2 L',N'74,37 L',N'9,263 L',N'148,74 L',N'B',N'Hóa học',N'V = n·24,79.',N'TSA-TH01',N'TN',1,N''),
(N'Pha loãng 100 mL dung dịch 1 M thành 500 mL. Nồng độ mới là:',N'5 M',N'0,167 M',N'0,2 M',N'0,5 M',N'C',N'Hóa học',N'C1V1 = C2V2.',N'TSA-TH01',N'TN',1,N''),
(N'Số mol có trong 1,8 g H2O (M = 18) là:',N'0,1 mol',N'0,2 mol',N'0,05 mol',N'1 mol',N'A',N'Hóa học',N'n = m/M.',N'TSA-TH01',N'TN',1,N''),
(N'Khối lượng của 0,4 mol Fe (M = 56) là:',N'140 g',N'44,8 g',N'32,4 g',N'22,4 g',N'D',N'Hóa học',N'm = n·M.',N'TSA-TH01',N'TN',1,N''),
(N'Hòa tan 0,75 mol chất tan thành 0,5 lít dung dịch. Nồng độ mol là:',N'1,5 M',N'0,75 M',N'3 M',N'0,375 M',N'A',N'Hóa học',N'CM = n/V.',N'TSA-TH01',N'TN',1,N''),
(N'Pha loãng 200 mL dung dịch 1 M thành 800 mL. Nồng độ mới là:',N'0,6 M',N'0,2 M',N'4 M',N'0,25 M',N'D',N'Hóa học',N'C1V1 = C2V2.',N'TSA-TH01',N'TN',1,N''),
(N'Số mol có trong 6,4 g O2 (M = 32) là:',N'0,3 mol',N'0,4 mol',N'0,2 mol',N'0,1 mol',N'C',N'Hóa học',N'n = m/M.',N'TSA-TH01',N'TN',1,N''),
(N'Khối lượng của 2 mol NaCl (M = 58,5) là:',N'127 g',N'117 g',N'234 g',N'29,25 g',N'B',N'Hóa học',N'm = n·M.',N'TSA-TH01',N'TN',1,N'');
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'TSA-TH02')
    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)
    VALUES (N'TSA-TH02', N'Đề luyện tư duy Toán và Khoa học số 02', N'Tổng hợp', 60, N'Đề rút gọn ghép từ ngân hàng câu hỏi của nhóm để luyện tốc độ; không phải đề chính thức.', N'TSA', 0);
IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'TSA-TH02')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Cấp số cộng (un) có u1 = 2 và công sai d = 5. Số hạng u18 bằng:',N'92',N'87',N'93',N'82',N'B',N'Toán',N'u18 = u1 + 17d = 87.',N'TSA-TH02',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 3 và công bội q = 2. Số hạng u7 bằng:',N'15',N'384',N'96',N'192',N'D',N'Toán',N'u7 = 3·2^6 = 192.',N'TSA-TH02',N'TN',1,N''),
(N'Cho f(x) = 4x³ + 4x² − 7x. Giá trị f′(2) bằng:',N'41',N'71',N'64',N'57',N'D',N'Toán',N'f′(x) = 12x² + 8x − 7.',N'TSA-TH02',N'TN',1,N''),
(N'Tích phân của hàm số y = 4x + 8 trên đoạn [0; 2] bằng:',N'24',N'16',N'32',N'22',N'A',N'Toán',N'Nguyên hàm 2x² + 8x, thay x = 2 được 24.',N'TSA-TH02',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (−2; 1; 1) và v = (2; −1; −4) bằng:',N'9',N'−9',N'−7',N'−12',N'B',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'TSA-TH02',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = 8 và công sai d = 3. Số hạng u25 bằng:',N'77',N'84',N'83',N'80',N'D',N'Toán',N'u25 = u1 + 24d = 80.',N'TSA-TH02',N'TN',1,N''),
(N'Cấp số nhân (un) có u1 = 2 và công bội q = 2. Số hạng u7 bằng:',N'256',N'14',N'128',N'64',N'C',N'Toán',N'u7 = 2·2^6 = 128.',N'TSA-TH02',N'TN',1,N''),
(N'Cho f(x) = 2x³ + 5x² − 3x. Giá trị f′(2) bằng:',N'47',N'21',N'44',N'41',N'D',N'Toán',N'f′(x) = 6x² + 10x − 3.',N'TSA-TH02',N'TN',1,N''),
(N'Tích phân của hàm số y = 2x + 6 trên đoạn [0; 4] bằng:',N'46',N'56',N'40',N'14',N'C',N'Toán',N'Nguyên hàm 1x² + 6x, thay x = 4 được 40.',N'TSA-TH02',N'TN',1,N''),
(N'Số cách chọn 2 bạn từ một nhóm 12 bạn là:',N'12',N'66',N'132',N'78',N'B',N'Toán',N'C(12, 2) = 66.',N'TSA-TH02',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (3; 3; 0) và v = (−4; −2; 4) bằng:',N'−21',N'−18',N'18',N'−16',N'B',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'TSA-TH02',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² + 3x − 10 = 0. Giá trị x1² + x2² bằng:',N'29',N'−11',N'30',N'9',N'A',N'Toán',N'S = -3, P = -10; S² − 2P = 29.',N'TSA-TH02',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = −2 và công sai d = 3. Số hạng u17 bằng:',N'43',N'50',N'49',N'46',N'D',N'Toán',N'u17 = u1 + 16d = 46.',N'TSA-TH02',N'TN',1,N''),
(N'Cho f(x) = 1x³ + 6x² − 2x. Giá trị f′(1) bằng:',N'17',N'1',N'13',N'15',N'C',N'Toán',N'f′(x) = 3x² + 12x − 2.',N'TSA-TH02',N'TN',1,N''),
(N'Tích phân của hàm số y = 2x + 8 trên đoạn [0; 5] bằng:',N'65',N'18',N'90',N'73',N'A',N'Toán',N'Nguyên hàm 1x² + 8x, thay x = 5 được 65.',N'TSA-TH02',N'TN',1,N''),
(N'Số cách chọn 3 bạn từ một nhóm 10 bạn là:',N'720',N'45',N'165',N'120',N'D',N'Toán',N'C(10, 3) = 120.',N'TSA-TH02',N'TN',1,N''),
(N'Nghiệm của phương trình log cơ số 5 của (x − 8) bằng 2 là:',N'x = 18',N'x = 33',N'x = 17',N'x = 25',N'B',N'Toán',N'x − 8 = 5^2 nên x = 33.',N'TSA-TH02',N'TN',1,N''),
(N'Trong không gian Oxyz, tích vô hướng của u = (0; −3; 0) và v = (2; −1; 0) bằng:',N'5',N'−3',N'0',N'3',N'D',N'Toán',N'Nhân từng tọa độ tương ứng rồi cộng.',N'TSA-TH02',N'TN',1,N''),
(N'Gọi x1, x2 là hai nghiệm của phương trình x² + 7x + 6 = 0. Giá trị x1² + x2² bằng:',N'49',N'61',N'37',N'38',N'C',N'Toán',N'S = -7, P = 6; S² − 2P = 37.',N'TSA-TH02',N'TN',1,N''),
(N'Cấp số cộng (un) có u1 = 2 và công sai d = 2. Số hạng u13 bằng:',N'26',N'28',N'24',N'29',N'A',N'Toán',N'u13 = u1 + 12d = 26.',N'TSA-TH02',N'TN',1,N''),
(N'Một xe chuyển động thẳng đều với tốc độ 32 km/h trong 6 giờ. Quãng đường đi được là:',N'96 km',N'192 km',N'224 km',N'38 km',N'B',N'Vật lý',N's = v·t.',N'TSA-TH02',N'TN',1,N''),
(N'Lực 39 N tác dụng lên vật khối lượng 13 kg đứng yên trên mặt phẳng nhẵn. Gia tốc của vật là:',N'4 m/s²',N'3 m/s²',N'6 m/s²',N'13 m/s²',N'B',N'Vật lý',N'a = F/m.',N'TSA-TH02',N'TN',1,N''),
(N'Vật khối lượng 10 kg chuyển động với tốc độ 5 m/s có động năng:',N'250 J',N'50 J',N'62 J',N'125 J',N'D',N'Vật lý',N'Wđ = mv²/2.',N'TSA-TH02',N'TN',1,N''),
(N'Đặt hiệu điện thế 48 V vào hai đầu điện trở 24 Ω. Cường độ dòng điện là:',N'2 A',N'4 A',N'24 A',N'5 A',N'A',N'Vật lý',N'I = U/R.',N'TSA-TH02',N'TN',1,N''),
(N'Hai điện trở 19 Ω và 2 Ω mắc nối tiếp. Điện trở tương đương là:',N'38/21 Ω',N'38 Ω',N'17 Ω',N'21 Ω',N'D',N'Vật lý',N'R = R1 + R2.',N'TSA-TH02',N'TN',1,N''),
(N'Sóng có tần số 50 Hz, bước sóng 3 m truyền với tốc độ:',N'150 m/s',N'53 m/s',N'300 m/s',N'16,667 m/s',N'A',N'Vật lý',N'v = λf.',N'TSA-TH02',N'TN',1,N''),
(N'Động lượng của vật 4 kg đang chuyển động 9 m/s có độ lớn:',N'72 kg·m/s',N'13 kg·m/s',N'36 kg·m/s',N'324 kg·m/s',N'C',N'Vật lý',N'p = mv.',N'TSA-TH02',N'TN',1,N''),
(N'Lực 72 N cùng hướng chuyển động làm vật đi được 5 m. Công của lực là:',N'77 J',N'36 J',N'360 J',N'180 J',N'C',N'Vật lý',N'A = F·s.',N'TSA-TH02',N'TN',1,N''),
(N'Một xe chuyển động thẳng đều với tốc độ 38 km/h trong 4 giờ. Quãng đường đi được là:',N'190 km',N'152 km',N'76 km',N'42 km',N'B',N'Vật lý',N's = v·t.',N'TSA-TH02',N'TN',1,N''),
(N'Lực 21 N tác dụng lên vật khối lượng 7 kg đứng yên trên mặt phẳng nhẵn. Gia tốc của vật là:',N'7 m/s²',N'4 m/s²',N'3 m/s²',N'6 m/s²',N'C',N'Vật lý',N'a = F/m.',N'TSA-TH02',N'TN',1,N''),
(N'Số mol có trong 16 g Cu (M = 64) là:',N'0,125 mol',N'0,25 mol',N'0,35 mol',N'0,5 mol',N'B',N'Hóa học',N'n = m/M.',N'TSA-TH02',N'TN',1,N''),
(N'Hòa tan 0,4 mol chất tan thành 2 lít dung dịch. Nồng độ mol là:',N'0,1 M',N'0,8 M',N'0,4 M',N'0,2 M',N'D',N'Hóa học',N'CM = n/V.',N'TSA-TH02',N'TN',1,N''),
(N'Pha loãng 100 mL dung dịch 1 M thành 200 mL. Nồng độ mới là:',N'0,8 M',N'2 M',N'0,5 M',N'0,333 M',N'C',N'Hóa học',N'C1V1 = C2V2.',N'TSA-TH02',N'TN',1,N''),
(N'Số mol có trong 5,6 g Fe (M = 56) là:',N'1 mol',N'0,2 mol',N'0,05 mol',N'0,1 mol',N'D',N'Hóa học',N'n = m/M.',N'TSA-TH02',N'TN',1,N''),
(N'Khối lượng của 0,5 mol KOH (M = 56) là:',N'28 g',N'38 g',N'112 g',N'56 g',N'A',N'Hóa học',N'm = n·M.',N'TSA-TH02',N'TN',1,N''),
(N'Thể tích của 0,2 mol khí ở điều kiện chuẩn (24,79 L/mol) là:',N'9,916 L',N'4,958 L',N'124,95 L',N'4,48 L',N'B',N'Hóa học',N'V = n·24,79.',N'TSA-TH02',N'TN',1,N''),
(N'Số mol có trong 5,6 g KOH (M = 56) là:',N'0,2 mol',N'0,05 mol',N'0,1 mol',N'1 mol',N'C',N'Hóa học',N'n = m/M.',N'TSA-TH02',N'TN',1,N''),
(N'Hòa tan 0,3 mol chất tan thành 0,2 lít dung dịch. Nồng độ mol là:',N'1,5 M',N'0,06 M',N'3 M',N'0,75 M',N'A',N'Hóa học',N'CM = n/V.',N'TSA-TH02',N'TN',1,N''),
(N'Pha loãng 150 mL dung dịch 4 M thành 600 mL. Nồng độ mới là:',N'0,8 M',N'3,6 M',N'1 M',N'16 M',N'C',N'Hóa học',N'C1V1 = C2V2.',N'TSA-TH02',N'TN',1,N''),
(N'Số mol có trong 14,625 g NaCl (M = 58,5) là:',N'0,35 mol',N'0,25 mol',N'0,125 mol',N'0,5 mol',N'B',N'Hóa học',N'n = m/M.',N'TSA-TH02',N'TN',1,N'');
GO
IF EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'TOAN-CD20')
   AND NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'TOAN-CD20' AND Content = N'Giải phương trình 2^(x+1) = 16. Trình bày lời giải.')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Giải phương trình 2^(x+1) = 16. Trình bày lời giải.',N'',N'',N'',N'',N'',N'Toán',N'16 = 2⁴ nên x + 1 = 4, suy ra x = 3.',N'TOAN-CD20',N'TL',1,N'0.5|Đưa về cùng cơ số 2^4|2^4;2⁴
0.5|Kết luận x = 3|x=3');
GO
IF EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'TOAN-CD20')
   AND NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'TOAN-CD20' AND Content = N'Một hình chữ nhật có chu vi 20 cm. Tìm kích thước để diện tích lớn nhất. Trình bày lời giải.')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Một hình chữ nhật có chu vi 20 cm. Tìm kích thước để diện tích lớn nhất. Trình bày lời giải.',N'',N'',N'',N'',N'',N'Toán',N'S = x(10 − x) lớn nhất khi x = 5: hình vuông cạnh 5 cm, diện tích 25 cm².',N'TOAN-CD20',N'TL',1,N'0.5|Lập hàm diện tích S = x(10 − x)|x(10-x);10x-x
0.5|Kết luận hình vuông cạnh 5 cm|x=5;cạnh5');
GO
UPDATE dbo.Exams SET DurationMinutes = 45 WHERE ExamCode = N'TOAN-CD20' AND DurationMinutes = 25;
GO
IF EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'NGUVAN-CD20')
   AND NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'NGUVAN-CD20' AND Content = N'Viết đoạn văn khoảng 150 chữ nêu suy nghĩ về việc sử dụng điện thoại thông minh trong học tập.')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Viết đoạn văn khoảng 150 chữ nêu suy nghĩ về việc sử dụng điện thoại thông minh trong học tập.',N'',N'',N'',N'',N'',N'Ngữ văn',N'Điện thoại giúp tra cứu, học trực tuyến nhưng dễ gây xao nhãng; cần đặt giờ và mục đích sử dụng rõ ràng.',N'NGUVAN-CD20',N'TL',1,N'0.5|Nêu lợi ích|tra cứu;lợi ích;tiện
0.5|Nêu tác hại và cách dùng hợp lí|xao nhãng;mất tập trung;tác hại;hợp lí');
GO
IF EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'NGUVAN-CD20')
   AND NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'NGUVAN-CD20' AND Content = N'Theo em, vì sao biết lắng nghe là một phẩm chất cần thiết? Trả lời trong 5–7 câu.')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Theo em, vì sao biết lắng nghe là một phẩm chất cần thiết? Trả lời trong 5–7 câu.',N'',N'',N'',N'',N'',N'Ngữ văn',N'Lắng nghe giúp thấu hiểu, giảm hiểu lầm và học được điều mới từ người khác.',N'NGUVAN-CD20',N'TL',1,N'0.5|Lắng nghe giúp thấu hiểu người khác|hiểu;thấu hiểu;đồng cảm
0.5|Giúp bản thân học hỏi|học hỏi;học được;tiến bộ');
GO
UPDATE dbo.Exams SET DurationMinutes = 45 WHERE ExamCode = N'NGUVAN-CD20' AND DurationMinutes = 25;
GO
IF EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'TIENGANH-CD20')
   AND NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'TIENGANH-CD20' AND Content = N'Write 3–4 sentences about your plan for university.')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Write 3–4 sentences about your plan for university.',N'',N'',N'',N'',N'',N'Tiếng Anh',N'Sample: I am going to apply to a university of technology. I want to study computer science because I enjoy programming.',N'TIENGANH-CD20',N'TL',1,N'0.5|Uses a future form|will;going to;plan to;want to;hope to
0.5|Mentions university or major|university;major;study');
GO
IF EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'TIENGANH-CD20')
   AND NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'TIENGANH-CD20' AND Content = N'Rewrite and explain: ''They built this school in 1990.'' Change it into the passive voice and say how you did it.')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Rewrite and explain: ''They built this school in 1990.'' Change it into the passive voice and say how you did it.',N'',N'',N'',N'',N'',N'Tiếng Anh',N'This school was built in 1990. Passive: object becomes subject + was/were + past participle.',N'TIENGANH-CD20',N'TL',1,N'0.75|Correct passive sentence|was built
0.25|Keeps the time|1990');
GO
UPDATE dbo.Exams SET DurationMinutes = 45 WHERE ExamCode = N'TIENGANH-CD20' AND DurationMinutes = 25;
GO
IF EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'VATLY-CD20')
   AND NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'VATLY-CD20' AND Content = N'Một vật khối lượng 2 kg rơi tự do từ độ cao 20 m. Tính thế năng ban đầu và vận tốc khi chạm đất (g = 10 m/s²).')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Một vật khối lượng 2 kg rơi tự do từ độ cao 20 m. Tính thế năng ban đầu và vận tốc khi chạm đất (g = 10 m/s²).',N'',N'',N'',N'',N'',N'Vật lý',N'Wt = mgh = 400 J; v = √(2gh) = 20 m/s.',N'VATLY-CD20',N'TL',1,N'0.5|Thế năng 400 J|400
0.5|Vận tốc 20 m/s|20m/s;v=20');
GO
IF EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'VATLY-CD20')
   AND NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'VATLY-CD20' AND Content = N'Giải thích vì sao đường dây tải điện đi xa dùng điện áp rất cao.')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Giải thích vì sao đường dây tải điện đi xa dùng điện áp rất cao.',N'',N'',N'',N'',N'',N'Vật lý',N'Cùng công suất truyền, tăng U thì I giảm nên hao phí I²R giảm mạnh.',N'VATLY-CD20',N'TL',1,N'0.5|Giảm công suất hao phí trên dây|hao phí
0.5|Vì tăng U làm dòng I giảm (hao phí tỉ lệ I²R)|giảm dòng;cường độ;i²r;i^2');
GO
UPDATE dbo.Exams SET DurationMinutes = 45 WHERE ExamCode = N'VATLY-CD20' AND DurationMinutes = 25;
GO
IF EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'HOAHOC-CD20')
   AND NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'HOAHOC-CD20' AND Content = N'Phân biệt hai dung dịch HCl và NaOH bằng phương pháp hóa học.')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Phân biệt hai dung dịch HCl và NaOH bằng phương pháp hóa học.',N'',N'',N'',N'',N'',N'Hóa học',N'Quỳ tím hóa đỏ với HCl, hóa xanh với NaOH.',N'HOAHOC-CD20',N'TL',1,N'0.5|Dùng quỳ tím hoặc chất chỉ thị|quỳ;phenolphthalein
0.5|Nêu đúng hiện tượng đổi màu|đỏ;xanh;hồng');
GO
IF EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'HOAHOC-CD20')
   AND NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'HOAHOC-CD20' AND Content = N'Viết phương trình phản ứng khi cho CaCO3 tác dụng với dung dịch HCl và nêu hiện tượng.')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Viết phương trình phản ứng khi cho CaCO3 tác dụng với dung dịch HCl và nêu hiện tượng.',N'',N'',N'',N'',N'',N'Hóa học',N'CaCO3 + 2HCl → CaCl2 + CO2↑ + H2O; chất rắn tan, có sủi bọt khí.',N'HOAHOC-CD20',N'TL',1,N'0.5|Phương trình tạo CaCl2, CO2, H2O|cacl2
0.5|Hiện tượng sủi bọt khí|sủi bọt;bọt khí;khí thoát');
GO
UPDATE dbo.Exams SET DurationMinutes = 45 WHERE ExamCode = N'HOAHOC-CD20' AND DurationMinutes = 25;
GO
IF EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'SINH10-NHANBIET-20C')
   AND NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'SINH10-NHANBIET-20C' AND Content = N'Nêu sự khác nhau cơ bản giữa tế bào thực vật và tế bào động vật.')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Nêu sự khác nhau cơ bản giữa tế bào thực vật và tế bào động vật.',N'',N'',N'',N'',N'',N'Sinh học',N'Tế bào thực vật có thành cellulose, lục lạp, không bào trung tâm lớn.',N'SINH10-NHANBIET-20C',N'TL',1,N'0.5|Thành cellulose|thành;cellulose;xenlulo
0.5|Lục lạp hoặc không bào lớn|lục lạp;không bào');
GO
IF EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'SINH10-NHANBIET-20C')
   AND NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'SINH10-NHANBIET-20C' AND Content = N'Vì sao khi bón quá nhiều phân hóa học cây có thể bị héo?')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Vì sao khi bón quá nhiều phân hóa học cây có thể bị héo?',N'',N'',N'',N'',N'',N'Sinh học',N'Nồng độ chất tan trong đất cao hơn trong tế bào rễ nên rễ không hút được nước, thậm chí mất nước.',N'SINH10-NHANBIET-20C',N'TL',1,N'0.5|Môi trường đất trở nên ưu trương|ưu trương;nồng độ
0.5|Cây mất nước do thẩm thấu|thẩm thấu;mất nước;không hút được');
GO
UPDATE dbo.Exams SET DurationMinutes = 45 WHERE ExamCode = N'SINH10-NHANBIET-20C' AND DurationMinutes = 25;
GO
IF EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'DIALY-CD20')
   AND NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'DIALY-CD20' AND Content = N'Vì sao đồng bằng sông Cửu Long là vùng sản xuất lúa lớn nhất nước ta?')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Vì sao đồng bằng sông Cửu Long là vùng sản xuất lúa lớn nhất nước ta?',N'',N'',N'',N'',N'',N'Địa lý',N'Diện tích đất phù sa lớn, khí hậu cận xích đạo, nguồn nước dồi dào, người dân nhiều kinh nghiệm.',N'DIALY-CD20',N'TL',1,N'0.5|Đất phù sa, diện tích rộng|phù sa;diện tích
0.5|Khí hậu, nguồn nước thuận lợi|khí hậu;nước;sông ngòi');
GO
IF EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'DIALY-CD20')
   AND NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'DIALY-CD20' AND Content = N'Nêu một hậu quả của biến đổi khí hậu ở Việt Nam và cách ứng phó.')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Nêu một hậu quả của biến đổi khí hậu ở Việt Nam và cách ứng phó.',N'',N'',N'',N'',N'',N'Địa lý',N'Nước biển dâng gây xâm nhập mặn; ứng phó bằng đê, rừng ngập mặn, đổi giống cây trồng.',N'DIALY-CD20',N'TL',1,N'0.5|Hậu quả: nước biển dâng, xâm nhập mặn, bão lũ|nước biển dâng;xâm nhập mặn;lũ;hạn
0.5|Cách ứng phó|trồng rừng;đê;chuyển đổi;ứng phó;giảm phát thải');
GO
UPDATE dbo.Exams SET DurationMinutes = 45 WHERE ExamCode = N'DIALY-CD20' AND DurationMinutes = 25;
GO
IF EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'LICHSU-CD20')
   AND NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'LICHSU-CD20' AND Content = N'Nêu hoàn cảnh ra đời của Đảng Cộng sản Việt Nam năm 1930.')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Nêu hoàn cảnh ra đời của Đảng Cộng sản Việt Nam năm 1930.',N'',N'',N'',N'',N'',N'Lịch sử',N'Năm 1929 xuất hiện ba tổ chức cộng sản; đầu năm 1930 Nguyễn Ái Quốc chủ trì hội nghị hợp nhất.',N'LICHSU-CD20',N'TL',1,N'0.5|Ba tổ chức cộng sản ra đời năm 1929|ba tổ chức;1929
0.5|Nguyễn Ái Quốc chủ trì hợp nhất|nguyễn ái quốc;hợp nhất');
GO
IF EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = N'LICHSU-CD20')
   AND NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = N'LICHSU-CD20' AND Content = N'Ngày 30/4/1975 có ý nghĩa gì đối với dân tộc Việt Nam?')
INSERT INTO dbo.Questions (Content, OptionA, OptionB, OptionC, OptionD, CorrectAnswer, SubjectCategory, Explanation, ExamCode, QuestionType, Points, KeyPoints) VALUES
(N'Ngày 30/4/1975 có ý nghĩa gì đối với dân tộc Việt Nam?',N'',N'',N'',N'',N'',N'Lịch sử',N'Kết thúc cuộc kháng chiến chống Mỹ, giải phóng miền Nam, thống nhất đất nước.',N'LICHSU-CD20',N'TL',1,N'0.5|Giải phóng miền Nam|giải phóng miền nam;giải phóng
0.5|Thống nhất đất nước|thống nhất');
GO
UPDATE dbo.Exams SET DurationMinutes = 45 WHERE ExamCode = N'LICHSU-CD20' AND DurationMinutes = 25;
GO
UPDATE dbo.Exams SET Title = N'Đề luyện Toán số 01' WHERE ExamCode = N'TOAN-DE01' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Toán số 02' WHERE ExamCode = N'TOAN-DE02' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Toán số 03' WHERE ExamCode = N'TOAN-DE03' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề tổng ôn Toán (20 câu + tự luận)' WHERE ExamCode = N'TOAN-CD20' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Ngữ văn số 01' WHERE ExamCode = N'NGUVAN-DE01' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Ngữ văn số 02' WHERE ExamCode = N'NGUVAN-DE02' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Ngữ văn số 03' WHERE ExamCode = N'NGUVAN-DE03' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề tổng ôn Ngữ văn (20 câu + tự luận)' WHERE ExamCode = N'NGUVAN-CD20' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Tiếng Anh số 01' WHERE ExamCode = N'TIENGANH-DE01' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Tiếng Anh số 02' WHERE ExamCode = N'TIENGANH-DE02' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Tiếng Anh số 03' WHERE ExamCode = N'TIENGANH-DE03' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề tổng ôn Tiếng Anh (20 câu + tự luận)' WHERE ExamCode = N'TIENGANH-CD20' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Vật lý số 01' WHERE ExamCode = N'VATLY-DE01' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Vật lý số 02' WHERE ExamCode = N'VATLY-DE02' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Vật lý số 03' WHERE ExamCode = N'VATLY-DE03' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề tổng ôn Vật lý (20 câu + tự luận)' WHERE ExamCode = N'VATLY-CD20' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Hóa học số 01' WHERE ExamCode = N'HOAHOC-DE01' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Hóa học số 02' WHERE ExamCode = N'HOAHOC-DE02' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Hóa học số 03' WHERE ExamCode = N'HOAHOC-DE03' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề tổng ôn Hóa học (20 câu + tự luận)' WHERE ExamCode = N'HOAHOC-CD20' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Sinh học số 01' WHERE ExamCode = N'SINH10-GK1-MD01' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Sinh học số 01' WHERE ExamCode = N'SINH10-GK1-DE01' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Sinh học số 02' WHERE ExamCode = N'SINH10-GK1-MD02' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Sinh học số 02' WHERE ExamCode = N'SINH10-GK1-DE02' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Sinh học số 03' WHERE ExamCode = N'SINH10-GK1-MD03' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Sinh học số 03' WHERE ExamCode = N'SINH10-GK1-DE03' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề tổng ôn Sinh học (20 câu + tự luận)' WHERE ExamCode = N'SINH10-NHANBIET-20C' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Địa lý số 01' WHERE ExamCode = N'DIALY-DE01' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Địa lý số 02' WHERE ExamCode = N'DIALY-DE02' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Địa lý số 03' WHERE ExamCode = N'DIALY-DE03' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề tổng ôn Địa lý (20 câu + tự luận)' WHERE ExamCode = N'DIALY-CD20' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Lịch sử số 01' WHERE ExamCode = N'LICHSU-DE01' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Lịch sử số 02' WHERE ExamCode = N'LICHSU-DE02' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề luyện Lịch sử số 03' WHERE ExamCode = N'LICHSU-DE03' AND Title = ExamCode;
UPDATE dbo.Exams SET Title = N'Đề tổng ôn Lịch sử (20 câu + tự luận)' WHERE ExamCode = N'LICHSU-CD20' AND Title = ExamCode;
GO
SELECT ExamType, COUNT(*) AS SoBoDe FROM dbo.Exams GROUP BY ExamType;
SELECT QuestionType, COUNT(*) AS SoCau FROM dbo.Questions GROUP BY QuestionType;
GO
