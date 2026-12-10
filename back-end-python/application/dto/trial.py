"""Application DTO cho thi thử của khách, đăng ký tư vấn và chấm bài tự luận."""
from typing import Annotated, List, Optional

from pydantic import BaseModel, ConfigDict, Field

from application.dto.common import aliases
from application.dto.exam import QuestionAnswerDto


class StartTrialDto(BaseModel):
    model_config = ConfigDict(populate_by_name=True)

    FullName: Annotated[Optional[str], Field(validation_alias=aliases("FullName"))] = None
    Phone: Annotated[Optional[str], Field(validation_alias=aliases("Phone"))] = None
    ExamCode: Annotated[Optional[str], Field(validation_alias=aliases("ExamCode"), max_length=100)] = None


class SubmitTrialDto(BaseModel):
    model_config = ConfigDict(populate_by_name=True)

    Token: Annotated[Optional[str], Field(validation_alias=aliases("Token"), max_length=64)] = None
    Answers: Annotated[Optional[List[QuestionAnswerDto]], Field(validation_alias=aliases("Answers"))] = None


class ContactDto(BaseModel):
    model_config = ConfigDict(populate_by_name=True)

    FullName: Annotated[Optional[str], Field(validation_alias=aliases("FullName"))] = None
    Phone: Annotated[Optional[str], Field(validation_alias=aliases("Phone"))] = None
    ExamType: Annotated[Optional[str], Field(validation_alias=aliases("ExamType"))] = None
    Note: Annotated[Optional[str], Field(validation_alias=aliases("Note"))] = None


class ContactHandledDto(BaseModel):
    model_config = ConfigDict(populate_by_name=True)

    Handled: Annotated[bool, Field(validation_alias=aliases("Handled"))] = True


class EssayGradeDto(BaseModel):
    model_config = ConfigDict(populate_by_name=True)

    Points: Annotated[Optional[float], Field(validation_alias=aliases("Points"))] = None
    Feedback: Annotated[Optional[str], Field(validation_alias=aliases("Feedback"))] = None
