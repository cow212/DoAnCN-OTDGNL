# -*- coding: utf-8 -*-
"""Kiem thu cac loi tim duoc o lan ra soat thu ba bang ChatGPT/Gemini (04/12/2026): BUG-43 den BUG-47.
Can back-end chay o cong 8000: python tests/kiemthu_v16.py   (du lieu tam kt16_*, KT16-* duoc xoa o cuoi)"""
import json, os, shutil, struct, subprocess, sys, tempfile, time, urllib.error, urllib.request, zlib
import pyodbc
from chung import bang_ket_qua, call, CS, J

sys.stdout.reconfigure(encoding="utf8")
HERE = os.path.dirname(os.path.abspath(__file__))
BE = os.path.join(HERE, "..", "back-end-python")
TAG = str(int(time.time()))[-6:]
MA, MA2, MA3 = f"KT16-{TAG}", f"KT16-T{TAG}", f"KT16-D{TAG}"
kq, ca, nhom = bang_ket_qua(66, 12)


dn = lambda u, p: call("POST", "/auth/login", {"Username": u, "Password": p})
cn = pyodbc.connect(CS, autocommit=True)
adm = J(dn("admin", "Admin@123"))["AccessToken"]
hsu, mk = f"kt16_{TAG}", f"Kt16@{TAG}"
call("POST", "/auth/register", {"Username": hsu, "Password": mk, "FullName": "Kiem thu V16"})
hs = J(dn(hsu, mk))["AccessToken"]


def cau(ma, mon="Toán", **kw):
    d = {"Content": "1 + 1 = ?", "OptionA": "1", "OptionB": "2", "OptionC": "3", "OptionD": "4", "CorrectAnswer": "B",
         "SubjectCategory": mon, "ExamCode": ma}
    d.update(kw)
    return d


def tai_anh(data, ten="kt16.png"):
    bd = b"----kt16"
    body = (b"--" + bd + b'\r\nContent-Disposition: form-data; name="file"; filename="' + ten.encode() + b'"\r\n'
            b"Content-Type: image/png\r\n\r\n" + data + b"\r\n--" + bd + b"--\r\n")
    return call("POST", "/upload/image", raw=body, tok=adm, ctype="multipart/form-data; boundary=" + bd.decode())


def mo(url):
    try:
        with urllib.request.urlopen("http://127.0.0.1:8000" + url) as x:
            return x.status
    except urllib.error.HTTPError as e:
        return e.code


ck = lambda t, d: struct.pack(">I", len(d)) + t + d + struct.pack(">I", zlib.crc32(t + d))


def png(w, h, idat=None):
    return (b"\x89PNG\r\n\x1a\n" + ck(b"IHDR", struct.pack(">IIBBBBB", w, h, 8, 2, 0, 0, 0))
            + ck(b"IDAT", idat if idat is not None else zlib.compress((b"\x00" + b"\xdc\x26\x26" * w) * h)) + ck(b"IEND", b""))


