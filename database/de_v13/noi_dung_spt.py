# -*- coding: utf-8 -*-
"""Câu đúng/sai, trả lời ngắn, tự luận (và phần đọc hiểu Ngữ văn) của 8 đề mẫu theo cấu trúc SPT.

Nhóm 40 tự biên soạn để minh họa các dạng câu; CHƯA được giáo viên bộ môn thẩm định.
Cấu trúc số câu môn Toán đối chiếu với đề tham khảo SPT của Trường ĐHSP Hà Nội.
Mỗi câu đúng/sai: (đề dẫn, [4 ý], đáp án 'ĐSĐS', lời giải).
Mỗi câu trả lời ngắn: (câu hỏi, đáp án, lời giải).
Mỗi câu tự luận: (câu hỏi, [(điểm, ý cần có, 'từ khóa 1;từ khóa 2')], lời giải tham khảo).
"""

DUNG_SAI = {
    "Toán": [
        ("Cho hàm số y = x³ − 3x + 2.",
         ["Đạo hàm của hàm số là y' = 3x² − 3.", "Hàm số đồng biến trên khoảng (−1; 1).",
          "Giá trị cực đại của hàm số bằng 4.", "Phương trình y = 0 có ba nghiệm phân biệt."],
         "ĐSĐS", "y' = 3x² − 3 âm trên (−1; 1) nên hàm số nghịch biến ở đó; y(−1) = 4; y = (x − 1)²(x + 2) chỉ có hai nghiệm phân biệt."),
        ("Trong không gian Oxyz, cho hai điểm A(1; 2; −1) và B(3; 0; 1).",
         ["Vectơ AB có tọa độ (2; −2; 2).", "Trung điểm của đoạn AB là M(2; 1; 0).",
          "Độ dài đoạn AB bằng 12.", "Mặt phẳng trung trực của AB có phương trình x − y + z − 1 = 0."],
         "ĐĐSĐ", "AB = √(4 + 4 + 4) = 2√3. Mặt phẳng trung trực qua M, nhận (1; −1; 1) làm vectơ pháp tuyến."),
    ],
    "Vật lý": [
        ("Một vật dao động điều hòa theo phương trình x = 4cos(2πt) (cm), t tính bằng giây.",
         ["Biên độ dao động là 4 cm.", "Chu kì dao động là 2 s.", "Tốc độ cực đại của vật là 8π cm/s.",
          "Tại t = 0 vật đang ở vị trí cân bằng."],
         "ĐSĐS", "T = 2π/ω = 1 s; vmax = ωA = 8π cm/s; tại t = 0 thì x = 4 cm (vị trí biên)."),
        ("Hai điện trở R1 = 6 Ω và R2 = 3 Ω mắc song song vào hiệu điện thế không đổi 6 V.",
         ["Điện trở tương đương của đoạn mạch là 2 Ω.", "Hiệu điện thế trên mỗi điện trở đều bằng 6 V.",
          "Cường độ dòng điện mạch chính là 2 A.", "Công suất tiêu thụ của cả đoạn mạch là 18 W."],
         "ĐĐSĐ", "Rtđ = 6·3/9 = 2 Ω; I = 6/2 = 3 A; P = U·I = 18 W."),
        ("Một vật được thả rơi tự do từ độ cao 45 m. Lấy g = 10 m/s², bỏ qua sức cản không khí.",
         ["Thời gian rơi là 3 s.", "Vận tốc của vật ngay trước khi chạm đất là 30 m/s.",
          "Quãng đường vật rơi trong giây đầu tiên là 10 m.", "Gia tốc của vật tăng dần trong khi rơi."],
         "ĐĐSS", "t = √(2h/g) = 3 s; v = gt = 30 m/s; giây đầu rơi 5 m; gia tốc không đổi bằng g."),
    ],
    "Hóa học": [
        ("Xét nguyên tử sodium (natri) có số hiệu nguyên tử Z = 11.",
         ["Nguyên tử có 11 proton.", "Cấu hình electron là 1s² 2s² 2p⁶ 3s¹.", "Sodium thuộc nhóm IIA.",
          "Sodium có xu hướng nhận thêm 1 electron khi tạo liên kết."],
         "ĐĐSS", "Có 1 electron lớp ngoài cùng nên thuộc nhóm IA và có xu hướng nhường 1 electron."),
        ("Xét phản ứng: Fe + 2HCl → FeCl2 + H2.",
         ["Fe là chất khử.", "Ion H⁺ đóng vai trò chất oxi hóa.", "Sản phẩm là muối sắt(III).",
          "Cứ 1 mol Fe phản ứng thì thu được 1 mol H2."],
         "ĐĐSĐ", "Fe bị oxi hóa lên +2, H⁺ bị khử thành H2; muối tạo thành là sắt(II) chloride."),
    ],
    "Sinh học": [
        ("Nói về tế bào nhân sơ:",
         ["Chưa có nhân hoàn chỉnh.", "Có ti thể để hô hấp.", "Có ribosome.", "Thường lớn hơn tế bào nhân thực."],
         "ĐSĐS", "Tế bào nhân sơ không có bào quan có màng như ti thể và có kích thước nhỏ hơn tế bào nhân thực."),
        ("Nói về phân tử DNA:",
         ["Được cấu tạo từ các nucleotide A, T, G, C.", "A liên kết với T bằng 2 liên kết hydrogen.",
          "G liên kết với C bằng 2 liên kết hydrogen.", "Nhân đôi theo nguyên tắc bổ sung và bán bảo tồn."],
         "ĐĐSĐ", "Cặp G – C liên kết với nhau bằng 3 liên kết hydrogen."),
        ("Nói về quang hợp ở thực vật:",
         ["Diễn ra trong lục lạp.", "Pha sáng diễn ra ở chất nền (stroma).", "O2 thải ra có nguồn gốc từ nước.",
          "Pha tối không cần sản phẩm của pha sáng."],
         "ĐSĐS", "Pha sáng diễn ra trên màng thylakoid; pha tối dùng ATP và NADPH do pha sáng tạo ra."),
    ],
    "Lịch sử": [
        ("Nói về Cách mạng tháng Tám năm 1945 ở Việt Nam:",
         ["Giành thắng lợi trong tháng 8 năm 1945.",
          "Dẫn tới sự ra đời của nước Việt Nam Dân chủ Cộng hòa ngày 2/9/1945.",
          "Diễn ra khi phát xít Nhật chưa đầu hàng Đồng minh.", "Lật đổ chế độ phong kiến ở Việt Nam."],
         "ĐĐSĐ", "Tổng khởi nghĩa nổ ra sau khi Nhật tuyên bố đầu hàng Đồng minh (giữa tháng 8/1945)."),
        ("Nói về chiến dịch Điện Biên Phủ năm 1954:",
         ["Kết thúc thắng lợi ngày 7/5/1954.", "Đại tướng Võ Nguyên Giáp là Tư lệnh chiến dịch.",
          "Địa bàn chiến dịch thuộc tỉnh Lạng Sơn.", "Góp phần quyết định vào việc kí Hiệp định Genève."],
         "ĐĐSĐ", "Điện Biên Phủ nằm ở vùng Tây Bắc, nay thuộc tỉnh Điện Biên."),
    ],
    "Địa lý": [
        ("Nói về vị trí địa lí của Việt Nam:",
         ["Nằm ở rìa phía đông bán đảo Đông Dương.", "Phần đất liền nằm trong vùng nội chí tuyến bán cầu Bắc.",
          "Không tiếp giáp biển.", "Phần lớn lãnh thổ thuộc múi giờ số 7."],
         "ĐĐSĐ", "Việt Nam có đường bờ biển dài, tiếp giáp Biển Đông."),
        ("Nói về khí hậu Việt Nam:",
         ["Mang tính chất nhiệt đới ẩm gió mùa.", "Gió mùa Đông Bắc ảnh hưởng mạnh nhất ở Nam Bộ.",
          "Lượng mưa trung bình năm lớn.", "Tổng số giờ nắng thấp hơn các nước vùng ôn đới."],
         "ĐSĐS", "Gió mùa Đông Bắc ảnh hưởng mạnh nhất ở miền Bắc; nước ta nhận lượng nhiệt, nắng dồi dào."),
        ("Nói về dân cư Việt Nam:",
         ["Có 54 dân tộc cùng sinh sống.", "Dân cư phân bố đồng đều giữa đồng bằng và miền núi.",
          "Đồng bằng sông Hồng có mật độ dân số cao.", "Tỉ lệ dân thành thị đang giảm dần."],
         "ĐSĐS", "Dân cư tập trung đông ở đồng bằng; tỉ lệ dân thành thị có xu hướng tăng."),
    ],
}

