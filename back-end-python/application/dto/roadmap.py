"""Application DTO cho lộ trình AI (roadmap)."""
from typing import Annotated, Optional

from pydantic import BaseModel, ConfigDict, Field

from application.dto.common import aliases


class RoadmapRequestDto(BaseModel):
    model_config = ConfigDict(populate_by_name=True)

    TargetScore: Annotated[float, Field(validation_alias=aliases("TargetScore"))]
    # Chuỗi định dạng 'YYYY-MM-DD'
    ExamDate: Annotated[str, Field(validation_alias=aliases("ExamDate"))]
    # Tùy chọn: để null nếu muốn trả lộ trình trực tiếp (không lưu DB)
    Username: Annotated[Optional[str], Field(validation_alias=aliases("Username"))] = None
