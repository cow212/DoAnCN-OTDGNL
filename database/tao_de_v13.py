# -*- coding: utf-8 -*-
"""Sinh database/BoSung_DeV13.sql: đề mẫu theo cấu trúc SPT, câu tự luận cho cả 8 môn, đề luyện sinh bằng chương
trình (đáp án được tính chính xác) và đề tổng hợp theo kiểu HSA, V-ACT, TSA ghép từ ngân hàng câu hỏi của nhóm.

Chạy ở thư mục gốc dự án:  python database\\tao_de_v13.py
Tệp SQL chạy được nhiều lần: bộ đề đã có câu hỏi thì bỏ qua, không xóa dữ liệu cũ.
Toàn bộ nội dung do nhóm biên soạn, CHƯA được giáo viên bộ môn thẩm định.
"""
import glob
import json
import math
import os
import random
import sys
from fractions import Fraction
from math import comb

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "de_v13"))
sys.dont_write_bytecode = True
from noi_dung_spt import DOAN_DOC, DOC_HIEU, DUNG_SAI, TRA_LOI_NGAN, TU_LUAN  # noqa: E402
from noi_dung_tu_luan import TU_LUAN_THEM  # noqa: E402

rng = random.Random(40)  # cố định để chạy lại cho cùng kết quả
MA_MON = {"Toán": "TOAN", "Ngữ văn": "NGUVAN", "Tiếng Anh": "TIENGANH", "Vật lý": "VATLY", "Hóa học": "HOAHOC",
          "Sinh học": "SINH", "Địa lý": "DIALY", "Lịch sử": "LICHSU"}
DE_20 = {m: f"{k}-CD20" for m, k in MA_MON.items()}
DE_20["Sinh học"] = "SINH10-NHANBIET-20C"

BANK = {}
for path in sorted(glob.glob(os.path.join(HERE, "de_*", "*.json"))):
    with open(path, encoding="utf8") as f:
        rows = json.load(f)
    BANK[rows[0]["ExamCode"]] = rows


def lay_tn(mon, so_cau, diem):
    """Lấy câu trắc nghiệm có sẵn trong ngân hàng, rải đều qua các bộ đề của môn."""
    nguon = [BANK[c] for c in sorted(BANK) if BANK[c][0]["SubjectCategory"] == mon]
    out, i = [], 0
    while len(out) < so_cau and any(i < len(b) for b in nguon):
        for b in nguon:
            if i < len(b) and len(out) < so_cau and b[i]["Content"] not in {q["Content"] for q in out}:
                out.append(dict(b[i], QuestionType="TN", Points=diem))
        i += 1
    assert len(out) == so_cau, (mon, len(out), so_cau)
    return out


def cau(mon, loai, noi_dung, dap_an, diem, loi_giai="", phuong_an=("", "", "", ""), y_cham=""):
    return {"Content": noi_dung, "OptionA": phuong_an[0], "OptionB": phuong_an[1], "OptionC": phuong_an[2],
            "OptionD": phuong_an[3], "CorrectAnswer": dap_an, "SubjectCategory": mon, "Explanation": loi_giai,
            "QuestionType": loai, "Points": diem, "KeyPoints": y_cham}


def tu_luan(mon, de_bai, y, loi_giai, diem=None):
    """Điểm câu = tổng điểm các ý; nếu ép điểm khác thì co giãn điểm các ý theo tỉ lệ."""
    tong = sum(p for p, _, _ in y)
    diem = diem or round(tong, 2)
    dong = "\n".join(f"{round(p * diem / tong, 2):g}|{ten}|{tk}" for p, ten, tk in y)
    return cau(mon, "TL", de_bai, "", diem, loi_giai, y_cham=dong)


# ---------------------------------------------------------------- đề mẫu SPT
# môn: (phút, số câu TN, điểm TN, điểm mỗi câu Đ/S, điểm mỗi câu trả lời ngắn, [điểm từng câu tự luận])
SPT = {"Toán": (90, 16, .25, 1, .25, [1, 1, 1]), "Ngữ văn": (90, 10, .3, 0, 0, [3, 4]),
       "Vật lý": (60, 12, .25, 1, .5, [1, 1]), "Hóa học": (60, 20, .25, 1, .5, [1]),
       "Sinh học": (60, 12, .25, 1, .25, [1, 1, 1]), "Lịch sử": (60, 20, .25, 1, 0, [3]),
       "Địa lý": (60, 12, .25, 1, .5, [2]), "Tiếng Anh": (60, 28, .25, 0, .25, [2])}
