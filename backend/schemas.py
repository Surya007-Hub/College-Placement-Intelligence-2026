from pydantic import BaseModel, Field


class StudentRead(BaseModel):
    student_id: int
    register_number: str | None = None
    student_name: str
    email: str | None = None
    department_id: int | None = None
    graduation_year: int | None = None
    cgpa: float | None = None

    class Config:
        from_attributes = True


class SkillGapItem(BaseModel):
    skill_id: int
    skill_name: str
    skill_category: str | None = None
    required_level: int
    student_level: int
    gap: int


class SkillGapReport(BaseModel):
    student_id: int
    student_name: str
    job_id: int
    job_title: str
    cgpa_eligible: bool
    readiness_score: float
    missing_or_weak_skills: list[SkillGapItem]


class StudentSkillUpdate(BaseModel):
    skill_id: int
    proficiency_level: int = Field(..., ge=0, le=5)


class LearningRecommendationItem(BaseModel):
    skill_id: int
    skill_name: str
    skill_category: str | None = None
    priority: str
    current_level: int
    target_level: int
    gap: int
    estimated_weeks: int
    recommended_focus: str


class LearningPathResponse(BaseModel):
    student_id: int
    student_name: str
    job_id: int
    job_title: str
    current_readiness_score: float
    projected_readiness_score_after_plan: float
    total_estimated_weeks: int
    recommendations: list[LearningRecommendationItem]