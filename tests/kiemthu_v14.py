# -*- coding: utf-8 -*-
"""Kiem thu cac loi tim duoc o dot ra soat ChatGPT/Gemini ngay 04/12 (BUG-35 den BUG-38 va cac loi nho).
Can back-end chay o cong 8000: python tests/kiemthu_v14.py   (du lieu tam kt14_*, KT14-* duoc xoa o cuoi)"""
import sys, time
import pyodbc
from chung import bang_ket_qua, call, CS, J

sys.stdout.reconfigure(encoding="utf8")
TAG = str(int(time.time()))[-6:]
MA, NHAP, TRON = f"KT14-{TAG}", f"KT14-N{TAG}", f"KT14-T{TAG}"
KHACH = f"Kiem thu V14 {TAG}"
kq, ca, nhom = bang_ket_qua(66, 10)


dn = lambda u, p: call("POST", "/auth/login", {"Username": u, "Password": p})
cn = pyodbc.connect(CS, autocommit=True)
adm = J(dn("admin", "Admin@123"))["AccessToken"]
hsu, mk, mk2 = f"kt14_{TAG}", f"Kt14@{TAG}", f"Kt14#{TAG}x"
call("POST", "/auth/register", {"Username": hsu, "Password": mk, "FullName": "Kiem thu V14"})
hs = J(dn(hsu, mk))["AccessToken"]


def cau(ma, mon="Toán"):
    return {"Content": "1 + 1 = ?", "OptionA": "1", "OptionB": "2", "OptionC": "3", "OptionD": "4", "CorrectAnswer": "B",
            "SubjectCategory": mon, "ExamCode": ma}


