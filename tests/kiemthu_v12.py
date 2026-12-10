# -*- coding: utf-8 -*-
"""Kiem thu ban V12: kiem chung cac loi do ChatGPT va Gemini chi ra khi ra soat do an da duoc sua.
Nhom ca: on tap can dang nhap, phan quyen theo CSDL (token cu), luot thi co gio do may chu giu, kiem tra bai nop,
ban chup cau hoi khi xem lai, gioi han do dai du lieu, nhap de theo lo (giao dich), luat mat khau va chong do mat khau
khi doi mat khau, cap mat khau tam, anh tai len va CORS, rang buoc trong CSDL.
Can back-end chay o cong 8000: python tests/kiemthu_v12.py   (du lieu tam kt12_*, KT12-* duoc xoa o cuoi)"""
import json, sys, time, urllib.error, urllib.request
import pyodbc
from chung import B, bang_ket_qua, CS, J

sys.stdout.reconfigure(encoding="utf8")
TAG = str(int(time.time()))[-6:]
kq, ca, nhom = bang_ket_qua(66, 10)


def call(m, path, body=None, tok=None, raw=None, ctype="application/json", headers=None):
    h = {"Content-Type": ctype}
    if tok: h["Authorization"] = "Bearer " + tok
    h.update(headers or {})
    data = raw if raw is not None else (None if body is None else json.dumps(body).encode())
    r = urllib.request.Request(B + path, data=data, headers=h, method=m)
    try:
        with urllib.request.urlopen(r) as x: return x.status, x.read().decode(), dict(x.headers)
    except urllib.error.HTTPError as e: return e.code, e.read().decode(), dict(e.headers)


tk = lambda u, p: J(call("POST", "/auth/login", {"Username": u, "Password": p}))["AccessToken"]
cn = pyodbc.connect(CS, autocommit=True)
adm = tk("admin", "Admin@123")
hsu = f"kt12_{TAG}"
call("POST", "/auth/register", {"Username": hsu, "Password": "Kt12@2026", "FullName": "Kiem thu V12"})
hs = tk(hsu, "Kt12@2026")
tatca = J(call("GET", "/questions", tok=adm))
de = [q for q in tatca if q["ExamCode"] == "SINH10-GK1-MD01"]
khac = next(q for q in tatca if q["ExamCode"] == "LICHSU-DE01")
tl = lambda q, ok=True: {"questionId": q["Id"], "selectedAnswer": q["CorrectAnswer"] if ok else ("A" if q["CorrectAnswer"] != "A" else "B")}

nhom("1. ON TAP: CHI HOC SINH DA DANG NHAP, DA CHON DAP AN MOI DUOC XEM DAP AN")
ca("OT11", "POST /exam/check khong token", 401, call("POST", "/exam/check", {"questionId": de[0]["Id"], "selectedAnswer": "A"})[0])
ca("OT12", "Co token nhung khong chon dap an (do dap an)", 400, call("POST", "/exam/check", {"questionId": de[0]["Id"]}, hs)[0])
ca("OT13", "Co token, dap an ngoai A-D ('E')", 400, call("POST", "/exam/check", {"questionId": de[0]["Id"], "selectedAnswer": "E"}, hs)[0])
r = J(call("POST", "/exam/check", {"questionId": de[0]["Id"], "selectedAnswer": de[0]["CorrectAnswer"].lower()}, hs))
ca("OT14", "Co token, chon dap an chu thuong: duoc chuan hoa va cham dung", "True", r["IsCorrect"] and r["SelectedAnswer"] == de[0]["CorrectAnswer"])

nhom("2. PHAN QUYEN THEO TRANG THAI HIEN TAI TRONG CSDL (token cu)")
call("POST", "/auth/register", {"Username": f"kt12a_{TAG}", "Password": "Kt12@2026", "FullName": "Admin tam"})
aid = next(u["Id"] for u in J(call("GET", "/users", tok=adm)) if u["Username"] == f"kt12a_{TAG}")
call("PUT", f"/users/{aid}/role", {"Role": "Admin"}, adm)
tok_cu = tk(f"kt12a_{TAG}", "Kt12@2026")
ca("PQ01", "Tai khoan vua nang len Admin goi GET /users", 200, call("GET", "/users", tok=tok_cu)[0])
call("PUT", f"/users/{aid}/role", {"Role": "Student"}, adm)
ca("PQ02", "Bi ha ve Student: token cu goi GET /users bi chan ngay", 403, call("GET", "/users", tok=tok_cu)[0])
call("DELETE", f"/users/{aid}", tok=adm)
ca("PQ03", "Tai khoan da bi xoa: token cu goi /exam/history bi tu choi", 401, call("GET", "/exam/history", tok=tok_cu)[0])

