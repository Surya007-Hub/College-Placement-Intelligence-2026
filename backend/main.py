from fastapi import Depends, FastAPI, HTTPException
from sqlalchemy import text
from sqlalchemy.orm import Session

import models  # noqa: F401
from database import Base, engine, get_db
from schemas import (
    LearningPathResponse,
    LearningRecommendationItem,
    SkillGapItem,
    SkillGapReport,
    StudentRead,
    StudentSkillUpdate,
)

Base.metadata.create_all(bind=engine)

app = FastAPI(title="Campus Placement Intelligence API")


@app.get("/")
def home():
    return {"message": "Campus Placement API is running successfully!"}


@app.get("/db-check")
def database_check():
    try:
        with engine.connect() as connection:
            connection.execute(text("SELECT 1"))
        return {
            "status": "Success",
            "message": "PostgreSQL connected successfully!",
            "port": 5433,
        }
    except Exception as e:
        return {"status": "Error", "message": str(e)}


@app.get("/students", response_model=list[StudentRead])
def list_students(db: Session = Depends(get_db)):
    return db.query(models.Student).order_by(models.Student.student_id).all()


@app.get("/skill-gap/{student_id}/{job_id}", response_model=SkillGapReport)
def get_skill_gap(student_id: int, job_id: int, db: Session = Depends(get_db)):
    try:
        student = (
            db.query(models.Student)
            .filter(models.Student.student_id == student_id)
            .first()
        )
        job = (
            db.query(models.JobRole)
            .filter(models.JobRole.job_id == job_id)
            .first()
        )
        if not student or not job:
            raise HTTPException(status_code=404, detail="Student or JobRole not found")

        student_levels = {
            row.skill_id: row.proficiency_level
            for row in db.query(models.StudentSkill)
            .filter(models.StudentSkill.student_id == student_id)
            .all()
        }

        requirements = (
            db.query(models.JobRequiredSkill, models.Skill)
            .join(
                models.Skill,
                models.JobRequiredSkill.skill_id == models.Skill.skill_id,
            )
            .filter(models.JobRequiredSkill.job_id == job_id)
            .all()
        )

        gaps: list[SkillGapItem] = []
        matched_units = 0
        total_required_units = 0

        for req, skill in requirements:
            try:
                req_level = int(req.required_level) if req.required_level is not None else 0
            except (ValueError, TypeError):
                req_level = 0

            raw_current = student_levels.get(req.skill_id, 0)
            try:
                current = int(raw_current) if raw_current is not None else 0
            except (ValueError, TypeError):
                current = 0

            total_required_units += req_level
            matched_units += min(current, req_level)
            if current < req_level:
                gaps.append(
                    SkillGapItem(
                        skill_id=skill.skill_id,
                        skill_name=skill.skill_name,
                        skill_category=skill.skill_category,
                        required_level=req_level,
                        student_level=current,
                        gap=req_level - current,
                    )
                )

        score = (
            round((matched_units / total_required_units) * 100, 2)
            if total_required_units
            else 100.0
        )

        return SkillGapReport(
            student_id=student.student_id,
            student_name=student.student_name,
            job_id=job.job_id,
            job_title=job.job_title,
            cgpa_eligible=(student.cgpa or 0.0) >= (job.minimum_cgpa or 0.0),
            readiness_score=score,
            missing_or_weak_skills=gaps,
        )
    except HTTPException:
        raise
    except Exception as exc:
        raise HTTPException(status_code=500, detail=f"Skill gap error: {exc}") from exc


@app.post("/students/{student_id}/skills")
def upsert_student_skill(
    student_id: int,
    payload: StudentSkillUpdate,
    db: Session = Depends(get_db),
):
    student = (
        db.query(models.Student)
        .filter(models.Student.student_id == student_id)
        .first()
    )
    if not student:
        raise HTTPException(status_code=404, detail="Student not found")

    skill = (
        db.query(models.Skill)
        .filter(models.Skill.skill_id == payload.skill_id)
        .first()
    )
    if not skill:
        raise HTTPException(status_code=404, detail="Skill not found")

    record = (
        db.query(models.StudentSkill)
        .filter(
            models.StudentSkill.student_id == student_id,
            models.StudentSkill.skill_id == payload.skill_id,
        )
        .first()
    )

    if record:
        record.proficiency_level = payload.proficiency_level
        action = "updated"
    else:
        record = models.StudentSkill(
            student_id=student_id,
            skill_id=payload.skill_id,
            proficiency_level=payload.proficiency_level,
        )
        db.add(record)
        action = "inserted"

    db.commit()
    db.refresh(record)

    return {
        "status": "success",
        "action": action,
        "student_id": student_id,
        "skill_id": payload.skill_id,
        "skill_name": skill.skill_name,
        "proficiency_level": record.proficiency_level,
    }


@app.get(
    "/recommendations/{student_id}/{job_id}",
    response_model=LearningPathResponse,
)
def get_learning_recommendations(
    student_id: int,
    job_id: int,
    db: Session = Depends(get_db),
):
    report = get_skill_gap(student_id=student_id, job_id=job_id, db=db)

    focus_map = {
        "Programming": "Build 1-2 problem-solving & API projects with clean tests.",
        "Backend": "Practice FastAPI auth, validation, SQLAlchemy queries, and error handling.",
        "Database": "Work on indexing, joins, query plans, and schema normalization.",
        "DevOps": "Containerize the FastAPI app with Dockerfile and docker-compose.",
    }

    recs: list[LearningRecommendationItem] = []
    total_weeks = 0

    for item in sorted(
        report.missing_or_weak_skills,
        key=lambda x: (-x.gap, -x.required_level, x.skill_name),
    ):
        gap = max(0, int(item.gap))
        weeks = max(1, gap * 2)
        total_weeks += weeks
        priority = "High" if gap >= 2 else "Medium"
        recs.append(
            LearningRecommendationItem(
                skill_id=item.skill_id,
                skill_name=item.skill_name,
                skill_category=item.skill_category,
                priority=priority,
                current_level=item.student_level,
                target_level=item.required_level,
                gap=gap,
                estimated_weeks=weeks,
                recommended_focus=focus_map.get(
                    item.skill_category or "",
                    f"Complete hands-on labs to raise {item.skill_name} to level {item.required_level}.",
                ),
            )
        )

    return LearningPathResponse(
        student_id=report.student_id,
        student_name=report.student_name,
        job_id=report.job_id,
        job_title=report.job_title,
        current_readiness_score=report.readiness_score,
        projected_readiness_score_after_plan=100.0,
        total_estimated_weeks=total_weeks,
        recommendations=recs,
    )