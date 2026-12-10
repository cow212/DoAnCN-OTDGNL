"""Presentation: Roadmap router (lộ trình ôn thi thông minh bằng Gemini AI)."""
from typing import Optional

from fastapi import APIRouter
from fastapi.responses import PlainTextResponse

from application.dto.roadmap import RoadmapRequestDto
from application.use_cases.roadmap_use_case import RoadmapUseCase
from infrastructure.ai.gemini_client import GeminiClient
from infrastructure.repositories.sql_roadmap_repository import SqlRoadmapRepository

router = APIRouter(prefix="/roadmap", tags=["Roadmap"])


def _build_use_case() -> RoadmapUseCase:
    return RoadmapUseCase(gemini=GeminiClient(), repo=SqlRoadmapRepository())


@router.post("/generate")
def generate_roadmap(req: RoadmapRequestDto):
    """POST /api/roadmap/generate  — body: { TargetScore, ExamDate, Username? }"""
    if req is None:
        return PlainTextResponse(content="Thiếu dữ liệu lộ trình.", status_code=400)

    use_case = _build_use_case()
    result, error = use_case.generate(req)
    if error or result is None:
        return PlainTextResponse(content=error or "Không thể tạo lộ trình.", status_code=400)

    return {
        "Source": result.source,          # "ai" | "fallback"
        "Message": result.message,
        "TargetScore": result.target_score,
        "ExamDate": result.exam_date,
        "DaysLeft": result.days_left,
        "Weeks": result.weeks,
        "Phases": result.phases,          # [{phaseName, weeks:[{weekNumber, focusTopic, tasks, startDate, endDate}]}]
    }


@router.get("/latest")
def get_latest_roadmap(username: Optional[str] = None):
    """GET /api/roadmap/latest?username=... — lấy lộ trình đã lưu gần nhất."""
    if not username:
        return PlainTextResponse(content="Thiếu username.", status_code=400)

    use_case = _build_use_case()
    saved = use_case.get_saved(username)
    return {"Roadmap": saved}