CAU_TRUC = {"Toán": (16, 2, 4, 3), "Ngữ văn": (10, 0, 0, 2), "Vật lý": (12, 3, 4, 2), "Hóa học": (20, 2, 4, 1),
            "Sinh học": (12, 3, 4, 3), "Lịch sử": (20, 2, 0, 1), "Địa lý": (12, 3, 4, 1), "Tiếng Anh": (28, 0, 4, 1)}


def de_spt(mon):
    phut, so_tn, d_tn, d_ds, d_ng, d_tl = SPT[mon]
    if mon == "Ngữ văn":
        qs = [cau(mon, "TN", (f"Đọc đoạn trích: “{DOAN_DOC}”\n\n" if i == 0 else "(Dựa vào đoạn trích ở câu đọc hiểu đầu tiên) ") + c,
                  dung, d_tn, gt, pa) for i, (c, pa, dung, gt) in enumerate(DOC_HIEU)]
    else:
        qs = lay_tn(mon, so_tn, d_tn)
    qs += [cau(mon, "DS", c, a.replace("Đ", "D"), d_ds, gt, tuple(y)) for c, y, a, gt in DUNG_SAI.get(mon, [])]
    qs += [cau(mon, "NG", c, a, d_ng, gt) for c, a, gt in TRA_LOI_NGAN.get(mon, [])]
    qs += [tu_luan(mon, c, y, gt, d_tl[i]) for i, (c, y, gt) in enumerate(TU_LUAN[mon])]
    dem = tuple(sum(q["QuestionType"] == t for q in qs) for t in ("TN", "DS", "NG", "TL"))
    assert dem == CAU_TRUC[mon], (mon, dem)
    assert abs(sum(q["Points"] for q in qs) - 10) < 1e-9, (mon, sum(q["Points"] for q in qs))
    ma = f"SPT-{MA_MON[mon]}-MAU01"
    mo_ta = ("Đề mẫu theo cấu trúc SPT, thang 10 điểm. Nhóm biên soạn, chưa được giáo viên thẩm định."
             + ("" if mon == "Toán" else " Điểm từng phần do nhóm đặt."))
    return (ma, f"Đề mẫu SPT môn {mon}", mon, phut, mo_ta, "SPT", 0, qs)


# ---------------------------------------------------------------- đề luyện sinh bằng chương trình
def so(x):
    """Số kiểu Việt Nam: dấu phẩy thập phân, dấu trừ."""
    if isinstance(x, Fraction):
        return (f"{x.numerator}" if x.denominator == 1 else f"{x.numerator}/{x.denominator}").replace("-", "−")
    s = f"{round(float(x), 3):.3f}".rstrip("0").rstrip(".")
    return s.replace(".", ",").replace("-", "−")


def tn(mon, noi_dung, dung, nhieu, loi_giai):
    """Câu trắc nghiệm 4 phương án khác nhau; vị trí đáp án đúng được trộn."""
    pa = [dung]
    for v in nhieu:
        if v not in pa and len(pa) < 4:
            pa.append(v)
    k = 1
    while len(pa) < 4:  # phòng khi phương án nhiễu trùng nhau
        v = f"{dung} (+{k})"
        pa.append(v)
        k += 1
    rng.shuffle(pa)
    return cau(mon, "TN", noi_dung, "ABCD"[pa.index(dung)], 1, loi_giai, tuple(pa))


def toan_csc():
    u, d, n = rng.randint(-5, 12), rng.choice([2, 3, 4, 5, 7]), rng.randint(8, 30)
    r = u + (n - 1) * d
    return tn("Toán", f"Cấp số cộng (un) có u1 = {so(Fraction(u))} và công sai d = {d}. Số hạng u{n} bằng:", so(Fraction(r)),
              [so(Fraction(v)) for v in (r + d, r - d, u + n * d + 1, n * d)], f"u{n} = u1 + {n - 1}d = {r}.")