TRA_LOI_NGAN = {
    "Toán": [
        ("Một cấp số cộng có u1 = 3 và công sai d = 4. Tính u10.", "39", "u10 = u1 + 9d = 3 + 36 = 39."),
        ("Có bao nhiêu cách chọn 3 học sinh từ một nhóm 10 học sinh?", "120", "C(10, 3) = 120."),
        ("Tính tích phân của hàm số f(x) = 3x² + 1 trên đoạn [0; 2].", "10", "Nguyên hàm x³ + x; giá trị 8 + 2 = 10."),
        ("Gieo một con xúc xắc cân đối hai lần. Tính xác suất để tổng số chấm bằng 7 (làm tròn 2 chữ số thập phân).",
         "0,17", "Có 6 kết quả thuận lợi trên 36: 1/6 ≈ 0,17."),
    ],
    "Vật lý": [
        ("Sóng có tần số 50 Hz và bước sóng 0,4 m. Tốc độ truyền sóng bằng bao nhiêu m/s?", "20", "v = λf = 20 m/s."),
        ("Một vật khối lượng 2 kg chuyển động với tốc độ 3 m/s. Động năng của vật bằng bao nhiêu J?", "9", "Wđ = mv²/2 = 9 J."),
        ("Dòng điện xoay chiều i = 2√2cos(100πt) (A). Cường độ hiệu dụng bằng bao nhiêu ampe?", "2", "I = I0/√2 = 2 A."),
        ("Một khối khí lí tưởng ở 1 atm, thể tích 6 lít được nén đẳng nhiệt còn 2 lít. Áp suất lúc sau bằng bao nhiêu atm?",
         "3", "p1V1 = p2V2 nên p2 = 3 atm."),
    ],
    "Hóa học": [
        ("Có bao nhiêu mol trong 11,2 g sắt (Fe = 56)?", "0,2", "n = 11,2/56 = 0,2 mol."),
        ("Dung dịch HCl 0,01 M có pH bằng bao nhiêu?", "2", "pH = −log(0,01) = 2."),
        ("Khối lượng mol của CaCO3 bằng bao nhiêu g/mol? (Ca = 40, C = 12, O = 16)", "100", "40 + 12 + 48 = 100."),
        ("Đốt cháy hoàn toàn 0,1 mol CH4 thu được bao nhiêu lít CO2 ở điều kiện chuẩn (24,79 L/mol)? Làm tròn 2 chữ số.",
         "2,48", "nCO2 = 0,1 mol, V = 2,479 L ≈ 2,48 L."),
    ],
    "Sinh học": [
        ("Một gene có tổng 3000 nucleotide, trong đó A = 600. Số nucleotide loại G là bao nhiêu?", "900", "G = (3000 − 2·600)/2 = 900."),
        ("Một tế bào nguyên phân liên tiếp 4 lần tạo ra bao nhiêu tế bào con?", "16", "2⁴ = 16."),
        ("Ở người 2n = 46. Mỗi giao tử bình thường có bao nhiêu nhiễm sắc thể?", "23", "Giao tử mang bộ đơn bội n = 23."),
        ("Một đoạn DNA dài 5100 Å có bao nhiêu cặp nucleotide?", "1500", "5100 / 3,4 = 1500 cặp."),
    ],
    "Địa lý": [
        ("Một địa phương có 200 000 người, diện tích 500 km². Mật độ dân số là bao nhiêu người/km²?", "400", "200 000 / 500 = 400."),
        ("Nơi có nhiệt độ trung bình tháng cao nhất 29°C và thấp nhất 17°C thì biên độ nhiệt năm là bao nhiêu °C?", "12", "29 − 17 = 12."),
        ("Tỉ suất sinh 15‰, tỉ suất tử 6‰. Tỉ lệ gia tăng dân số tự nhiên là bao nhiêu %?", "0,9", "(15 − 6)‰ = 9‰ = 0,9%."),
        ("Trên bản đồ tỉ lệ 1 : 1 000 000, khoảng cách 5 cm ứng với bao nhiêu km ngoài thực địa?", "50", "5 cm × 1 000 000 = 5 000 000 cm = 50 km."),
    ],
    "Tiếng Anh": [
        ("Write the correct form of the word in brackets: She sings very ______. (BEAUTIFUL)", "beautifully",
         "Cần trạng từ bổ nghĩa cho động từ sings."),
        ("Write the correct form of the word in brackets: He is the ______ student in my class. (TALL)", "tallest",
         "So sánh nhất sau mạo từ the."),
        ("Write the correct form of the verb in brackets: I look forward to ______ you soon. (SEE)", "seeing",
         "look forward to + V-ing."),
        ("Write the correct form of the verb in brackets: If I ______ rich, I would travel around the world. (BE)",
         "were;was", "Câu điều kiện loại 2."),
    ],
}

