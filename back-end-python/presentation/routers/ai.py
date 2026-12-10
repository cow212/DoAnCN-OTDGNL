"""Presentation: AI chấm bài (/ai). Chỉ người đã đăng nhập, và chỉ với bài của chính mình (hoặc admin)."""
from fastapi import APIRouter, Depends, Path
from fastapi.responses import PlainTextResponse

from application.interfaces.ai_grader import AiUnavailable
from application.use_cases.ai_grading_use_case import AiGradingUseCase
from presentation.dependencies.auth import get_current_user, is_admin
from presentation.dependencies.container import ai_grading_use_case

router = APIRouter(prefix="/ai", tags=["AI"])


@router.get("/status")
async def status(use_case: AiGradingUseCase = Depends(ai_grading_use_case)):
    return use_case.status()


# Hàm thường (không async): lời gọi AI mất vài chục giây, FastAPI chạy nó ở luồng riêng nên máy chủ không bị đứng.
@router.post("/grade/{result_id}")
def grade(result_id: int = Path(...), user: dict = Depends(get_current_user),
          use_case: AiGradingUseCase = Depends(ai_grading_use_case)):
    try:
        return use_case.grade(result_id, int(user["user_id"]), is_admin(user))
    except AiUnavailable as err:
        return PlainTextResponse(str(err), status_code=503)
    except LookupError as err:
        return PlainTextResponse(str(err), status_code=404)
    except ValueError as err:
        return PlainTextResponse(str(err), status_code=400)