def toan_csn():
    u, q, n = rng.randint(1, 5), rng.choice([2, 3]), rng.randint(4, 7)
    r = u * q ** (n - 1)
    return tn("Toán", f"Cấp số nhân (un) có u1 = {u} và công bội q = {q}. Số hạng u{n} bằng:", str(r),
              [str(v) for v in (u * q ** n, u * q ** (n - 2), u + (n - 1) * q, r + q)], f"u{n} = {u}·{q}^{n - 1} = {r}.")


def toan_dao_ham():
    a, b, c, x = rng.randint(1, 4), rng.randint(2, 6), rng.randint(1, 9), rng.randint(1, 3)
    r = 3 * a * x * x + 2 * b * x - c
    return tn("Toán", f"Cho f(x) = {a}x³ + {b}x² − {c}x. Giá trị f′({x}) bằng:", so(Fraction(r)),
              [so(Fraction(v)) for v in (r + c, r + 2 * c, 3 * a * x * x - c, a * x ** 3 + b * x * x - c * x)],
              f"f′(x) = {3 * a}x² + {2 * b}x − {c}.")


def toan_tich_phan():
    a, b, m = rng.randint(1, 4) * 2, rng.randint(1, 9), rng.randint(2, 5)
    r = a * m * m // 2 + b * m
    return tn("Toán", f"Tích phân của hàm số y = {a}x + {b} trên đoạn [0; {m}] bằng:", str(r),
              [str(v) for v in (a * m + b, r + b, a * m * m + b * m, r - m)], f"Nguyên hàm {a // 2}x² + {b}x, thay x = {m} được {r}.")


def toan_to_hop():
    n, k = rng.randint(6, 12), rng.randint(2, 4)
    r = comb(n, k)
    return tn("Toán", f"Số cách chọn {k} bạn từ một nhóm {n} bạn là:", str(r),
              [str(v) for v in (math.perm(n, k), comb(n, k - 1), comb(n + 1, k), n * k)], f"C({n}, {k}) = {r}.")


def toan_xac_suat():
    d, x = rng.randint(3, 6), rng.randint(3, 7)
    r = Fraction(comb(d, 2), comb(d + x, 2))
    return tn("Toán", f"Hộp có {d} bi đỏ và {x} bi xanh. Lấy ngẫu nhiên 2 bi. Xác suất lấy được 2 bi đỏ là:", so(r),
              [so(v) for v in (Fraction(d, d + x), Fraction(d * d, (d + x) ** 2), Fraction(comb(x, 2), comb(d + x, 2)), 1 - r)],
              f"C({d},2)/C({d + x},2) = {so(r)}.")


def toan_log():
    a, k, c = rng.choice([2, 3, 5]), rng.randint(2, 4), rng.randint(1, 9)
    r = a ** k + c
    return tn("Toán", f"Nghiệm của phương trình log cơ số {a} của (x − {c}) bằng {k} là:", f"x = {r}",
              [f"x = {v}" for v in (a ** k - c, a * k + c, a ** k, k ** a + c)], f"x − {c} = {a}^{k} nên x = {r}.")


def toan_mu():
    a, x, c = rng.choice([2, 3, 5]), rng.randint(2, 5), rng.randint(1, 3)
    return tn("Toán", f"Nghiệm của phương trình {a}^(x + {c}) = {a ** (x + c)} là:", f"x = {x}",
              [f"x = {v}" for v in (x + c, x - 1, x + 2 * c, x + 1)], f"x + {c} = {x + c}.")


def toan_vecto():
    u = [rng.randint(-4, 4) for _ in range(3)]
    v = [rng.randint(-4, 4) for _ in range(3)]
    r = sum(i * j for i, j in zip(u, v))
    t = lambda w: "(" + "; ".join(so(Fraction(i)) for i in w) + ")"
    return tn("Toán", f"Trong không gian Oxyz, tích vô hướng của u = {t(u)} và v = {t(v)} bằng:", so(Fraction(r)),
              [so(Fraction(k)) for k in (-r if r else 5, r + 2, r - 3, sum(u) + sum(v), r + 7)], "Nhân từng tọa độ tương ứng rồi cộng.")


