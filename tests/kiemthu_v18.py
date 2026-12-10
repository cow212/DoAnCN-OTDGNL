# -*- coding: utf-8 -*-
"""Kiem thu hoi quy cho cac loi tim thay khi ra soat ban V18.

Can back-end cong 8000 va front-end cong 5500 dang chay: python tests/kiemthu_v18.py
(du lieu tam: tai khoan kt18_*, cau hoi va bo de KT18-* duoc xoa o cuoi)."""
import asyncio, json, os, secrets, sys, tempfile
from playwright.async_api import async_playwright

from chung import call

T = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(T, "..", "back-end-python"))
FE = "http://localhost:5500/presentation/pages/"
kq = []


def ca(ma, ten, mong, thuc):
    ok = str(mong) == str(thuc); kq.append(ok)
    print(f"{ma:5}{ten:62}{str(mong):>12}{str(thuc):>12}  {'DAT' if ok else 'KHONG DAT'}")


def api(m, path, body=None, tok=None):
    s, t = call(m, path, body, tok)
    if s >= 300:
        raise RuntimeError(f"{m} {path}: {s} {t[:200]}")
    try:
        return json.loads(t)
    except ValueError:
        return t


async def thu(ma, ten, ham):
    """Chay mot nhom ca; loi ngoai du kien thi tinh la mot ca khong dat, cac nhom sau van chay."""
    try:
        await ham()
    except Exception as e:  # noqa
        ca(ma, ten + ": " + type(e).__name__, "chay duoc", "loi")


async def dang_nhap(ctx, u, p):
    pg = await ctx.new_page()
    pg.set_default_timeout(15000)
    await pg.goto(FE + "login.html")
    await pg.fill("#loginUsername", u); await pg.fill("#loginPassword", p)
    await pg.click("#loginForm button[type=submit]")
    await pg.wait_for_function("localStorage.getItem('user') !== null")
    await pg.wait_for_timeout(1400)
    return pg


def so_cau(adm, ma_de):
    return len(api("GET", "/questions?examCode=" + ma_de, tok=adm))


def don_kt18(adm):
    for q in api("GET", "/questions", tok=adm):
        if (q.get("ExamCode") or "").startswith("KT18-"):
            api("DELETE", f"/questions/{q['Id']}", tok=adm)
    for e in api("GET", "/exams"):
        if e["ExamCode"].startswith("KT18-"):
            api("DELETE", f"/exams/{e['Id']}", tok=adm)


def kt_ai():
    """Bai dang duoc AI cham thi lan bam them khong duoc tru han muc moi gio."""
    from application.interfaces.ai_grader import AiUnavailable
    from application.use_cases import ai_grading_use_case as m
    from domain.entities.exam_result import AnswerRecord, ExamAttempt

    bai = ExamAttempt(user_id=1, exam_code="KT18", subject_category="Toán", total_questions=1, correct_count=0,
                      blank_count=0, score_percentage=0)
    bai.id = 987654
    cau = AnswerRecord(question_id=1, selected_answer="", is_correct=False, content="x", question_type="TL",
                       points=1, text_answer="bai lam")

    class Kho:
        def get_by_id(self, i): return bai
        def get_answers(self, i): return [cau]

    class May:
        model = "gia"
        def is_configured(self): return True

    class HanMuc:
        goi = 0
        def allow(self, k): HanMuc.goi += 1; return True

    m._dang_cham.add(bai.id)
    try:
        try:
            m.AiGradingUseCase(Kho(), May(), HanMuc()).grade(bai.id, 1)
            loi = "khong bao"
        except AiUnavailable:
            loi = "bao ban"
    finally:
        m._dang_cham.discard(bai.id)
    ca("R01", "AI: bai dang duoc cham thi bao dang cham", "bao ban", loi)
    ca("R02", "AI: lan bam them khong bi tru han muc", 0, HanMuc.goi)


