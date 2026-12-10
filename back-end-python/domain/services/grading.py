"""Domain: chấm một câu hỏi theo từng dạng (thuần Python, không phụ thuộc web hay CSDL).

TN  trắc nghiệm 4 phương án     : đúng thì được trọn điểm của câu.
DS  đúng/sai gồm 4 ý            : đúng 1/2/3/4 ý được 10% / 25% / 50% / 100% điểm câu
                                  (theo đề tham khảo SPT của Trường ĐHSP Hà Nội: 0,1 / 0,25 / 0,5 / 1 điểm).
NG  trả lời ngắn                : đáp số thì so giá trị (nhận phân số, dấu phẩy thập phân); đáp án chữ thì so chữ.
TL  tự luận                     : máy KHÔNG chấm điểm; chỉ gợi ý nhận xét theo các ý chính, giáo viên chấm sau.
"""
import re
import unicodedata
from dataclasses import dataclass
from typing import List, Optional, Tuple

DS_FRACTION = (0.0, 0.1, 0.25, 0.5, 1.0)
NUMBER_TOLERANCE = 0.005  # đáp số thập phân làm tròn đến 2 chữ số sau dấu phẩy

_NUMBER = r"[+-]?(?:\d+(?:\.\d*)?|\.\d+)"
_NUMBER_RE = re.compile(rf"{_NUMBER}(?:/{_NUMBER})?")


@dataclass
class Grade:
    selected: str = ""
    text: str = ""
    is_correct: bool = False
    earned: float = 0.0
    blank: bool = True
    pending: bool = False  # bài tự luận đang chờ giáo viên chấm
    feedback: str = ""


def parse_number(value) -> Optional[float]:
    s = str(value or "").strip().replace("−", "-").replace(" ", "").replace(",", ".")
    if not _NUMBER_RE.fullmatch(s):
        return None
    if "/" in s:
        top, bottom = s.split("/")
        return float(top) / float(bottom) if float(bottom) != 0 else None
    return float(s)


def normalize_true_false(value) -> str:
    """'Đ,S,Đ,S' -> 'DSDS'. Dấu '-' là ý chưa chọn."""
    s = unicodedata.normalize("NFC", str(value or "")).upper().replace("Đ", "D")
    return re.sub(r"[\s,;|/]+", "", s)


def parse_key_points(text: str) -> List[Tuple[float, str, List[str]]]:
    """Mỗi dòng: điểm|ý cần có|từ khóa 1;từ khóa 2 (chỉ cần khớp một từ khóa). Sai định dạng thì ValueError."""
    result = []
    for line in str(text or "").splitlines():
        line = line.strip()
        if not line:
            continue
        parts = [p.strip() for p in line.split("|")]
        points = parse_number(parts[0])
        if len(parts) < 2 or points is None or points <= 0 or not parts[1]:
            raise ValueError(f"Ý chấm sai định dạng (điểm|ý cần có|từ khóa;từ khóa): {line[:60]}")
        keywords = [k.strip() for k in (parts[2] if len(parts) > 2 else "").split(";") if k.strip()]
        result.append((points, parts[1], keywords))
    return result


def _squash(text: str) -> str:
    s = unicodedata.normalize("NFC", str(text or "")).lower().replace("−", "-")
    s = re.sub(r"(?<=\d),(?=\d)", ".", s)
    return re.sub(r"\s+", "", s)


def suggest_essay(text: str, key_points: str, max_points: float) -> Tuple[float, str]:
    """Gợi ý nhận xét cho bài tự luận theo từ khóa. Chỉ để tham khảo, không phải điểm."""
    try:
        ideas = parse_key_points(key_points)
    except ValueError:
        ideas = []
    if not ideas:
        return 0.0, "Câu này chưa có danh sách ý chấm; hãy so với lời giải tham khảo hoặc chờ giáo viên chấm."
    body = _squash(text)
    found, missing, manual, score = [], [], [], 0.0
    for points, idea, keywords in ideas:
        if not keywords:
            manual.append(idea)
        elif any(_squash(k) in body for k in keywords):
            found.append(idea)
            score += points
        else:
            missing.append(idea)
    score = round(min(score, float(max_points)), 2)
    lines = [f"Gợi ý tự động (chỉ để tham khảo, chưa phải điểm): khoảng {score:g}/{float(max_points):g} điểm."]
    if found:
        lines.append("Đã nhắc tới: " + "; ".join(found) + ".")
    if missing:
        lines.append("Chưa thấy: " + "; ".join(missing) + ".")
    if manual:
        lines.append("Cần giáo viên đánh giá: " + "; ".join(manual) + ".")
    return score, "\n".join(lines)


def grade(question, selected: Optional[str], text: Optional[str] = None) -> Grade:
    kind = (question.question_type or "TN").upper()
    points = float(question.points or 1)
    correct = str(question.correct_answer or "").strip()

    if kind == "TL":
        body = str(text or "").strip()
        if not body:
            return Grade()
        _, feedback = suggest_essay(body, question.key_points, points)
        return Grade(text=body, blank=False, pending=True, feedback=feedback)

    if kind == "DS":
        chosen = normalize_true_false(selected)
        if not chosen or chosen == "----":
            return Grade()
        if len(chosen) != 4 or set(chosen) - set("DS-"):
            raise ValueError("Câu đúng/sai phải gửi đủ 4 ký tự gồm Đ, S hoặc - (ý bỏ trống).")
        hits = sum(1 for a, b in zip(chosen, normalize_true_false(correct)) if a == b)
        return Grade(selected=chosen, is_correct=hits == 4, earned=round(points * DS_FRACTION[hits], 2), blank=False,
                     feedback=f"Đúng {hits}/4 ý.")

    if kind == "NG":
        chosen = str(selected or "").strip()
        if not chosen:
            return Grade()
        mine, key = parse_number(chosen), parse_number(correct)
        if mine is not None and key is not None:
            ok = abs(mine - key) <= NUMBER_TOLERANCE + 1e-9
        else:  # đáp án là chữ (môn Tiếng Anh): nhiều cách viết được chấp nhận ngăn cách bằng dấu ;
            squeeze = lambda v: " ".join(v.split()).casefold()
            ok = squeeze(chosen) in [squeeze(a) for a in correct.split(";") if a.strip()]
        return Grade(selected=chosen, is_correct=ok, earned=points if ok else 0.0, blank=False)

    chosen = str(selected or "").strip().upper()
    if not chosen:
        return Grade()
    ok = correct.upper() == chosen
    return Grade(selected=chosen, is_correct=ok, earned=points if ok else 0.0, blank=False)
