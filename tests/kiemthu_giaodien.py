# -*- coding: utf-8 -*-
"""Kiem thu tu dong giao dien (hop den, end-to-end) bang Playwright, trinh duyet Microsoft Edge.
Chay khi back-end cong 8000 va front-end cong 5500 dang chay: python tests/kiemthu_giaodien.py"""
import asyncio, json, os, urllib.request
from playwright.async_api import async_playwright

FE = "http://localhost:5500/presentation/pages/"
DB = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "database")
MON = ["Toán", "Ngữ văn", "Tiếng Anh", "Vật lý", "Hóa học", "Sinh học", "Địa lý", "Lịch sử"]
kq = []
API = "http://127.0.0.1:8000/api"


def api(m, path, body=None, tok=None):
    h = {"Content-Type": "application/json"}
    if tok: h["Authorization"] = "Bearer " + tok
    r = urllib.request.Request(API + path, data=None if body is None else json.dumps(body).encode(), headers=h, method=m)
    with urllib.request.urlopen(r) as x: return json.loads(x.read().decode() or "null")


def ca(ma, ten, mong, thuc):
    ok = str(mong) == str(thuc); kq.append(ok)
    print(f"{ma:6}{ten:56}{str(mong):>18}{str(thuc):>18}  {'DAT' if ok else 'KHONG DAT'}")


async def login(pg, u, p):
    await pg.goto(FE + "login.html"); await pg.fill("#loginUsername", u); await pg.fill("#loginPassword", p)
    await pg.click("#loginForm button[type=submit]"); await pg.wait_for_timeout(2200)