TU_LUAN = {
    "Toán": [
        ("Giải bất phương trình log₂(x − 1) ≤ 3. Trình bày lời giải.",
         [(0.25, "Điều kiện x > 1", "x>1"), (0.5, "Biến đổi thành x − 1 ≤ 8", "x-1≤8;x≤9;x-1<=8;x<=9"),
          (0.25, "Kết luận tập nghiệm (1; 9]", "(1;9];1<x≤9;1<x<=9")],
         "Điều kiện x > 1. Vì cơ số 2 > 1 nên x − 1 ≤ 2³ = 8, suy ra x ≤ 9. Tập nghiệm S = (1; 9]."),
        ("Tìm giá trị nhỏ nhất của hàm số y = x² − 4x + 5 trên đoạn [0; 3]. Trình bày lời giải.",
         [(0.25, "Tính đạo hàm y' = 2x − 4", "2x-4"), (0.25, "Nghiệm x = 2 thuộc đoạn", "x=2"),
          (0.25, "Tính y(2) = 1", "y(2)=1"), (0.25, "Kết luận giá trị nhỏ nhất bằng 1", "nhỏnhấtbằng1;nhỏnhấtlà1;min=1;miny=1;gtnnbằng1;gtnnlà1")],
         "y' = 2x − 4 = 0 khi x = 2. y(0) = 5, y(2) = 1, y(3) = 2. Giá trị nhỏ nhất bằng 1."),
        ("Gửi 100 triệu đồng vào ngân hàng với lãi suất 6%/năm theo thể thức lãi kép. Sau ít nhất bao nhiêu năm thì có hơn 150 triệu đồng? Trình bày lời giải.",
         [(0.5, "Lập bất phương trình 100·1,06ⁿ > 150", "1,06^n;1,06ⁿ"), (0.25, "Giải được n > 6,96", "6,96"),
          (0.25, "Kết luận cần 7 năm", "7năm;n=7")],
         "100·1,06ⁿ > 150 ⇔ 1,06ⁿ > 1,5 ⇔ n > log₁,₀₆(1,5) ≈ 6,96. Cần ít nhất 7 năm."),
    ],
    "Vật lý": [
        ("Ô tô khối lượng 1000 kg tăng tốc đều từ trạng thái đứng yên đến 20 m/s trong 10 s trên đường thẳng. Bỏ qua ma sát, tính gia tốc và lực kéo.",
         [(1.0, "Gia tốc a = 2 m/s²", "a=2;2m/s"), (1.0, "Lực kéo F = ma = 2000 N", "2000n;f=2000")],
         "a = Δv/Δt = 2 m/s²; F = ma = 2000 N."),
        ("Giải thích vì sao khi xe buýt phanh gấp, hành khách bị ngả người về phía trước.",
         [(1.0, "Nêu được quán tính", "quán tính"), (0.5, "Người đang chuyển động cùng xe", "chuyển động;vận tốc"),
          (0.5, "Xe dừng đột ngột, người còn giữ chuyển động", "tiếp tục;giữ;chưa kịp")],
         "Do quán tính: người đang chuyển động cùng xe, khi xe giảm tốc đột ngột phần thân trên còn giữ vận tốc cũ nên ngả về trước."),
    ],
    "Hóa học": [
        ("Cho 6,5 g Zn (Zn = 65) tác dụng hết với dung dịch HCl dư. Viết phương trình phản ứng và tính thể tích H2 thu được ở điều kiện chuẩn.",
         [(0.25, "Viết đúng phương trình tạo ZnCl2", "zncl2"), (0.25, "Số mol Zn = 0,1 mol", "0,1mol;=0,1"),
          (0.5, "Thể tích H2 = 2,479 lít", "2,479;2,48")],
         "Zn + 2HCl → ZnCl2 + H2. nZn = 0,1 mol = nH2. V = 0,1 · 24,79 = 2,479 L."),
    ],
    "Sinh học": [
        ("Phân biệt kết quả của nguyên phân và giảm phân (số tế bào con và bộ nhiễm sắc thể) từ một tế bào 2n.",
         [(0.25, "Nguyên phân tạo 2 tế bào con", "2tếbào;haitếbào"), (0.25, "Tế bào con của nguyên phân có bộ 2n", "2n;lưỡngbội"),
          (0.25, "Giảm phân tạo 4 tế bào con", "4tếbào;bốntếbào"), (0.25, "Tế bào con của giảm phân có bộ n", "đơnbội;bộn;tếbàon;(n)")],
         "Nguyên phân: 2 tế bào con, mỗi tế bào 2n. Giảm phân: 4 tế bào con, mỗi tế bào n."),
        ("Vì sao nước có vai trò quan trọng đối với tế bào?",
         [(0.5, "Là dung môi hòa tan nhiều chất", "dung môi"), (0.25, "Là môi trường cho phản ứng", "phản ứng"),
          (0.25, "Góp phần điều hòa nhiệt độ", "nhiệt")],
         "Nước là dung môi, là môi trường và nguyên liệu của các phản ứng sinh hóa, giúp điều hòa nhiệt độ."),
        ("Nêu vai trò của enzyme trong chuyển hóa vật chất.",
         [(0.5, "Xúc tác, làm tăng tốc độ phản ứng", "xúc tác;tăng tốc"),
          (0.5, "Làm giảm năng lượng hoạt hóa", "năng lượng hoạt hóa")],
         "Enzyme là chất xúc tác sinh học, làm giảm năng lượng hoạt hóa nên tăng tốc độ phản ứng và không bị tiêu hao."),
    ],
    "Lịch sử": [
        ("Phân tích ý nghĩa lịch sử của Cách mạng tháng Tám năm 1945.",
         [(0.75, "Giành độc lập cho dân tộc", "độc lập"), (0.75, "Lật đổ ách thực dân, phát xít và chế độ phong kiến", "phong kiến;thực dân"),
          (0.75, "Ra đời nhà nước dân chủ, nhân dân làm chủ", "dân chủ cộng hòa;làm chủ"),
          (0.75, "Cổ vũ phong trào giải phóng dân tộc trên thế giới", "giải phóng dân tộc;thế giới")],
         "Phá bỏ ách thực dân – phát xít và chế độ phong kiến, đem lại độc lập, lập nước Việt Nam Dân chủ Cộng hòa, cổ vũ phong trào giải phóng dân tộc."),
    ],
    "Địa lý": [
        ("Nêu những thuận lợi của biển đối với phát triển kinh tế Việt Nam.",
         [(0.5, "Khai thác và nuôi trồng thủy sản", "thủy sản;hải sản;đánh bắt"), (0.5, "Du lịch biển đảo", "du lịch"),
          (0.5, "Giao thông vận tải biển, cảng", "cảng;giao thông;vận tải"), (0.5, "Khoáng sản: dầu khí, muối", "dầu;khí đốt;muối")],
         "Biển cho nguồn lợi thủy sản, du lịch, giao thông hàng hải và khoáng sản (dầu khí, muối, cát)."),
    ],
    "Tiếng Anh": [
        ("Write a paragraph of about 80–100 words about the benefits of reading books.",
         [(0.5, "Mentions knowledge", "knowledge"), (0.5, "Mentions vocabulary or language", "vocabulary;language;words"),
          (0.5, "Mentions relaxation or reducing stress", "relax;stress;entertain"),
          (0.5, "Mentions imagination or concentration", "imagination;focus;concentrat;creativ")],
         "Gợi ý: reading widens knowledge, improves vocabulary, helps readers relax and trains imagination and concentration."),
    ],
    "Ngữ văn": [
        ("Viết đoạn văn khoảng 200 chữ bàn về ý nghĩa của sự kiên trì trong học tập.",
         [(0.75, "Giải thích thế nào là kiên trì", "kiên trì là;bền bỉ"), (0.75, "Nêu ý nghĩa: giúp vượt khó khăn", "vượt qua;khó khăn"),
          (0.75, "Có dẫn chứng", "ví dụ;chẳng hạn;tấm gương"), (0.75, "Rút ra bài học cho bản thân", "bài học;bản thân")],
         "Kiên trì là bền bỉ theo đuổi mục tiêu; giúp người học vượt khó, tiến bộ; cần dẫn chứng và liên hệ bản thân."),
        ("Phân tích hình tượng người lính trong bài thơ “Đồng chí” của Chính Hữu.",
         [(1.0, "Xuất thân từ nông dân nghèo", "nông dân;nước mặn;đất cày;quê"),
          (1.0, "Cùng chia sẻ gian khổ, thiếu thốn", "gian khổ;sốt rét;thiếu thốn;chia sẻ"),
          (1.0, "Tình đồng chí, đồng đội gắn bó", "đồng chí;đồng đội"),
          (1.0, "Hình ảnh đầu súng trăng treo", "đầu súng trăng treo")],
         "Người lính xuất thân nông dân, chung lí tưởng, chia sẻ gian lao, gắn bó trong tình đồng chí; kết bài bằng hình ảnh giàu chất thơ."),
    ],
}