try:
    nhom("1. TAO .env VA KHOA JWT (tao_env.py chay tren ban sao trong thu muc tam)")

    def chay_env(noi_dung):
        d = tempfile.mkdtemp(prefix="kt16_env_")
        shutil.copy(os.path.join(BE, "tao_env.py"), d)
        shutil.copy(os.path.join(BE, ".env.example"), d)
        if noi_dung is not None:
            open(os.path.join(d, ".env"), "w", encoding="utf-8").write(noi_dung)
        subprocess.run([sys.executable, os.path.join(d, "tao_env.py")], capture_output=True, check=True)
        s = open(os.path.join(d, ".env"), encoding="utf-8").read()
        shutil.rmtree(d, ignore_errors=True)
        k = [l.split("=", 1)[1].strip() for l in s.splitlines() if l.startswith("JWT_SECRET_KEY=")]
        return s, k

    s, k = chay_env(None)
    ca("MT01", "Chua co .env: tao tu tep mau, co khoa JWT >= 32 ky tu", "1 True", f"{len(k)} {bool(k) and len(k[0]) >= 32}")
    s, k = chay_env("SERVER=abc\n# JWT_SECRET_KEY=\n")
    ca("MT02", ".env co san nhung thieu dong JWT_SECRET_KEY: them dong moi", "1 True", f"{len(k)} {bool(k) and len(k[0]) >= 32}")
    ca("MT03", "Giu nguyen cac dong khac cua .env", True, "SERVER=abc" in s)
    s, k = chay_env("JWT_SECRET_KEY=ngan\n")
    ca("MT04", "Khoa qua ngan: thay bang khoa ngau nhien", "1 True", f"{len(k)} {bool(k) and len(k[0]) >= 32 and k[0] != 'ngan'}")
    tot = "x" * 40
    s, k = chay_env(f"JWT_SECRET_KEY={tot}\n")
    ca("MT05", "Khoa da du dai (40 ky tu): giu nguyen", True, bool(k) and k[0] == tot)
    goc = open(os.path.join(BE, "main.py"), encoding="utf-8").read()
    ca("MT06", "main.py tu goi tao .env khi chay uvicorn truc tiep", True, "dam_bao_env()" in goc)

    nhom("2. KIEM TRA ANH TAI LEN (giai ma that bang Pillow, gioi han kich thuoc)")
    st = J(call("GET", "/upload/status"))
    r = tai_anh(png(3, 2))
    url = J(r).get("Url", "") if r[0] == 201 else ""
    ca("AN07", "Anh PNG hop le van tai len duoc", 201, r[0])
    hong = png(3, 2, idat=zlib.compress(b"\x00\xdc")[:-3])
    ca("AN08", "PNG dung dau tep nhung du lieu anh hong: tu choi", 400, tai_anh(hong)[0])
    ca("AN09", "PNG khai bao 10000 x 10000 diem anh (bom giai nen): tu choi", 400, tai_anh(png(10000, 10000, idat=zlib.compress(b"\x00")))[0])
    jpg_gia = b"\xff\xd8\xff\xe0" + b"khong phai anh" * 20
    ca("AN10", "Tep chi co 3 byte dau giong JPEG: tu choi", 400, tai_anh(jpg_gia, "gia.jpg")[0])
    if st["Provider"] != "Cloudinary":
        ca("AN11", "Anh luu tren may chu mo duoc qua /uploads/cau-hoi", 200, mo(url) if url else "-")
        bi_mat = os.path.join(BE, "uploads", f"kt16_{TAG}.txt")
        open(bi_mat, "w").write("tep noi bo")
        ca("AN12", "Tep o thu muc uploads (ngoai cau-hoi) khong mo duoc", 404, mo(f"/uploads/kt16_{TAG}.txt"))
        os.remove(bi_mat)
        if url.startswith("/uploads/"):
            os.remove(os.path.join(BE, *url.strip("/").split("/")))

    nhom("3. BAI NHIEU MON LUU MON 'Tong hop' (BUG-45)")
    call("POST", "/exams", {"ExamCode": MA, "Title": "De kiem thu V16", "SubjectCategory": "Tổng hợp", "DurationMinutes": 30}, adm)
    q1 = J(call("POST", "/questions", cau(MA, "Toán"), adm))["Id"]
    q2 = J(call("POST", "/questions", cau(MA, "Vật lý"), adm))["Id"]
    sid = J(call("POST", "/exam/start", {"ExamCode": MA}, hs))["SessionId"]
    r = J(call("POST", "/exam/submit", {"ExamCode": MA, "SessionId": sid, "Answers": [
        {"QuestionId": q1, "SelectedAnswer": "B"}, {"QuestionId": q2, "SelectedAnswer": "A"}]}, hs))
    ca("TH01", "Ket qua bai 2 mon ghi mon 'Tong hop'", "Tổng hợp", r["SubjectCategory"])
    ls = J(call("GET", "/exam/history", tok=hs))
    ca("TH02", "Lich su luu dung mon 'Tong hop'", "Tổng hợp", next((a["SubjectCategory"] for a in ls if a["Id"] == r["ResultId"]), "-"))
    sid = J(call("POST", "/exam/start", {"ExamCode": MA}, hs))["SessionId"]
    r = J(call("POST", "/exam/submit", {"ExamCode": MA, "SessionId": sid, "Answers": [{"QuestionId": q1, "SelectedAnswer": "B"}]}, hs))
    ca("TH03", "Lam theo mot mon cua de tong hop: mau so la so cau mon do", "Toán 1/1", f"{r['SubjectCategory']} {r['CorrectCount']}/{r['TotalQuestions']}")

    nhom("4. RANG BUOC CSDL MOI (NangCap_V16_RangBuoc.sql)")

    def loi_sql(lenh, *ts):
        c = pyodbc.connect(CS, autocommit=False)
        try:
            c.execute(lenh, *ts); return "khong loi"
        except pyodbc.Error as e:
            return "CHECK" if "CHECK" in str(e) else "loi khac"
        finally:
            c.rollback(); c.close()

    rid = r["ResultId"]
    ca("CS01", "Diem dat cua ket qua vuot tong diem: bi chan", "CHECK", loi_sql("UPDATE ExamResults SET EarnedPoints = MaxPoints + 1 WHERE Id = ?", rid))
    ca("CS02", "Diem dat cua mot cau vuot diem toi da cua cau: bi chan", "CHECK", loi_sql("UPDATE ExamResultAnswers SET EarnedPoints = Points + 1 WHERE ResultId = ?", rid))
    ca("CS03", "Diem AI am: bi chan", "CHECK", loi_sql("UPDATE ExamResultAnswers SET AiPoints = -1 WHERE ResultId = ?", rid))
    ca("CS04", "Dang ky tu van voi loai ky thi la: bi chan", "CHECK", loi_sql(
        "INSERT INTO ContactRequests (FullName, Phone, ExamType, Note) VALUES (N'kt16', N'0900000000', N'XYZ', N'')"))

    nhom("5. AI TRA THIEU CAU TU LUAN (BUG-46, AI gia lap trong tien trinh, khong ton phi)")
    sys.path.insert(0, BE)
    from application.use_cases.ai_grading_use_case import AiGradingUseCase
    from infrastructure.ai.http_grader import HttpAiGrader
    from infrastructure.repositories.sql_exam_result_repository import SqlExamResultRepository
    call("POST", "/exams", {"ExamCode": MA2, "Title": "De tu luan V16", "SubjectCategory": "Toán", "DurationMinutes": 30}, adm)
    tl = dict(QuestionType="TL", CorrectAnswer="", OptionA="", OptionB="", OptionC="", OptionD="", Points=1,
              KeyPoints="1|Nghiem x = 2|x=2")
    t1 = J(call("POST", "/questions", cau(MA2, Content="Giai x - 2 = 0", **tl), adm))["Id"]
    t2 = J(call("POST", "/questions", cau(MA2, Content="Giai 2x - 4 = 0", **tl), adm))["Id"]
    sid = J(call("POST", "/exam/start", {"ExamCode": MA2}, hs))["SessionId"]
    rid2 = J(call("POST", "/exam/submit", {"ExamCode": MA2, "SessionId": sid, "Answers": [
        {"QuestionId": t1, "TextAnswer": "x bang hai"}, {"QuestionId": t2, "TextAnswer": "x bang hai"}]}, hs))["ResultId"]
    goi = []

    def gui(url, key, payload):  # thay cho viec goi dich vu AI that
        goi.append(payload)
        text = payload['messages'][1]['content']
        so = int(text.split('can_cham="co"')[0].rsplit('<cau so="', 1)[1].split('"')[0])  # chi cham cau dau tien con cho
        data = {'tu_luan': [{'cau': so, 'diem': 1, 'nhan_xet': 'Dung'}], 'tom_tat': 'Lam tot',
                'diem_manh': ['a'], 'can_cai_thien': ['b'], 'loi_khuyen': ['c']}
        return {'choices': [{'finish_reason': 'stop', 'message': {'content': json.dumps(data)}}]}

    uc = AiGradingUseCase(SqlExamResultRepository(), HttpAiGrader(send=gui))
    uid = cn.execute("SELECT Id FROM Users WHERE Username = ?", hsu).fetchone()[0]
    a = uc.grade(rid2, uid)
    ca("AI14", "AI tra thieu 1 cau: con 1 cau cho cham", 1, a["PendingEssay"])
    ca("AI15", "Nhan xet ghi ro so cau AI chua cham", True, "Còn 1 câu tự luận" in (a["AiReview"] or {}).get("summary", ""))
    a = uc.grade(rid2, uid)
    ca("AI16", "Nho AI cham lan nua: cham tiep cau con lai, het cho", "0 2", f"{a['PendingEssay']} {len(goi)}")
    ca("AI17", "Lan sau khong goi AI nua (dung ket qua da luu)", "True 2", f"{uc.grade(rid2, uid)['Cached']} {len(goi)}")

    nhom("6. CHONG DO MAT KHAU: DON BO DEM CU (BUG-47, trong tien trinh)")
    from infrastructure.security import login_throttle as lt
    cu = time.time() - lt.LOCK_SECONDS - 10
    with lt._lock:
        for i in range(1100):
            lt._fails[f"kt16_gia_{i}"] = (1, 0.0, cu)
    lt.record_failure("kt16_moi")
    ca("DN01", "Muc sai chua toi nguong nhung da cu duoc don", "True", str(len(lt._fails) < 10))
    for i in range(lt.MAX_FAILS):
        lt.record_failure("kt16_khoa")
    ca("DN02", "Sai du so lan van bi khoa", True, lt.seconds_locked("kt16_khoa") > 0)

    nhom("7. TAO BO DE DONG THOI (khong khoa khoang, khong deadlock)")
    import concurrent.futures as cf
    with cf.ThreadPoolExecutor(8) as ex:
        ma_tra = list(ex.map(lambda i: call("POST", "/questions", cau(MA3), adm)[0], range(8)))
    ca("BD01", "8 yeu cau cung luc them cau cho mot ma de moi: deu 201", "[201]", str(sorted(set(ma_tra))))
    ca("BD02", "Chi tao dung 1 bo de, du 8 cau", "1 8", "%d %d" % (
        cn.execute("SELECT COUNT(*) FROM Exams WHERE ExamCode = ?", MA3).fetchone()[0],
        cn.execute("SELECT COUNT(*) FROM Questions WHERE ExamCode = ?", MA3).fetchone()[0]))

    nhom("8. SUA SAU LAN KIEM TRA LAI (anh dong, khoa JWT trong bien moi truong, gan ket qua luot thi)")
    import io
    from PIL import Image

    def gif(n):
        b = io.BytesIO()
        kh = [Image.new("L", (4, 4), i * 4) for i in range(n)]  # moi khung mot mau khac nhau (khung giong nhau bi gop)
        kh[0].save(b, "GIF", save_all=True, append_images=kh[1:], duration=50)
        return b.getvalue()

    r = tai_anh(gif(3), "dong.gif")
    ca("AN13", "GIF dong 3 khung hop le: tai len duoc", 201, r[0])
    if r[0] == 201 and J(r)["Url"].startswith("/uploads/"):
        os.remove(os.path.join(BE, *J(r)["Url"].strip("/").split("/")))
    r = tai_anh(gif(60), "dai.gif")
    ca("AN14", "GIF dong 60 khung (qua 50 khung): tu choi", 400, r[0])
    if r[0] == 201 and J(r)["Url"].startswith("/uploads/"):
        os.remove(os.path.join(BE, *J(r)["Url"].strip("/").split("/")))
    env = dict(os.environ, JWT_SECRET_KEY="ngan", PYTHONIOENCODING="utf8")
    p = subprocess.run([sys.executable, "-c", "import main; from infrastructure.security import jwt_token_service as j; "
                        "from dotenv import dotenv_values; print(j.JWT_SECRET_KEY == dotenv_values('.env')['JWT_SECRET_KEY'])"],
                       cwd=BE, env=env, capture_output=True, text=True)
    ca("MT07", "He dieu hanh dat JWT_SECRET_KEY qua ngan: dung khoa trong .env", "True", (p.stdout.strip().splitlines() or ["loi"])[-1])
    from infrastructure.repositories.sql_exam_session_repository import SqlExamSessionRepository
    try:
        SqlExamSessionRepository().attach_result(-1, -1); loi = "khong bao loi"
    except RuntimeError:
        loi = "bao loi"
    ca("LT09", "Gan ket qua vao luot thi khong ton tai: bao loi (khong im lang)", "bao loi", loi)
