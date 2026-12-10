"""Application DTO cho nộp bài và mở lượt thi."""
from typing import Annotated, List, Optional

from pydantic import BaseModel, ConfigDict, Field

from application.dto.common import aliases


class QuestionAnswerDto(BaseModel):
    model_config = ConfigDict(populate_by_name=True)

    QuestionId: Annotated[int, Field(validation_alias=aliases("QuestionId"))]
    SelectedAnswer: Annotated[Optional[str], Field(validation_alias=aliases("SelectedAnswer"), max_length=50)] = None
    # Bài làm của câu tự luận.
    TextAnswer: Annotated[Optional[str], Field(validation_alias=aliases("TextAnswer"), max_length=5000)] = None


class ExamSubmissionDto(BaseModel):
    model_config = ConfigDict(populate_by_name=True)

    Answers: Annotated[Optional[List[QuestionAnswerDto]], Field(validation_alias=aliases("Answers"))] = None
    ExamCode: Annotated[Optional[str], Field(validation_alias=aliases("ExamCode"), max_length=100)] = None
    # Mã lượt thi do POST /api/exam/start trả về. Chỉ bài nộp có lượt thi hợp lệ mới được lưu vào lịch sử.
    SessionId: Annotated[Optional[int], Field(validation_alias=aliases("SessionId"))] = None
    # Giữ để tương thích bản cũ; máy chủ không dùng giá trị này, thời gian làm bài do máy chủ tự tính.
    DurationSeconds: Annotated[Optional[int], Field(validation_alias=aliases("DurationSeconds"))] = None


class StartExamDto(BaseModel):
    model_config = ConfigDict(populate_by_name=True)

    ExamCode: Annotated[Optional[str], Field(validation_alias=aliases("ExamCode"), max_length=100)] = None