nhom("3. LUOT THI CO GIO DO MAY CHU GIU (ExamSessions)")
ca("LT01", "POST /exam/start khong token", 401, call("POST", "/exam/start", {"examCode": "SINH10-GK1-MD01"})[0])
ca("LT02", "Bat dau bo de khong ton tai", 404, call("POST", "/exam/start", {"examCode": "KHONG-CO-DE"}, hs)[0])
s, b, _ = call("POST", "/exam/start", {"examCode": "SINH10-GK1-MD01"}, hs); st = json.loads(b)
ca("LT03", "Bat dau SINH10-GK1-MD01: 201, con 15 phut theo gio may chu", "201/True", f"{s}/{885 <= st['SecondsLeft'] <= 900}")
r = J(call("POST", "/exam/submit", {"answers": [tl(q) for q in de], "examCode": "SINH10-GK1-MD01", "sessionId": st["SessionId"], "durationSeconds": 99999}, hs))
ca("LT04", "Nop dung han: luu lich su, thoi gian do may chu tinh (bo qua 99999)", "True/True", f"{r['Saved']}/{0 <= r['DurationSeconds'] < 60}")
ca("LT05", "Nop lai cung mot luot thi", 409, call("POST", "/exam/submit", {"answers": [tl(de[0])], "sessionId": st["SessionId"]}, hs)[0])
ca("LT06", "Dung ma luot thi cua nguoi khac", 404, call("POST", "/exam/submit", {"answers": [tl(de[0])], "sessionId": st["SessionId"]}, adm)[0])
st2 = J(call("POST", "/exam/start", {"examCode": "SINH10-GK1-MD01"}, hs))
cn.execute("UPDATE ExamSessions SET StartedAt = DATEADD(MINUTE, -20, SYSDATETIME()), DeadlineAt = DATEADD(MINUTE, -5, SYSDATETIME()) WHERE Id = ?", st2["SessionId"])
truoc = len(J(call("GET", "/exam/history", tok=hs)))
s = call("POST", "/exam/submit", {"answers": [tl(q) for q in de], "sessionId": st2["SessionId"]}, hs)[0]
ca("LT07", "Nop sau han 5 phut (qua 30 giay an han): tu choi, khong luu", "409/0", f"{s}/{len(J(call('GET', '/exam/history', tok=hs))) - truoc}")
r = J(call("POST", "/exam/submit", {"answers": [tl(de[0])], "examCode": "SINH10-GK1-MD01"}, hs))
ca("LT08", "Co token nhung khong co luot thi: van cham diem, khong luu", "False", r["Saved"])
toan = next(q for q in tatca if q["ExamCode"] == "TOAN-DE01")
st5 = J(call("POST", "/exam/start", {"examCode": "TOAN-DE01"}, hs))
ca("LT10", "Dang thi thu de TOAN-DE01 (chua nop): goi API on tap de xem dap an", 409, call("POST", "/exam/check", {"questionId": toan["Id"], "selectedAnswer": "A"}, hs)[0])
call("POST", "/exam/submit", {"answers": [tl(toan)], "examCode": "TOAN-DE01", "sessionId": st5["SessionId"]}, hs)
ca("LT11", "Da nop bai: on tap lai de do duoc", 200, call("POST", "/exam/check", {"questionId": toan["Id"], "selectedAnswer": "A"}, hs)[0])
st3 = J(call("POST", "/exam/start", {"examCode": "SINH10-GK1-MD01"}, hs))
ca("LT09", "Luot thi bo de Sinh nhung nop cau bo de Lich su", 400, call("POST", "/exam/submit", {"answers": [tl(khac)], "sessionId": st3["SessionId"]}, hs)[0])

nhom("4. KIEM TRA BAI NOP VA BAN CHUP CAU HOI KHI XEM LAI")
ca("NB01", "Tron 1 cau that va 1 ma cau khong ton tai", 400, call("POST", "/exam/submit", {"answers": [tl(de[0]), {"questionId": 999999, "selectedAnswer": "A"}]}, hs)[0])
q0 = {"Content": "Cau goc KT12", "OptionA": "a", "OptionB": "b", "OptionC": "c", "OptionD": "d", "CorrectAnswer": "A", "SubjectCategory": "Toán", "ExamCode": f"KT12-SNAP-{TAG}"}
qid = J(call("POST", "/questions", q0, adm))["Id"]
s4 = J(call("POST", "/exam/start", {"examCode": f"KT12-SNAP-{TAG}"}, hs))
rid = J(call("POST", "/exam/submit", {"answers": [{"questionId": qid, "selectedAnswer": "A"}], "sessionId": s4["SessionId"]}, hs))["ResultId"]
call("PUT", f"/questions/{qid}", dict(q0, Content="Cau DA SUA", CorrectAnswer="B"), adm)
d = J(call("GET", f"/exam/history/{rid}", tok=hs))["Details"][0]
ca("NB02", "Admin sua cau hoi sau khi nop: xem lai van la noi dung, dap an cu", "goc/A", f"{'goc' if d['content'] == 'Cau goc KT12' else 'moi'}/{d['correctAnswer']}")
call("DELETE", f"/questions/{qid}", tok=adm)
ca("NB03", "Cau hoi bi xoa: xem lai van con noi dung da lam", "goc", "goc" if J(call("GET", f"/exam/history/{rid}", tok=hs))["Details"][0]["content"] == "Cau goc KT12" else "mat")