finally:
    cn.execute("DELETE FROM ExamSessions WHERE UserId IN (SELECT Id FROM Users WHERE Username = ?)", hsu)
    cn.execute("DELETE FROM ExamResultAnswers WHERE ResultId IN (SELECT r.Id FROM ExamResults r JOIN Users u ON u.Id = r.UserId WHERE u.Username = ?)", hsu)
    cn.execute("DELETE FROM ExamResults WHERE UserId IN (SELECT Id FROM Users WHERE Username = ?)", hsu)
    cn.execute("DELETE FROM Users WHERE Username = ?", hsu)
    cn.execute("DELETE FROM Questions WHERE ExamCode IN (?, ?, ?)", MA, MA2, MA3)
    cn.execute("DELETE FROM Exams WHERE ExamCode IN (?, ?, ?)", MA, MA2, MA3)

print()
print("TONG HOP BAN V16")
TEN = {"MT": "Tao .env va khoa JWT", "AN": "Kiem tra anh tai len", "TH": "Bai nhieu mon", "CS": "Rang buoc CSDL",
       "AI": "AI tra thieu cau", "DN": "Chong do mat khau", "BD": "Tao bo de dong thoi", "LT": "Gan ket qua luot thi"}
for k, v in TEN.items():
    c = [ok for n, ok in kq if n == k]
    print(f"  {v:34}{sum(c):>3}/{len(c)} dat")
tong = [ok for _, ok in kq]
print(f"  {'Tong cong':34}{sum(tong):>3}/{len(tong)} dat")