def toan_viet():
    x1, x2 = rng.randint(-6, 6) or 1, rng.randint(-6, 6) or 2
    s, p = x1 + x2, x1 * x2
    # Bỏ hạng tử bằng 0 (x1 = −x2 thì không ghi "+ 0x").
    pt = "x²" + (f" {'−' if s > 0 else '+'} {abs(s)}x" if s else "") + f" {'+' if p > 0 else '−'} {abs(p)} = 0"
    r = s * s - 2 * p
    return tn("Toán", f"Gọi x1, x2 là hai nghiệm của phương trình {pt}. Giá trị x1² + x2² bằng:", so(Fraction(r)),
              [so(Fraction(v)) for v in (s * s, r + 2 * p, s * s + 2 * p, r + 1)], f"S = {s}, P = {p}; S² − 2P = {r}.")


def ly_chuyen_dong():
    v, t = rng.randint(4, 25) * 2, rng.randint(2, 8)
    return tn("Vật lý", f"Một xe chuyển động thẳng đều với tốc độ {v} km/h trong {t} giờ. Quãng đường đi được là:", f"{v * t} km",
              [f"{x} km" for x in (v + t, v * t + v, v * t // 2, v * (t - 1))], "s = v·t.")


def ly_roi():
    t = rng.randint(2, 7)
    return tn("Vật lý", f"Vật rơi tự do (g = 10 m/s²) trong {t} s. Quãng đường rơi được là:", f"{5 * t * t} m",
              [f"{x} m" for x in (10 * t, 10 * t * t, 5 * t, 5 * t * t + 10)], "s = gt²/2.")


def ly_newton():
    m, a = rng.randint(2, 20), rng.randint(2, 6)
    return tn("Vật lý", f"Lực {m * a} N tác dụng lên vật khối lượng {m} kg đứng yên trên mặt phẳng nhẵn. Gia tốc của vật là:", f"{a} m/s²",
              [f"{x} m/s²" for x in (a * 2, m, a + 1, a * m * m)], "a = F/m.")


def ly_dong_nang():
    m, v = rng.randint(1, 8) * 2, rng.randint(2, 10)
    r = m * v * v // 2
    return tn("Vật lý", f"Vật khối lượng {m} kg chuyển động với tốc độ {v} m/s có động năng:", f"{r} J",
              [f"{x} J" for x in (m * v, m * v * v, r // 2, m * v // 2)], "Wđ = mv²/2.")


def ly_ohm():
    r, i = rng.randint(3, 30), rng.randint(2, 6)
    return tn("Vật lý", f"Đặt hiệu điện thế {r * i} V vào hai đầu điện trở {r} Ω. Cường độ dòng điện là:", f"{i} A",
              [f"{x} A" for x in (i * 2, r, i + 3, r * i)], "I = U/R.")


def ly_noi_tiep():
    a, b = rng.randint(2, 20), rng.randint(2, 20)
    return tn("Vật lý", f"Hai điện trở {a} Ω và {b} Ω mắc nối tiếp. Điện trở tương đương là:", f"{a + b} Ω",
              [f"{x} Ω" for x in (so(Fraction(a * b, a + b)), a * b, abs(a - b) or 1, a + b + 2)], "R = R1 + R2.")


def ly_cong_suat():
    u, i = rng.choice([12, 24, 110, 220]), rng.randint(2, 6)
    return tn("Vật lý", f"Một thiết bị hoạt động ở {u} V với dòng điện {i} A. Công suất tiêu thụ là:", f"{u * i} W",
              [f"{x} W" for x in (u + i, u // i, u * i * i, u * i // 2)], "P = UI.")


def ly_song():
    f, l = rng.choice([20, 40, 50, 100, 200]), rng.choice([0.2, 0.5, 1.5, 2, 3])
    return tn("Vật lý", f"Sóng có tần số {f} Hz, bước sóng {so(l)} m truyền với tốc độ:", f"{so(f * l)} m/s",
              [f"{so(x)} m/s" for x in (f / l, f + l, f * l * 2, f * l / 10)], "v = λf.")


def ly_dong_luong():
    m, v = rng.randint(2, 15), rng.randint(3, 12)
    return tn("Vật lý", f"Động lượng của vật {m} kg đang chuyển động {v} m/s có độ lớn:", f"{m * v} kg·m/s",
              [f"{x} kg·m/s" for x in (m + v, m * v * v, m * v * 2, m * v * v // 2)], "p = mv.")


def ly_cong():
    f, s = rng.randint(5, 40) * 2, rng.randint(2, 12)
    return tn("Vật lý", f"Lực {f} N cùng hướng chuyển động làm vật đi được {s} m. Công của lực là:", f"{f * s} J",
              [f"{x} J" for x in (f + s, f * s // 2, f // 2, f * s + f)], "A = F·s.")


CHAT = [("NaOH", 40), ("CaCO3", 100), ("H2SO4", 98), ("NaCl", 58.5), ("CuSO4", 160), ("Fe", 56), ("Al", 27),
        ("Mg", 24), ("CO2", 44), ("H2O", 18), ("KOH", 56), ("Zn", 65), ("Cu", 64), ("O2", 32), ("HCl", 36.5)]


def hoa_so_mol():
    ten, m = rng.choice(CHAT)
    n = rng.choice([0.1, 0.2, 0.25, 0.3, 0.5, 1.5, 2])
    return tn("Hóa học", f"Số mol có trong {so(m * n)} g {ten} (M = {so(m)}) là:", f"{so(n)} mol",
              [f"{so(x)} mol" for x in (n * 2, n / 2, n + 0.1, n * 10)], "n = m/M.")


def hoa_khoi_luong():
    ten, m = rng.choice(CHAT)
    n = rng.choice([0.1, 0.2, 0.3, 0.4, 0.5, 2, 3])
    return tn("Hóa học", f"Khối lượng của {so(n)} mol {ten} (M = {so(m)}) là:", f"{so(m * n)} g",
              [f"{so(x)} g" for x in (m / n, m * n * 2, m * n + 10, m * n / 10)], "m = n·M.")


def hoa_the_tich():
    n = rng.choice([0.1, 0.2, 0.3, 0.5, 0.75, 1.5, 2, 3])
    return tn("Hóa học", f"Thể tích của {so(n)} mol khí ở điều kiện chuẩn (24,79 L/mol) là:", f"{so(n * 24.79)} L",
              [f"{so(x)} L" for x in (n * 22.4, n * 24.79 * 2, 24.79 / n + 1, n * 12.395)], "V = n·24,79.")


def hoa_nong_do():
    v, c = rng.choice([0.1, 0.2, 0.25, 0.4, 0.5, 2]), rng.choice([0.1, 0.2, 0.5, 1, 1.5, 2])
    return tn("Hóa học", f"Hòa tan {so(c * v)} mol chất tan thành {so(v)} lít dung dịch. Nồng độ mol là:", f"{so(c)} M",
              [f"{so(x)} M" for x in (c * v * v, c * 2, c / 2, c + 0.3)], "CM = n/V.")


def hoa_ph():
    k = rng.randint(1, 5)
    acid = rng.random() < 0.5
    chat, ph = ("HCl", k) if acid else ("NaOH", 14 - k)
    return tn("Hóa học", f"pH của dung dịch {chat} {so(10 ** -k) if k < 4 else '10^(−' + str(k) + ')'} M ở 25 °C là:", str(ph),
              [str(v) for v in (14 - ph, ph + 1, ph - 1, 7)], "pH = −log[H⁺]; với base thì pH = 14 − pOH.")


def hoa_phan_tram():
    ten, nt, m_nt, so_nt, m = rng.choice([("CaCO3", "Ca", 40, 1, 100), ("NaOH", "Na", 23, 1, 40), ("CuSO4", "Cu", 64, 1, 160),
                                          ("Fe2O3", "Fe", 56, 2, 160), ("SO2", "S", 32, 1, 64), ("NH4NO3", "N", 14, 2, 80),
                                          ("MgO", "Mg", 24, 1, 40), ("CO2", "C", 12, 1, 44), ("H2O", "H", 1, 2, 18)])
    r = 100 * m_nt * so_nt / m
    return tn("Hóa học", f"Phần trăm khối lượng của {nt} trong {ten} (M = {m}) gần nhất với:", f"{so(round(r, 1))}%",
              [f"{so(round(x, 1))}%" for x in (100 - r, r / 2 + 3, r + 7.5, r * 0.75)], f"%{nt} = {so_nt}·{m_nt}/{m}·100%.")


def hoa_pha_loang():
    c1, v1, k = rng.choice([1, 2, 4]), rng.choice([50, 100, 150, 200]), rng.choice([2, 4, 5])
    return tn("Hóa học", f"Pha loãng {v1} mL dung dịch {c1} M thành {v1 * k} mL. Nồng độ mới là:", f"{so(c1 / k)} M",
              [f"{so(x)} M" for x in (c1 * k, c1 / (k + 1), c1 - 0.1 * k, c1)], "C1V1 = C2V2.")


MAU = {"Toán": [toan_csc, toan_csn, toan_dao_ham, toan_tich_phan, toan_to_hop, toan_xac_suat, toan_log, toan_mu, toan_vecto, toan_viet],
       "Vật lý": [ly_chuyen_dong, ly_roi, ly_newton, ly_dong_nang, ly_ohm, ly_noi_tiep, ly_cong_suat, ly_song, ly_dong_luong, ly_cong],
       "Hóa học": [hoa_so_mol, hoa_khoi_luong, hoa_the_tich, hoa_nong_do, hoa_ph, hoa_phan_tram, hoa_pha_loang]}
DA_CO = set()


def sinh_cau(mon, so_cau):
    out, i = [], 0
    while len(out) < so_cau:
        q = MAU[mon][i % len(MAU[mon])]()
        i += 1
        if q["Content"] not in DA_CO and "(+" not in q["OptionA"] + q["OptionB"] + q["OptionC"] + q["OptionD"]:
            DA_CO.add(q["Content"])
            out.append(q)
        assert i < so_cau * 30, mon
    return out


def tat_ca_de():
    de = [de_spt(m) for m in SPT]
    for mon, ma in MA_MON.items():
        qs = [tu_luan(mon, c, y, gt) for c, y, gt in TU_LUAN_THEM[mon][2:]]
        de.append((f"{ma}-TULUAN01", f"Đề tự luận {mon} số 01", mon, 60,
                   "3 câu tự luận, AI hoặc giáo viên chấm. Nhóm biên soạn, chưa được giáo viên thẩm định.", "CD", 0, qs))
    for mon, n in (("Toán", 6), ("Vật lý", 4), ("Hóa học", 4)):
        for i in range(1, n + 1):
            de.append((f"{MA_MON[mon]}-LT{i:02d}", f"Luyện tính toán {mon} số {i:02d}", mon, 30,
                       "20 câu trắc nghiệm tính toán, đáp án được tính bằng chương trình.", "CD", 0,
                       sinh_cau(mon, 20)))

    def nhan(qs):
        return [dict(q, Points=1) for q in qs]

    def bank(mon, n, lech):
        nguon = [q for c in sorted(BANK) if BANK[c][0]["SubjectCategory"] == mon for q in BANK[c]]
        return [dict(nguon[(lech + i) % len(nguon)], QuestionType="TN", Points=1) for i in range(n)]

    ghep = "Đề rút gọn ghép từ ngân hàng câu hỏi của nhóm để luyện tốc độ; không phải đề chính thức."
    for i in (1, 2):
        qs = (sinh_cau("Toán", 20) + nhan(bank("Ngữ văn", 10, 7 * i)) + nhan(bank("Tiếng Anh", 10, 11 * i))
              + sinh_cau("Vật lý", 5) + sinh_cau("Hóa học", 5))
        de.append((f"HSA-TH{i:02d}", f"Đề luyện HSA rút gọn số {i:02d}", "Tổng hợp", 65, ghep, "HSA", 0, qs))
        qs = (nhan(bank("Ngữ văn", 10, 13 * i)) + nhan(bank("Tiếng Anh", 10, 5 * i)) + sinh_cau("Toán", 10)
              + nhan(bank("Sinh học", 4, 9 * i)) + nhan(bank("Lịch sử", 3, 9 * i)) + nhan(bank("Địa lý", 3, 9 * i)))
        de.append((f"VACT-TH{i:02d}", f"Đề luyện V-ACT rút gọn số {i:02d}", "Tổng hợp", 50, ghep, "VACT", 0, qs))
    for i in (1, 2):
        qs = sinh_cau("Toán", 20) + sinh_cau("Vật lý", 10) + sinh_cau("Hóa học", 10)
        de.append((f"TSA-TH{i:02d}", f"Đề luyện tư duy Toán và Khoa học số {i:02d}", "Tổng hợp", 60, ghep, "TSA", 0, qs))
    return de


def s(v):
    return "N'" + str(v).replace("'", "''") + "'"


COT = ["Content", "OptionA", "OptionB", "OptionC", "OptionD", "CorrectAnswer", "SubjectCategory", "Explanation",
       "ExamCode", "QuestionType", "Points", "KeyPoints"]


def gia_tri(q, ma):
    q = dict(q, ExamCode=ma)
    return "(" + ",".join(f"{q['Points']:g}" if c == "Points" else s(q.get(c, "")) for c in COT) + ")"


def main():
    dong = ["-- Tệp sinh tự động bởi database/tao_de_v13.py (không sửa tay).",
            "-- Đề mẫu SPT, tự luận 8 môn, đề luyện tính toán và đề tổng hợp. Chạy nhiều lần vẫn an toàn.",
            "SET QUOTED_IDENTIFIER ON;", "USE OnThiDGNL_DB;", "SET NOCOUNT ON;", "GO"]
    de = tat_ca_de()
    assert len({d[0] for d in de}) == len(de)
    n = 0
    for ma, ten, mon, phut, mo_ta, loai, thu, qs in de:
        n += len(qs)
        dong += [f"IF NOT EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = {s(ma)})",
                 "    INSERT INTO dbo.Exams (ExamCode, Title, SubjectCategory, DurationMinutes, Description, ExamType, IsTrial)",
                 f"    VALUES ({s(ma)}, {s(ten)}, {s(mon)}, {phut}, {s(mo_ta)}, {s(loai)}, {thu});",
                 f"IF NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = {s(ma)})",
                 f"INSERT INTO dbo.Questions ({', '.join(COT)}) VALUES\n" + ",\n".join(gia_tri(q, ma) for q in qs) + ";", "GO"]
    # Thêm 2 câu tự luận vào đề 20 câu sẵn có của từng môn (chỉ khi đề đó tồn tại và chưa có câu này).
    them = 0
    for mon, ma in DE_20.items():
        for c, y, gt in TU_LUAN_THEM[mon][:2]:
            q = tu_luan(mon, c, y, gt)
            them += 1
            dong += [f"IF EXISTS (SELECT 1 FROM dbo.Exams WHERE ExamCode = {s(ma)})",
                     f"   AND NOT EXISTS (SELECT 1 FROM dbo.Questions WHERE ExamCode = {s(ma)} AND Content = {s(c)})",
                     f"INSERT INTO dbo.Questions ({', '.join(COT)}) VALUES\n{gia_tri(q, ma)};", "GO"]
        dong += [f"UPDATE dbo.Exams SET DurationMinutes = 45 WHERE ExamCode = {s(ma)} AND DurationMinutes = 25;", "GO"]
    # Đặt tên dễ đọc cho các bộ đề cũ đang lấy mã làm tên.
    for mon, k in MA_MON.items():
        goc = "SINH10-GK1" if mon == "Sinh học" else k
        for i in (1, 2, 3):
            for ma in ([f"SINH10-GK1-MD0{i}", f"SINH10-GK1-DE0{i}"] if mon == "Sinh học" else [f"{goc}-DE0{i}"]):
                dong.append(f"UPDATE dbo.Exams SET Title = {s(f'Đề luyện {mon} số 0{i}')} WHERE ExamCode = {s(ma)} AND Title = ExamCode;")
        dong.append(f"UPDATE dbo.Exams SET Title = {s(f'Đề tổng ôn {mon} (20 câu + tự luận)')} WHERE ExamCode = {s(DE_20[mon])} AND Title = ExamCode;")
    dong += ["GO", "SELECT ExamType, COUNT(*) AS SoBoDe FROM dbo.Exams GROUP BY ExamType;",
             "SELECT QuestionType, COUNT(*) AS SoCau FROM dbo.Questions GROUP BY QuestionType;", "GO"]
    out = os.path.join(HERE, "BoSung_DeV13.sql")
    with open(out, "w", encoding="utf-8") as f:
        f.write("\n".join(dong) + "\n")
    print(f"{len(de)} bộ đề mới, {n} câu; thêm {them} câu tự luận vào đề 20 câu -> {out}")


if __name__ == "__main__":
    main()