nhom("5. GIOI HAN DO DAI, TEN MON, NHAP DE THEO LO")
q = {"Content": "Cau KT12", "OptionA": "a", "OptionB": "b", "OptionC": "c", "OptionD": "d", "CorrectAnswer": "A", "SubjectCategory": "Toán", "ExamCode": f"KT12-{TAG}"}
ca("DL01", "Phuong an A dai 501 ky tu (cot NVARCHAR(500))", 400, call("POST", "/questions", dict(q, OptionA="x" * 501), adm)[0])
ca("DL02", "Noi dung dai 4001 ky tu", 400, call("POST", "/questions", dict(q, Content="x" * 4001), adm)[0])
ca("DL03", "Ma de dai 101 ky tu (cot NVARCHAR(100))", 400, call("POST", "/questions", dict(q, ExamCode="K" * 101), adm)[0])
ca("DL04", "Mon hoc ngoai danh sach ('Tin học')", 400, call("POST", "/questions", dict(q, SubjectCategory="Tin học"), adm)[0])
s, b, _ = call("POST", "/questions", dict(q, SubjectCategory="Khac"), adm)
ca("DL05", "Mon 'Khac' khong dau duoc chuan hoa thanh 'Khác'", "201/Khác", f"{s}/{json.loads(b)['SubjectCategory'] if s == 201 else ''}")
ca("DL06", "Dang ky ten dang nhap 101 ky tu", 400, call("POST", "/auth/register", {"Username": "u" * 101, "Password": "Kt12@2026"})[0])
dem = lambda: cn.execute("SELECT COUNT(*) FROM Questions WHERE ExamCode = ?", f"KT12-LO-{TAG}").fetchone()[0]
lo = [dict(q, Content=f"Cau lo {i}", ExamCode=f"KT12-LO-{TAG}") for i in range(3)]
s = call("POST", "/questions/bulk", lo[:2] + [dict(lo[2], CorrectAnswer="Z")], adm)[0]
ca("DL07", "Nhap lo 3 cau, cau 3 sai dap an: tu choi ca lo, khong luu cau nao", "400/0", f"{s}/{dem()}")
s, b, _ = call("POST", "/questions/bulk", lo, adm)
ca("DL08", "Nhap lo 3 cau hop le trong mot giao dich", "201/3", f"{s}/{dem()}")
ca("DL09", "Hoc sinh goi nhap lo", 403, call("POST", "/questions/bulk", lo, hs)[0])

nhom("6. LUAT MAT KHAU, CHONG DO MAT KHAU KHI DOI, CAP MAT KHAU TAM")
ca("MK01", "Dang ky mat khau 7 ky tu (Abc@123)", 400, call("POST", "/auth/register", {"Username": f"kt12m_{TAG}", "Password": "Abc@123"})[0])
ca("MK02", "Dang ky mat khau 8 ky tu (Abcd@123)", 200, call("POST", "/auth/register", {"Username": f"kt12m_{TAG}", "Password": "Abcd@123"})[0])
sai = [call("POST", "/auth/change-password", {"Username": f"kt12m_{TAG}", "OldPassword": f"Sai@{i}xx", "NewPassword": "Moi@12345"})[0] for i in range(5)]
ca("MK03", "Doi mat khau voi mat khau cu sai 5 lan", "401x5", "401x5" if sai == [401] * 5 else str(sai))
ca("MK04", "Lan 6 doi mat khau (du mat khau cu dung): tam khoa", 429, call("POST", "/auth/change-password", {"Username": f"kt12m_{TAG}", "OldPassword": "Abcd@123", "NewPassword": "Moi@12345"})[0])
mid = next(u["Id"] for u in J(call("GET", "/users", tok=adm)) if u["Username"] == hsu)
s, b, _ = call("POST", f"/users/{mid}/reset-password", tok=adm)
tam = json.loads(b).get("TemporaryPassword", "") if s == 200 else ""
ca("MK05", "Admin cap mat khau tam; dang nhap bang mat khau tam", "200/200", f"{s}/{call('POST', '/auth/login', {'Username': hsu, 'Password': tam})[0]}")
# Mat khau vua duoc cap lai nen token cu het hieu luc (BUG-38): dang nhap lai bang mat khau tam.
hs = json.loads(call("POST", "/auth/login", {"Username": hsu, "Password": tam})[1])["AccessToken"]
ca("MK06", "Hoc sinh tu goi cap mat khau tam cho nguoi khac", 403, call("POST", "/users/1/reset-password", tok=hs)[0])