DOAN_DOC = ("Tự học không có nghĩa là học một mình. Đó là khi người học tự đặt câu hỏi, tự tìm câu trả lời và tự kiểm tra "
            "xem mình đã hiểu đến đâu. Một bạn học sinh có thể nghe giảng rất chăm chú nhưng nếu không bao giờ tự giải lại "
            "bài, kiến thức ấy sớm muộn cũng phai đi. Ngược lại, người biết tự học thường coi mỗi lỗi sai như một tấm biển "
            "chỉ đường: sai ở đâu thì quay lại đó. Thầy cô và bạn bè vẫn cần thiết, bởi họ giúp ta nhìn ra điều mình chưa "
            "thấy. Nhưng bước đi cuối cùng, bước biến điều được nghe thành điều của mình, thì không ai đi thay được.")

DOC_HIEU = [
    ("Phương thức biểu đạt chính của đoạn trích là gì?", ["Tự sự", "Nghị luận", "Miêu tả", "Biểu cảm"], "B",
     "Đoạn trích bàn luận, nêu ý kiến về tự học."),
    ("Theo đoạn trích, tự học là:", ["Học một mình, không cần ai", "Chỉ nghe giảng chăm chú",
     "Tự đặt câu hỏi, tìm câu trả lời và tự kiểm tra", "Làm thật nhiều bài tập"], "C", "Ý được nêu ở câu thứ hai."),
    ("Người biết tự học coi lỗi sai như:", ["Một thất bại", "Một tấm biển chỉ đường", "Một điều phải giấu đi", "Một gánh nặng"], "B",
     "Câu: coi mỗi lỗi sai như một tấm biển chỉ đường."),
    ("Biện pháp tu từ trong cụm “coi mỗi lỗi sai như một tấm biển chỉ đường” là:", ["Nhân hóa", "Hoán dụ", "Nói quá", "So sánh"], "D",
     "Có từ so sánh “như”."),
    ("Theo tác giả, thầy cô và bạn bè có vai trò gì?", ["Giúp ta nhìn ra điều mình chưa thấy", "Học thay cho ta",
     "Không còn cần thiết", "Chỉ để kiểm tra điểm số"], "A", "Ý ở gần cuối đoạn."),
    ("“Bước đi cuối cùng” được nói tới là:", ["Bước vào phòng thi", "Biến điều được nghe thành điều của mình",
     "Ghi chép đầy đủ", "Hỏi lại thầy cô"], "B", "Được giải thích ngay trong câu cuối."),
    ("Từ “phai” trong “kiến thức ấy sớm muộn cũng phai đi” có nghĩa gần nhất là:", ["Nhạt, mất dần", "Tăng lên", "Thay đổi màu", "Lan rộng"], "A",
     "Phai: giảm dần, mất đi."),
    ("Câu đầu tiên của đoạn trích có tác dụng:", ["Kể một câu chuyện", "Tả khung cảnh lớp học",
     "Bác bỏ một cách hiểu chưa đúng để mở vấn đề", "Nêu số liệu"], "C", "Câu mở đầu phủ định cách hiểu “học một mình”."),
    ("Nhan đề phù hợp nhất cho đoạn trích là:", ["Vai trò của điểm số", "Thế nào là tự học", "Tình bạn tuổi học trò", "Nghề dạy học"], "B",
     "Toàn đoạn giải thích và bàn về tự học."),
    ("Thông điệp chính của đoạn trích là:", ["Không cần đi học trên lớp", "Phải học thuộc lòng", "Lỗi sai là điều đáng sợ",
     "Người học phải chủ động biến kiến thức thành của mình"], "D", "Nhấn mạnh sự chủ động của người học."),
]
