"""Application use case: Tự động lập lộ trình ôn thi theo mục tiêu điểm & ngày thi.

Điểm quan trọng:
- Số "tuần" sinh ra luôn co giãn theo thời gian thực của người học:
  n_tuần = clamp(ceil(số_ngày_còn_lại / 7), 1, 24) → không bao giờ hát ra
  hàng trăm tuần). Nếu khoảng thời gian dài hơn 24 tuần, mỗi item được
  tính như một "chặng nguyệt" có ngày bắt đầu/kết thúc trải phủ toàn
  khoảng thời gian.
- Gemini trả về JSON thuần túy theo cấu trúc mảng; nếu lỗi/quá tải/quá
  hạn mức → tự sinh lộ trình dự phòng (rule-based) để API không bao giờ
  trả 500 vì AI.
"""
import math
from dataclasses import dataclass, field
from datetime import date, timedelta
from typing import List, Optional, Tuple

from application.dto.roadmap import RoadmapRequestDto
from application.interfaces.repositories import IRoadmapRepository
from infrastructure.ai.gemini_client import GeminiClient

MAX_WEEK_SEGMENTS = 24          # trần số tuần (chống tràn layout / prompt dài)
DAYS_PER_WEEK = 7
MAX_TASKS_PER_WEEK = 6


@dataclass
class RoadmapResult:
    source: str                       # "ai" | "fallback"
    target_score: float
    exam_date: str                    # YYYY-MM-DD
    days_left: int
    weeks: int
    phases: List[dict] = field(default_factory=list)
    message: str = ""