async def kiem_tra_v13(b, adm):
    """Cac chuc nang moi: trang ky thi, 4 dang cau, AI cham, sach, tu van, thi thu khach, man hinh dien thoai."""
    loi = []
    ctx = await b.new_context(locale="vi-VN", viewport={"width": 1366, "height": 860})
    pg = await ctx.new_page()
    pg.on("pageerror", lambda e: loi.append(str(e)))
    await pg.goto(FE + "ky-thi.html?loai=SPT"); await pg.wait_for_selector("#tExam option", state="attached")
    ca("UI19", "Trang ky thi SPT: chua dang nhap thi phai dang nhap", "Đăng nhập để làm bài", (await pg.inner_text("#tSubmit")).strip())
    await pg.click("#tSubmit"); await pg.wait_for_url("**/login.html?next=*")
    await pg.fill("#loginUsername", "hocsinh"); await pg.fill("#loginPassword", "Hoc@1234"); await pg.click("#loginForm button[type=submit]")
    await pg.wait_for_url("**/exam.html?examCode=*", timeout=15000)
    ca("UI20", "Dang nhap xong quay dung de da chon", True, "examCode=SPT-" in pg.url)
    await pg.goto(FE + "exam.html?examCode=SPT-TOAN-MAU01"); await pg.wait_for_selector("#questionContainer textarea")
    await pg.wait_for_function("typeof sessionId === 'number'", timeout=10000)
    dem = await pg.evaluate("""[document.querySelectorAll('#questionContainer [data-qid]').length, document.querySelectorAll('.ds-row').length,
        document.querySelectorAll('#questionContainer input[type=text]').length, document.querySelectorAll('#questionContainer textarea').length]""")
    ca("UI21", "De mau SPT Toan: cau / y dung-sai / tra loi ngan / tu luan", "[25, 8, 4, 3]", str(dem))
    rows = pg.locator(".ds-row")
    for i, v in enumerate("DSDS"):
        await rows.nth(i).locator("label").nth(0 if v == "D" else 1).click()
    await pg.locator("#questionContainer input[type=text]").first.fill("39")
    await pg.locator("#questionContainer textarea").first.fill("Dieu kien x>1, x-1<=8 nen tap nghiem (1;9]")
    await pg.click("#submitExamBtn"); await pg.click("#blankOk"); await pg.wait_for_selector("#resultBox:not(.hidden)")
    diem = await pg.inner_text("#pointSummary")
    ca("UI22", "Cham dung/sai (1) + tra loi ngan (0,25) tren 10 diem", True, "1,25/10" in diem)
    ca("UI23", "Bai tu luan hien trang thai cho cham", "1", (await pg.inner_text("#countPending")).strip())
    await pg.wait_for_selector("#aiPanel h3")
    ca("UI24", "May chu chua co khoa AI: khung AI bao ro", True, "chưa được bật" in await pg.inner_text("#aiPanel"))
    await pg.goto(FE + "sach.html"); await pg.wait_for_selector(".book-card")
    so_sach = len(json.load(open(os.path.join(DB, "..", "front-end", "src", "presentation", "data", "sach.json"), encoding="utf8"))["sach"])
    ca("UI25", "Trang sach: du so dau sach, co gia", f"{so_sach} {so_sach}", f"{await pg.locator('.book-card').count()} {await pg.locator('.book-price b').count()}")
    ten = "KT UI Tu Van"
    await pg.click("#consultBtn"); await pg.fill("#cName", ten); await pg.fill("#cPhone", "0912345678"); await pg.click("#consultForm button[type=submit]")
    await pg.wait_for_timeout(1200)
    ca("UI26", "Dang ky nhan tu van thanh cong", True, "Đã nhận" in await pg.inner_text("#cMsg"))
    for c in api("GET", "/contact", tok=adm):
        if c["FullName"] == ten: api("DELETE", f"/contact/{c['Id']}", tok=adm)
    await ctx.close()

    # Thi thu khong can tai khoan: chi khi quan tri vien mo cho de do.
    de = next(e for e in api("GET", "/exams") if e["ExamCode"] == "SPT-TOAN-MAU01")
    body = {k: de[k] for k in ("Title", "SubjectCategory", "DurationMinutes", "Description", "ExamType")}
    api("PUT", f"/exams/{de['Id']}", dict(body, IsTrial=True), adm)
    try:
        ctx = await b.new_context(locale="vi-VN"); pg = await ctx.new_page(); pg.on("pageerror", lambda e: loi.append(str(e)))
        await pg.goto(FE + "ky-thi.html?loai=SPT&de=SPT-TOAN-MAU01"); await pg.wait_for_selector("#tName", state="visible")
        await pg.fill("#tName", "KT UI Khach"); await pg.click("#tSubmit")
        await pg.wait_for_url("**/exam.html?khach=1*"); await pg.wait_for_selector("#questionContainer textarea")
        await pg.locator("#questionContainer input[type=text]").first.fill("39")
        await pg.click("#submitExamBtn"); await pg.click("#blankOk"); await pg.wait_for_selector("#resultBox:not(.hidden)")
        ca("UI27", "Khach thi thu de duoc mo: nop va xem diem", True, "0,25/10" in await pg.inner_text("#pointSummary"))
        await ctx.close()
    finally:
        api("PUT", f"/exams/{de['Id']}", dict(body, IsTrial=False), adm)
    import pyodbc
    from chung import CS
    cn = pyodbc.connect(CS, autocommit=True); cn.execute("DELETE FROM GuestTrials WHERE FullName = 'KT UI Khach'"); cn.close()

    ctx = await b.new_context(locale="vi-VN", viewport={"width": 375, "height": 760}); pg = await ctx.new_page()
    pg.on("pageerror", lambda e: loi.append(str(e)))
    tran = []
    for trang in ("index.html", "ky-thi.html?loai=SPT", "ky-thi.html?loai=TSA", "sach.html", "login.html"):
        await pg.goto(FE + trang); await pg.wait_for_timeout(1500)
        if await pg.evaluate("document.documentElement.scrollWidth > window.innerWidth + 1"): tran.append(trang)
    ca("UI28", "Man hinh dien thoai 375px: khong tran ngang", "[]", str(tran))
    await ctx.close()
    ctx = await b.new_context(locale="vi-VN", viewport={"width": 1366, "height": 860}); pg = await ctx.new_page()
    pg.on("pageerror", lambda e: loi.append(str(e)))
    await login(pg, "admin", "Admin@123")
    await pg.goto(FE + "cham-bai.html"); await pg.wait_for_selector("#list form, #list .card", timeout=15000)
    ca("UI29", "Admin: trang cham tu luan hien bai cho cham", True, await pg.locator("#list form").count() > 0)
    await pg.goto(FE + "lien-he.html"); await pg.wait_for_selector("#contactBody tr")
    await pg.goto(FE + "admin.html"); await pg.wait_for_selector("#qType", state="visible"); await pg.select_option("#qType", "TL")
    ca("UI30", "Form cau hoi: chon tu luan thi hien o y cham", True, await pg.locator("#qKey").is_visible() and not await pg.locator("#qA").is_visible())
    await ctx.close()
    ca("UI31", "Khong co loi JavaScript tren cac trang moi", "[]", str(loi[:3]))