nhom("7. ANH TAI LEN VA CORS")
bd = b"----kt12"
gia = b"--" + bd + b'\r\nContent-Disposition: form-data; name="file"; filename="gia.png"\r\nContent-Type: image/png\r\n\r\nday khong phai anh\r\n--' + bd + b"--\r\n"
cfg = J(call("GET", "/upload/status"))
ca("AN01", "Tep khai bao image/png nhung noi dung la chu", 400 if cfg["Configured"] else 503,
   call("POST", "/upload/image", raw=gia, tok=adm, ctype="multipart/form-data; boundary=" + bd.decode())[0])
pre = lambda o: call("OPTIONS", "/questions", headers={"Origin": o, "Access-Control-Request-Method": "POST", "Access-Control-Request-Headers": "content-type"})[2]
ca("AN02", "CORS: trang la http://evil.example goi API", "khong", "co" if "access-control-allow-origin" in {k.lower() for k in pre("http://evil.example")} else "khong")
ca("AN03", "CORS: giao dien http://localhost:5500 goi API", "co", "co" if "access-control-allow-origin" in {k.lower() for k in pre("http://localhost:5500")} else "khong")


def bi_chan(sql, *p):
    try:
        cn.execute(sql, *p); return "lot"
    except pyodbc.Error:
        return "chan"


nhom("8. RANG BUOC TRONG CSDL (ghi truc tiep bang SQL, khong qua API)")
ca("CS01", "INSERT cau hoi co dap an 'Z'", "chan", bi_chan("INSERT INTO Questions (Content,OptionA,OptionB,OptionC,OptionD,CorrectAnswer,SubjectCategory,ExamCode) VALUES ('x','a','b','c','d','Z',N'Toán','TOAN-DE01')"))
ca("CS02", "INSERT cau hoi voi ma de chua co trong bang Exams", "chan", bi_chan("INSERT INTO Questions (Content,OptionA,OptionB,OptionC,OptionD,CorrectAnswer,SubjectCategory,ExamCode) VALUES ('x','a','b','c','d','A',N'Toán','KHONG-CO-DE')"))
ca("CS03", "INSERT luot lam co so cau bo trong lon hon tong so cau", "chan", bi_chan("INSERT INTO ExamResults (UserId,ExamCode,TotalQuestions,CorrectCount,BlankCount,ScorePercentage) VALUES (1,'TOAN-DE01',12,0,13,0)"))
ca("CS04", "UPDATE vai tro thanh 'Boss'", "chan", bi_chan("UPDATE Users SET Role='Boss' WHERE Username=?", hsu))
ca("CS05", "Mat khau tai khoan mau admin trong CSDL la chuoi bam", "bam", "bam" if cn.execute("SELECT Password FROM Users WHERE Username='admin'").fetchone()[0].startswith("pbkdf2_sha256$") else "tho")

# Don du lieu tam: xoa tai khoan (lich su, luot thi xoa theo khoa ngoai), cau hoi va bo de tam.
for u in J(call("GET", "/users", tok=adm)):
    if u["Username"].startswith("kt12") and u["Username"].endswith(TAG): call("DELETE", f"/users/{u['Id']}", tok=adm)
cn.execute("DELETE FROM Questions WHERE ExamCode LIKE ?", f"KT12-%{TAG}"); cn.execute("DELETE FROM Exams WHERE ExamCode LIKE ?", f"KT12-%{TAG}")
cn.close()

print(); print("TONG HOP KIEM THU V12")
for k, ten in [("OT", "On tap can dang nhap"), ("PQ", "Phan quyen theo CSDL"), ("LT", "Luot thi co gio may chu"), ("NB", "Bai nop, ban chup cau hoi"),
               ("DL", "Do dai, ten mon, nhap lo"), ("MK", "Mat khau, chong do, mk tam"), ("AN", "Anh tai len, CORS"), ("CS", "Rang buoc CSDL")]:
    r = [o for m, o in kq if m == k]
    print(f"  {ten:30}{sum(r):3}/{len(r)} dat")
print(f"  {'Tong':30}{sum(o for _, o in kq):3}/{len(kq)} dat")