class RoadmapUseCase:
    def __init__(self, gemini: GeminiClient, repo: Optional[IRoadmapRepository] = None):
        self._gemini = gemini
        self._repo = repo

    # ------------------------------------------------------------------ #
    #  Kiểm tra dữ liệu vào
    # ------------------------------------------------------------------ #
    @staticmethod
    def validate(dto: RoadmapRequestDto) -> Optional[str]:
        try:
            target = float(dto.TargetScore)
        except (TypeError, ValueError):
            return "Điểm mục tiêu không hợp lệ."
        if target < 200 or target > 1200:
            return "Điểm mục tiêu phải nằm trong khoảng 200 – 1200 (thang ĐGNL)."
        try:
            exam = date.fromisoformat(str(dto.ExamDate or "")[:10])
        except (ValueError, TypeError):
            return "Ngày thi không hợp lệ (định dạng YYYY-MM-DD)."
        if exam <= date.today():
            return "Ngày thi dự kiến phải ở sau ngày hôm nay."
        return None

    # ------------------------------------------------------------------ #
    #  Sinh lộ trình
    # ------------------------------------------------------------------ #
    def generate(self, dto: RoadmapRequestDto) -> Tuple[Optional[RoadmapResult], Optional[str]]:
        error = self.validate(dto)
        if error:
            return None, error

        target_score = float(dto.TargetScore)
        exam_date = date.fromisoformat(str(dto.ExamDate)[:10])
        today = date.today()
        days_left = max(1, (exam_date - today).days)
        weeks = max(1, min(MAX_WEEK_SEGMENTS, math.ceil(days_left / DAYS_PER_WEEK)))

        prompt = self._build_prompt(target_score, exam_date, days_left, weeks)
        # Retry/backoff/dây chuyền model do GeminiClient tự xử lý bên trong
        raw = self._gemini.generate_json(prompt)
        phases = self._normalize(raw, today, exam_date, weeks)

        source = "ai"
        message = f"Đã tạo lộ trình {weeks} tuần."
        if phases is None:
            phases = self._fallback_plan(today, days_left, weeks)
            source = "fallback"
            message = (
                "Hệ thống đang bận — tạm dùng lộ trình chuẩn, "
                "bạn có thể bấm \"Lưu mục tiêu\" lại sau để cập nhật."
            )

        result = RoadmapResult(
            source=source,
            target_score=round(target_score, 1),
            exam_date=exam_date.isoformat(),
            days_left=days_left,
            weeks=weeks,
            phases=phases,
            message=message,
        )

        if self._repo and dto.Username:
            try:
                self._repo.save(
                    dto.Username, result.target_score, result.exam_date,
                    result.source, self._plan_json(result),
                )
            except Exception:
                pass  # lưu không được thì vẫn trả lộ trình về client

        return result, None

    # ------------------------------------------------------------------ #
    #  Đọc lộ trình đã lưu gần nhất
    # ------------------------------------------------------------------ #
    def get_saved(self, username: Optional[str]) -> Optional[dict]:
        if not self._repo or not username:
            return None
        try:
            return self._repo.get_latest(username)
        except Exception:
            return None

    # ------------------------------------------------------------------ #
    #  Nội bộ
    # ------------------------------------------------------------------ #
    @staticmethod
    def _plan_json(result: RoadmapResult) -> str:
        import json
        return json.dumps(result.phases, ensure_ascii=False)

    @staticmethod
    def _build_prompt(target_score: float, exam_date: date,
                      days_left: int, weeks: int) -> str:
        return (
            "Dựa trên điểm mục tiêu "
            f"{target_score:g} (thang ĐGNL 200–1200) và thời gian thi đến ngày "
            f"{exam_date.isoformat()} (còn {days_left} ngày), "
            "hãy lập một kế hoạch ôn tập chia thành các giai đoạn và các tuần học trọng tâm.\n\n"
            "Yêu cầu bắt buộc:\n"
            "1. Trả về JSON thuần túy (không kèm markdown, không giải thích), "
            "theo cấu trúc mảng:\n"
            '[ { "phaseName": "...", "weeks": [ { "weekNumber": 1, '
            '"focusTopic": "...", "tasks": ["Nhiệm vụ 1", "Nhiệm vụ 2"] } ] } ]\n'
            f"2. Tổng số tuần trong toàn bộ các giai đoạn đúng bằng {weeks} "
            f"(weekNumber tăng dần liên tục 1 → {weeks}).\n"
            "3. Mỗi tuần 3–5 nhiệm vụ cụ thể, hành động rõ ràng (không generic), "
            "phù hợp thi ĐGNL: Toán logic, Ngữ văn, Tiếng Anh, KHTN.\n"
            "4. Giai đoạn đầu là 'Vá lỗ hổng nền tảng', giai đoạn giữa là "
            "'Luyện chuyên sâu', giai đoạn cuối là 'Luyện đề tổng lực' "
            "(3–5 tuần cuối gần ngày thi).\n"
            "5. focusTopic là trọng tâm kiến thức cụ thể của tuần đó."
        )

    # ---- Chuẩn hóa kết quả AI + tính khung ngày ---- #
    def _normalize(self, raw: Optional[list], start: date, exam: date,
                   expected_weeks: int) -> Optional[List[dict]]:
        if not raw or not isinstance(raw, list):
            return None

        phases: List[dict] = []
        flat_weeks: List[dict] = []
        for item in raw[:12]:
            if not isinstance(item, dict):
                continue
            phase_name = str(item.get("phaseName") or "").strip()[:160]
            raw_weeks = item.get("weeks") if isinstance(item.get("weeks"), list) else []
            weeks: List[dict] = []
            for w in raw_weeks:
                if not isinstance(w, dict):
                    continue
                topic = str(w.get("focusTopic") or "").strip()[:220]
                tasks = [str(t).strip()[:220] for t in (w.get("tasks") or []) if str(t).strip()]
                if not tasks or len(tasks) > MAX_TASKS_PER_WEEK:
                    tasks = tasks[:MAX_TASKS_PER_WEEK]
                if not tasks or not topic:
                    continue
                try:
                    number = int(float(w.get("weekNumber")))
                except (TypeError, ValueError):
                    number = 0
                weeks.append({"weekNumber": number, "focusTopic": topic, "tasks": tasks})
            if phase_name and weeks:
                phases.append({"phaseName": phase_name, "weeks": weeks})
                flat_weeks.extend(weeks)

        if not phases:
            return None

        # Sắp lại thứ tự & đánh số lại tuần liên tục 1..N (phòng AI đánh số loạn)
        flat_weeks.sort(key=lambda w: w.get("weekNumber") or 0)
        for i, week in enumerate(flat_weeks):
            week["weekNumber"] = i + 1

        # Chống tràn: giữ tối đa MAX_WEEK_SEGMENTS tuần
        if len(flat_weeks) > expected_weeks:
            flat_weeks = flat_weeks[:MAX_WEEK_SEGMENTS]

        # Phân bổ khung ngày phủ trọn khoảng thời gian
        n = len(flat_weeks)
        total_days = max(1, (exam - start).days + 1)
        for i, week in enumerate(flat_weeks):
            seg_start = start + timedelta(days=round(i * total_days / n))
            seg_end = start + timedelta(days=round((i + 1) * total_days / n) - 1)
            if i == n - 1:
                seg_end = exam
            week["startDate"] = seg_start.isoformat()
            week["endDate"] = seg_end.isoformat()

        # Gom tuần đã hủy/ốp lại vào phase gốc theo mặt bằng phẳng
        out: List[dict] = []
        cursor = 0
        for phase in phases:
            week_count = len(phase["weeks"])
            out.append({"phaseName": phase["phaseName"], "weeks": flat_weeks[cursor:cursor + week_count]})
            cursor += week_count
        return out

    # ---- Lộ trình dự phòng khi AI không khả dụng ---- #
    _FALLBACK_TASKS = {
        "Vá lỗ hổng nền tảng": [
            "Làm bài chẩn đoán nhanh toàn môn để tìm lỗ hổng kiến thức",
            "Ôn lại lý thuyết — công thức cốt lõi của các môn yếu",
            "Trắc nghiệm nền tảng: 100 câu không bấm giờ",
            "Mở sổ tay lỗi sai (error log)",
            "Học 50 từ vựng / công thức thường gặp trong đề",
        ],
        "Luyện chuyên sâu": [
            "Luyện chuyên sâu từng dạng bài (2 chủ đề / tuần)",
            "Hoàn thành 200 câu phân loại có lời giải chi tiết",
            "Luyện theo đồng hồ: 45 phút cho mỗi chủ đề",
            "Giải lại toàn bộ câu sai trong error log của tuần",
            "Bài kiểm tra ngắn cuối tuần để đo tiến bộ",
        ],
        "Luyện đề tổng lực": [
            "Luyện đề tổng lực đúng khung giờ thi thật (3–5 đề)",
            "Rút kinh nghiệm từng đề: nhóm lỗi theo dạng câu",
            "Chuẩn hóa phân bổ thời gian làm bài cho ngày thi",
            "Đọc lại toàn bộ sổ tay lỗi sai + công thức",
            "Giữ nhịp sinh hoạt, ngủ đủ & chuẩn bị tâm lý",
        ],
    }
    _FALLBACK_TOPICS = {
        "Vá lỗ hổng nền tảng": [
            "Chẩn đoán trình độ & xác định lỗ hổng",
            "Ngữ văn — dạng đề đọc hiểu & nghị luận",
            "Toán logic — phép tính & suy luận nhanh",
            "Tiếng Anh — từ vựng & ngữ pháp nền",
            "KHTN — tổng hợp kiến thức cốt lõi",
        ],
        "Luyện chuyên sâu": [
            "Tăng tốc độ giải & độ chính xác",
            "Kỹ năng quản lý thời gian khi thi",
            "Phân tích các dạng câu dễ sai",
            "Luyện bộc lộ điểm mạnh từng môn",
            "Kiểm tra tiến bộ theo tuần",
        ],
        "Luyện đề tổng lực": [
            "Đề tổng lực theo khung giờ thi thật",
            "Nhóm lỗi lặp lại & khắc phục triệt để",
            "Chuẩn hóa chiến lược làm bài",
            "Cuối cùng lặp lại toàn sổ tay lỗi sai",
        ],
    }

    def _fallback_plan(self, start: date, days_left: int,
                       weeks: int) -> List[dict]:
        if weeks < 2:
            names = ["Luyện đề tổng lực"]
        elif weeks == 2:
            names = ["Vá lỗ hổng nền tảng", "Luyện đề tổng lực"]
        else:
            final = 2 if weeks >= 6 else 1
            foundation = max(1, round((weeks - final) * 0.4))
            names = (
                ["Vá lỗ hổng nền tảng"] * foundation
                + ["Luyện chuyên sâu"] * max(1, weeks - foundation - final)
                + ["Luyện đề tổng lực"] * final
            )

        # Chia tuần thực tế: phủ trọn khoảng today..exam (kể cả ngày thi)
        span = days_left + 1
        phases: List[dict] = []
        week_no = 0
        for name in names:
            week_no += 1
            if not phases or phases[-1]["phaseName"] != name:
                phases.append({"phaseName": name, "weeks": []})
            topic = self._FALLBACK_TOPICS[name][(week_no - 1) % len(self._FALLBACK_TOPICS[name])]
            seg_start = start + timedelta(days=round((week_no - 1) * span / weeks))
            seg_end = start + timedelta(days=round(week_no * span / weeks) - 1)
            phases[-1]["weeks"].append({
                "weekNumber": week_no,
                "focusTopic": topic,
                "tasks": self._FALLBACK_TASKS[name][:MAX_TASKS_PER_WEEK - 1] + ["Bài kiểm tra ngắn cuối tuần"],
                "startDate": seg_start.isoformat(),
                "endDate": seg_end.isoformat(),
            })
        return phases