try:
    r = call("POST", "/exams", {"ExamCode": MA, "Title": "De kiem thu V14", "SubjectCategory": "Toán", "DurationMinutes": 30}, adm)
    eid = J(r)["Id"]
    q1 = J(call("POST", "/questions", cau(MA), adm))["Id"]
    q2 = J(call("POST", "/questions", cau(MA), adm))["Id"]
    bai = lambda sid=None: {"ExamCode": MA, "SessionId": sid, "Answers": [{"QuestionId": q1, "SelectedAnswer": "A"}]}

    nhom("1. LUOT THI (BUG-35, BUG-36)")
    s1 = J(call("POST", "/exam/start", {"ExamCode": MA}, hs))
    r = call("POST", "/exam/submit", bai(), hs)
    ca("LT01", "Dang co luot thi mo: nop khong kem ma luot bi tu choi", 409, r[0])
    ca("LT02", "Phan hoi tu choi khong chua dap an", "khong", "co" if "correctAnswer" in r[1] else "khong")
    time.sleep(2)
    s2 = J(call("POST", "/exam/start", {"ExamCode": MA}, hs))
    ca("LT03", "Bam Thi thu lan nua: lam tiep dung luot cu", s1["SessionId"], s2["SessionId"])
    ca("LT04", "Thoi gian con lai khong duoc tinh lai tu dau", True, s2["SecondsLeft"] < s1["SecondsLeft"])
    r = call("POST", "/exam/submit", bai(s1["SessionId"]), hs)
    ca("LT05", "Nop bang dung luot dang mo", 200, r[0])
    s3 = J(call("POST", "/exam/start", {"ExamCode": MA}, hs))
    ca("LT06", "Nop xong thi Lam lai mo luot moi", True, s3["SessionId"] != s1["SessionId"])
    cn.execute("UPDATE ExamSessions SET StartedAt = DATEADD(HOUR, -3, SYSDATETIME()), DeadlineAt = DATEADD(HOUR, -2, SYSDATETIME()) WHERE Id = ?", s3["SessionId"])
    s4 = J(call("POST", "/exam/start", {"ExamCode": MA}, hs))
    ca("LT07", "Luot cu da qua han thi mo luot moi", True, s4["SessionId"] != s3["SessionId"])
    call("POST", "/exam/submit", bai(s4["SessionId"]), hs)
    ca("LT08", "Khong con luot mo: nop khong kem ma luot van duoc cham", 200, call("POST", "/exam/submit", bai(), hs)[0])

    nhom("2. NHAP HANG LOAT TAO BO DE (BUG-37)")
    r = call("POST", "/questions/bulk", [cau(NHAP) for _ in range(12)], adm)
    de = {e["ExamCode"]: e for e in J(call("GET", "/exams"))}
    ca("NH01", "Nhap 12 cau voi ma de moi", 201, r[0])
    ca("NH02", "Thoi gian mac dinh = 12 x 1,25 phut", 15, de[NHAP]["DurationMinutes"])
    ca("NH03", "Mot mon duy nhat: giu dung mon", "Toán", de[NHAP]["SubjectCategory"])
    call("POST", "/questions/bulk", [cau(TRON, "Toán"), cau(TRON, "Vật lý")], adm)
    de = {e["ExamCode"]: e for e in J(call("GET", "/exams"))}
    ca("NH04", "Nhieu mon trong mot ma de: bo de la Tong hop", "Tổng hợp", de[TRON]["SubjectCategory"])

    nhom("3. TOKEN VA DANG NHAP (BUG-38)")
    ca("TK01", "Token dang dung truoc khi doi mat khau", 200, call("GET", "/exam/history", tok=hs)[0])
    ca("TK02", "Doi mat khau", 200, call("POST", "/auth/change-password", {"Username": hsu, "OldPassword": mk, "NewPassword": mk2})[0])
    ca("TK03", "Token cap truoc khi doi mat khau bi tu choi", 401, call("GET", "/exam/history", tok=hs)[0])
    hs = J(dn(hsu, mk2))["AccessToken"]
    ca("TK04", "Dang nhap lai bang mat khau moi dung duoc", 200, call("GET", "/exam/history", tok=hs)[0])
    uid = [u for u in J(call("GET", "/users", tok=adm)) if u["Username"] == hsu][0]["Id"]
    ca("TK05", "Admin cap mat khau tam", 200, call("POST", f"/users/{uid}/reset-password", tok=adm)[0])
    ca("TK06", "Token cu bi tu choi sau khi cap mat khau tam", 401, call("GET", "/exam/history", tok=hs)[0])
    import jwt, os
    from dotenv import dotenv_values
    khoa = dotenv_values(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "back-end-python", ".env")).get("JWT_SECRET_KEY") or ""
    if len(khoa) >= 32:
        import datetime
        cu = jwt.encode({"sub": hsu, "role": "Student", "user_id": uid, "exp": datetime.datetime.now(datetime.timezone.utc) + datetime.timedelta(hours=1)}, khoa, algorithm="HS256")
        ca("TK08", "Token cap truoc ban cap nhat (chua co dau mat khau) van dung duoc", 200, call("GET", "/exam/history", tok=cu)[0])
    ca("TK07", "Ten dang nhap thua khoang trang van vao duoc", 200, dn("  admin ", "Admin@123")[0])

    nhom("4. LOI NHO KHAC")
    ca("KH01", "Sua bo de khong ton tai tra 404", 404, call("PUT", "/exams/999999", {"IsTrial": True}, adm)[0])
    call("PUT", f"/exams/{eid}", {"ExamCode": MA, "Title": "De kiem thu V14", "SubjectCategory": "Toán", "DurationMinutes": 30, "IsTrial": True}, adm)
    t = J(call("POST", "/trial/start", {"FullName": KHACH, "ExamCode": MA}))
    cn.execute("UPDATE GuestTrials SET StartedAt = DATEADD(HOUR, -3, SYSDATETIME()), DeadlineAt = DATEADD(HOUR, -2, SYSDATETIME()) WHERE Token = ?", t["Token"])
    r = call("POST", "/trial/submit", {"Token": t["Token"], "Answers": [{"QuestionId": q1, "SelectedAnswer": "B"}]})
    ca("KH02", "Luot thi thu khach qua han bi tu choi, khong tra dap an", "409 khong", f"{r[0]} {'co' if 'correctAnswer' in r[1] else 'khong'}")
    lb = J(call("GET", "/exam/leaderboard?limit=10"))
    ca("KH03", "Bang thanh tich cong khai khong tra ten dang nhap", "khong", "co" if any("Username" in r for r in lb) else "khong")
    nhom("5. ANH CAU HOI LUU TREN MAY CHU (khi chua co khoa Cloudinary)")
    st = J(call("GET", "/upload/status"))
    if st["Provider"] != "Cloudinary":
        import struct, zlib, urllib.request
        ck = lambda t, d: struct.pack(">I", len(d)) + t + d + struct.pack(">I", zlib.crc32(t + d))
        png = b"\x89PNG\r\n\x1a\n" + ck(b"IHDR", struct.pack(">IIBBBBB", 3, 2, 8, 2, 0, 0, 0)) + ck(
            b"IDAT", zlib.compress((b"\x00" + b"\xdc\x26\x26" * 3) * 2)) + ck(b"IEND", b"")
        bd = b"----kt14"
        body = (b"--" + bd + b'\r\nContent-Disposition: form-data; name="file"; filename="../../hack me.png"\r\n'
                b"Content-Type: image/png\r\n\r\n" + png + b"\r\n--" + bd + b"--\r\n")
        s, b = call("POST", "/upload/image", raw=body, tok=adm, ctype="multipart/form-data; boundary=" + bd.decode())
        r = J((s, b)) if s == 201 else {}
        url = r.get("Url", "")
        ca("AN01", "Tai anh khi chua co khoa: luu tren may chu", "201 /uploads", f"{s} {url[:8]}")
        ca("AN02", "Ten tep do may chu dat, khong dung ten gui len", True, "hack" not in url and ".." not in url)
        ca("AN03", "Doc dung kich thuoc anh", "3x2", f"{r.get('Width')}x{r.get('Height')}")
        try:
            anh = urllib.request.urlopen("http://127.0.0.1:8000" + url).read()
        except Exception:
            anh = b""
        ca("AN04", "Mo duoc anh qua /uploads, dung noi dung", True, anh == png)
        q3 = call("POST", "/questions", dict(cau(MA), ImageUrl=url), adm)
        ca("AN05", "Cau hoi luu duoc duong dan anh tren may chu", url, J(q3)["ImageUrl"] if q3[0] == 201 else q3[0])
        ca("AN06", "Tu choi duong dan anh khong phai https hay anh may chu", 400, call("POST", "/questions", dict(cau(MA), ImageUrl="http://x.vn/a.png"), adm)[0])
        if url.startswith("/uploads/"):
            os.remove(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "back-end-python", *url.strip("/").split("/")))
finally:
    cn.execute("DELETE FROM GuestTrials WHERE FullName = ?", KHACH)
    cn.execute("DELETE FROM Users WHERE Username = ?", hsu)
    cn.execute("DELETE FROM Questions WHERE ExamCode IN (?, ?, ?)", MA, NHAP, TRON)
    cn.execute("DELETE FROM Exams WHERE ExamCode IN (?, ?, ?)", MA, NHAP, TRON)

print()
print("TONG HOP BAN V14")
TEN = {"LT": "Luot thi co gio", "NH": "Nhap hang loat tao bo de", "TK": "Token va dang nhap", "KH": "Loi nho khac",
       "AN": "Anh luu tren may chu"}
for k, v in TEN.items():
    c = [ok for n, ok in kq if n == k]
    print(f"  {v:34}{sum(c):>3}/{len(c)} dat")
print(f"  {'Tong':34}{sum(ok for _, ok in kq):>3}/{len(kq)} dat")
sys.exit(0 if all(ok for _, ok in kq) else 1)