def moc_du_lieu():
    import pyodbc
    from chung import CS
    cn = pyodbc.connect(CS, autocommit=True)
    m = cn.execute("SELECT ISNULL(MAX(Id), 0) FROM ExamResults").fetchone()[0], cn.execute("SELECT ISNULL(MAX(Id), 0) FROM ExamSessions").fetchone()[0]
    cn.close()
    return m


def don_du_lieu(dau):
    import pyodbc
    from chung import CS
    cn = pyodbc.connect(CS, autocommit=True)
    u = "(SELECT Id FROM Users WHERE Username IN ('admin', 'hocsinh'))"
    cn.execute(f"DELETE FROM ExamSessions WHERE Id > ? AND UserId IN {u}", dau[1])
    cn.execute(f"DELETE FROM ExamResultAnswers WHERE ResultId IN (SELECT Id FROM ExamResults WHERE Id > ? AND UserId IN {u})", dau[0])
    cn.execute(f"DELETE FROM ExamResults WHERE Id > ? AND UserId IN {u}", dau[0])
    cn.close()


async def main():
    print(f"Cong cu: Playwright + Microsoft Edge.\n{'Ma':6}{'Kich ban':56}{'Mong doi':>18}{'Thuc te':>18}  Ket qua")
    async with async_playwright() as p:
        kenh = os.getenv("BROWSER_CHANNEL", "msedge")
        try:
            b = await p.chromium.launch(channel=kenh or None, headless=True)
        except Exception:  # may khong co Edge: dung Chromium (chay "python -m playwright install chromium" mot lan)
            b = await p.chromium.launch(headless=True)
        dau = moc_du_lieu()
        pg = await (await b.new_context(locale="vi-VN")).new_page()
        await login(pg, "hocsinh", "Sai@1234")
        ca("UI01", "Dang nhap sai mat khau: o lai trang dang nhap", "login.html", pg.url.split("/")[-1])
        await login(pg, "hocsinh", "Hoc@1234")
        ca("UI02", "Hoc sinh dang nhap dung: vao kho de thi", "kho-de-thi.html", pg.url.split("/")[-1])
        await pg.wait_for_selector("#setList a")
        cau = api("GET", "/questions")  # so bo de mong doi cua tung mon tinh tu du lieu API
        so_de = {m: len({(q["ExamCode"] or "").strip() for q in cau if q["SubjectCategory"] == m}) for m in MON}
        for i, (mon, n) in enumerate(so_de.items(), 3):
            await pg.click(f"button[data-subject='{mon}']"); await pg.wait_for_timeout(200)
            ca(f"UI{i:02}", f"Loc mon {mon}: so bo de", n, await pg.locator("#setList h3").count())
        key = {q["Content"]: q["CorrectAnswer"] for q in json.load(open(os.path.join(DB, "de_sinh_hoc", "SINH10-GK1-MD01.json"), encoding="utf8"))}
        await pg.goto(FE + "exam.html?subject=Sinh%20h%E1%BB%8Dc&examCode=SINH10-GK1-MD01"); await pg.wait_for_selector("#questionContainer input")
        names = await pg.eval_on_selector_all("#questionContainer input[type=radio]", "e => [...new Set(e.map(x => x.name))]")
        texts = await pg.locator("#questionContainer > div > p").all_inner_texts()
        ca("UI11", "Mo bo de SINH10-GK1-MD01: so cau", 12, len(names))
        await pg.wait_for_function("typeof sessionId === 'number' && document.querySelector('#timerBox .timerText').textContent.length > 0", timeout=10000)
        gio = await pg.inner_text("#timerBox .timerText")
        phien = await pg.evaluate("typeof sessionId === 'number' && sessionId > 0")
        ca("UI17", "Thi thu: may chu cap luot thi, dong ho theo gio may chu", True, phien and gio in ("15:00", "14:59", "14:58", "14:57"))
        for n, t in zip(names, texts):
            await pg.check(f"input[name='{n}'][value='{key[t.split(': ', 1)[1]]}']")
        await pg.click("#submitExamBtn"); await pg.wait_for_selector("#resultBox:not(.hidden)")
        ca("UI12", "Lam dung het: ket qua hien thi 100%", True, "100%" in await pg.inner_text("#resultSummary"))
        await pg.click("#backBtn"); await pg.wait_for_timeout(800)
        ca("UI13", "Nut Quay lai: giu dang nhap", True, await pg.evaluate("localStorage.getItem('user') !== null"))
        await pg.goto(FE + "admin.html"); await pg.wait_for_timeout(500)
        ca("UI14", "Hoc sinh mo trang quan tri: hien thong bao tu choi", True, await pg.locator("#deniedBox").is_visible())
        await pg.goto(FE + "index.html"); await pg.wait_for_timeout(500); await pg.click("#heroLogoutBtn"); await pg.wait_for_timeout(800)
        ca("UI15", "Dang xuat: xoa phien dang nhap", False, await pg.evaluate("localStorage.getItem('user') !== null"))
        await login(pg, "admin", "Admin@123")
        try:  # trang quan tri tai thu vien Excel, PDF tu CDN nen co luc cham hon thoi gian cho chung
            await pg.wait_for_url("**/admin.html", timeout=30000, wait_until="commit")
        except Exception:
            pass
        ca("UI16", "Admin dang nhap: vao trang quan tri", "admin.html", pg.url.split("/")[-1])
        # UI18: cau hoi chua ma HTML/script phai hien dang chu o trang lam bai va trang quan tri, khong duoc chay.
        tok = api("POST", "/auth/login", {"Username": "admin", "Password": "Admin@123"})["AccessToken"]
        doc = {"Content": '<img src=x onerror="window.__xss=1">Cau XSS', "OptionA": "<script>window.__xss=2</script>A",
               "OptionB": "<b onmouseover=window.__xss=3>B</b>", "OptionC": "C", "OptionD": "D", "CorrectAnswer": "A",
               "SubjectCategory": "Toán", "Explanation": "<svg onload=window.__xss=4>", "ExamCode": "KT-XSS-UI"}
        qid = api("POST", "/questions", doc, tok)["Id"]
        await pg.goto(FE + "exam.html?subject=To%C3%A1n&examCode=KT-XSS-UI"); await pg.wait_for_selector("#questionContainer input"); await pg.wait_for_timeout(600)
        an_toan = await pg.evaluate("window.__xss === undefined") and "<img" in await pg.inner_text("#questionContainer")
        await pg.goto(FE + "admin.html"); await pg.wait_for_timeout(1500)
        an_toan = an_toan and await pg.evaluate("window.__xss === undefined")
        ca("UI18", "Cau hoi chua ma HTML/script: hien dang chu, khong chay", True, an_toan)
        api("DELETE", f"/questions/{qid}", tok=tok)
        for e in api("GET", "/exams"):
            if e["ExamCode"] == "KT-XSS-UI": api("DELETE", f"/exams/{e['Id']}", tok=tok)
        await kiem_tra_v13(b, tok)
        await b.close()
        don_du_lieu(dau)
    print(f"\nTONG HOP: {sum(kq)}/{len(kq)} kich ban dat")

asyncio.run(main())