async def main():
    adm = api("POST", "/auth/login", {"Username": "admin", "Password": "Admin@123"})["AccessToken"]
    ten = "kt18_" + secrets.token_hex(3)
    mk = "Kt18@" + secrets.token_hex(4)
    api("POST", "/auth/register", {"FullName": "KT V18", "Username": ten, "Password": mk})
    don_kt18(adm)
    kt_ai()
    tmp = tempfile.mkdtemp(prefix="kt18_")
    loi_js = []
    async with async_playwright() as p:
        kenh = os.getenv("BROWSER_CHANNEL", "msedge")
        try:
            b = await p.chromium.launch(channel=kenh or None, headless=True)
        except Exception:
            b = await p.chromium.launch(headless=True)
        ctx = await b.new_context(locale="vi-VN", viewport={"width": 1366, "height": 860})
        ctx.on("page", lambda pg: pg.on("pageerror", lambda e: loi_js.append(str(e))))
        pg = await dang_nhap(ctx, ten, mk)
        dem_cau = "document.querySelectorAll('#questionContainer [data-qid]').length"

        async def lam_lai_de_tong_hop():
            n = so_cau(adm, "HSA-TH01")
            await pg.goto(FE + "exam.html?examCode=HSA-TH01")
            await pg.wait_for_function("typeof sessionId === 'number'")
            await pg.locator("#questionContainer input[type=radio]").first.check()
            await pg.click("#submitExamBtn"); await pg.click("#blankOk")
            await pg.wait_for_selector("#resultBox:not(.hidden)")
            await pg.goto(FE + "lich-su.html"); await pg.wait_for_selector("#historyBody a")
            goi_y = await pg.inner_text("#suggestText") + await pg.inner_text("#suggestLinks")
            ca("R03", "Lich su: khong goi y 'mon Tong hop'", False, "môn Tổng hợp" in goi_y or "Môn cần ôn thêm: Tổng hợp" in goi_y)
            await pg.click("#historyBody a:has-text('Làm lại')")
            await pg.wait_for_url("**/exam.html?*")
            await pg.wait_for_timeout(2500)
            ca("R04", "Lich su > Lam lai de tong hop HSA-TH01: so cau hien ra", n, await pg.evaluate(dem_cau))

        async def giu_dap_an():
            await pg.goto(FE + "exam.html?examCode=SPT-TOAN-MAU01")
            await pg.wait_for_function("typeof sessionId === 'number'")
            truoc = await pg.evaluate("sessionId")
            await pg.locator("#questionContainer .option-row").nth(1).click()
            hang = pg.locator(".ds-row")
            await hang.nth(0).locator("label").nth(0).click(); await hang.nth(1).locator("label").nth(1).click()
            await pg.locator("#questionContainer input[type=text]").first.fill("39")
            await pg.locator("#questionContainer textarea").first.fill("Dong 1\nDong 2")
            doc = """[(document.querySelector('#questionContainer .option-row input:checked')||{}).value || '',
                [...document.querySelectorAll('.ds-row')].slice(0,2).map(r => (r.querySelector('input:checked')||{}).value || '-').join(''),
                document.querySelector('#questionContainer input[type=text]').value,
                document.querySelector('#questionContainer textarea').value]"""
            mong = await pg.evaluate(doc)
            await pg.reload(); await pg.wait_for_function("typeof sessionId === 'number'"); await pg.wait_for_timeout(600)
            ca("R05", "Tai lai trang khi dang thi: giu nguyen luot thi", truoc, await pg.evaluate("sessionId"))
            ca("R06", "Tai lai trang khi dang thi: giu dap an ca 4 dang cau", True, await pg.evaluate(doc) == mong and mong[0] == "B")
            ca("R07", "Tai lai trang: thanh tien do dem lai cac cau da lam", True, (await pg.locator(".progressText").first.inner_text()).startswith("4/"))
            await pg.click("#submitExamBtn"); await pg.click("#blankOk"); await pg.wait_for_selector("#resultBox:not(.hidden)")
            ca("R08", "Nop bai xong thi xoa ban nhap cua luot do", None, await pg.evaluate("k => sessionStorage.getItem(k)", f"bai-nhap:{truoc}"))
            await pg.goto(FE + "exam.html?examCode=SPT-TOAN-MAU01")
            await pg.wait_for_function("typeof sessionId === 'number'"); await pg.wait_for_timeout(600)
            ca("R09", "Luot thi moi bat dau voi bai trong", 0, await pg.evaluate("document.querySelectorAll('#questionContainer input:checked').length"))

        async def trang_chu():
            await pg.goto(FE + "index.html"); await pg.wait_for_function("typeof allQuestions !== 'undefined' && allQuestions.length > 0")
            n = await pg.evaluate("(setsOf('Toán').find(s => s.code === 'HSA-TH01') || {}).count || 0")
            await pg.goto(FE + "exam.html?subject=" + "To%C3%A1n" + "&examCode=HSA-TH01&mode=on-tap")
            await pg.wait_for_selector("#questionContainer [data-qid]")
            ca("R10", "Trang chu: so cau mon Toan cua de tong hop khop trang lam bai", n, await pg.evaluate(dem_cau))

        await thu("R03", "Lam lai de tong hop", lam_lai_de_tong_hop)
        await thu("R05", "Giu dap an", giu_dap_an)
        await thu("R10", "Trang chu", trang_chu)
        await ctx.close()

        ctx = await b.new_context(locale="vi-VN", viewport={"width": 1366, "height": 860})
        ctx.on("page", lambda pg: pg.on("pageerror", lambda e: loi_js.append(str(e))))
        ad = await dang_nhap(ctx, "admin", "Admin@123")
        ad.on("dialog", lambda d: asyncio.ensure_future(d.accept()))

        async def nhan():
            await ad.goto(FE + "admin.html"); await ad.wait_for_selector("[data-edit]")
            chu = [(await ad.inner_text(s)).strip() for s in ("#recordEditBtn", "#recordDeleteBtn", "#recordActionSelect option")]
            ca("R11", "Quan tri: nut chon nhanh ghi dung doi tuong la cau hoi", "Sửa câu|Xóa câu|Chọn câu hỏi", "|".join(chu))

        async def nhap_csv():
            f = os.path.join(tmp, "de.csv")
            with open(f, "w", encoding="utf-8-sig", newline="") as o:
                o.write('QuestionType,Content,Points,KeyPoints,SubjectCategory,ExamCode,Explanation\r\n'
                        'TL,"Giai phuong trinh, trinh bay loi giai",1,"0.5|Y mot|a\r\n0.5|Y hai|b",Toán,KT18-CSV,"Co dau ""ngoac"""\r\n'
                        'TL,Cau thu hai,1,,Toán,KT18-CSV,\r\n')
            await ad.goto(FE + "admin.html"); await ad.wait_for_selector("[data-edit]")
            await ad.click("#openImportBtn"); await ad.set_input_files("#importFile", f)
            await ad.wait_for_function("document.getElementById('importMsg').textContent.startsWith('Đã đọc')")
            ca("R12", "Nhap CSV co o nhieu dong: doc dung so cau", "Đã đọc 2 câu, hợp lệ 2 câu.", await ad.inner_text("#importMsg"))
            # bam hai lan lien tiep
            await ad.evaluate("() => { const b = document.getElementById('startImport'); b.click(); b.click(); }")
            await ad.wait_for_timeout(2500)
            await ad.click("#startImport"); await ad.wait_for_timeout(1500)
            ds = [q for q in api("GET", "/questions", tok=adm) if q.get("ExamCode") == "KT18-CSV"]
            ca("R13", "Bam 'Tai de len' nhieu lan: khong luu trung", 2, len(ds))
            y = next((q["KeyPoints"] for q in ds if q["KeyPoints"]), "")
            ca("R14", "Y cham nhieu dong tu CSV duoc luu du 2 dong", 2, len([d for d in y.splitlines() if d.strip()]))

        async def gui_trung():
            await ad.goto(FE + "admin.html"); await ad.wait_for_selector("[data-edit]")
            await ad.select_option("#qType", "TL"); await ad.fill("#qContent", "KT18 cau them tay")
            await ad.fill("#qExamCode", "KT18-TAY")
            await ad.evaluate("() => { const f = document.getElementById('questionForm'); f.requestSubmit(); f.requestSubmit(); }")
            await ad.wait_for_timeout(2500)
            ca("R15", "Them cau hoi, bam dup: chi tao mot cau", 1,
               len([q for q in api("GET", "/questions", tok=adm) if q.get("ExamCode") == "KT18-TAY"]))

        async def diem_le():
            await ad.goto(FE + "cham-bai.html")
            await ad.uncheck("#onlyPending"); await ad.wait_for_selector("#list input[name=points]")
            hop_le = await ad.evaluate("() => { const i = document.querySelector('#list input[name=points]'); i.value = '0.33'; return i.checkValidity(); }")
            ca("R16", "Cham tu luan: o diem nhan 0,33", True, hop_le)

        await thu("R11", "Nhan nut", nhan)
        await thu("R12", "Nhap CSV", nhap_csv)
        await thu("R15", "Gui trung", gui_trung)
        await thu("R16", "Diem le", diem_le)
        await ctx.close()
        await b.close()
    ca("R17", "Khong co loi JavaScript tren cac trang da mo", 0, len(loi_js))
    for e in loi_js[:5]:
        print("   ", e)
    don_kt18(adm)
    for u in api("GET", "/users", tok=adm):
        if u["Username"] == ten:
            api("DELETE", f"/users/{u['Id']}", tok=adm)
    print(f"\nTong: {sum(kq)}/{len(kq)} ca dat")
    sys.exit(0 if all(kq) else 1)


asyncio.run(main())
