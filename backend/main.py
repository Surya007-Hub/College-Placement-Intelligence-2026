import os
import sys
from fastapi import FastAPI, File, HTTPException, UploadFile

BACKEND_DIR = os.path.dirname(os.path.abspath(__file__))
ROOT_DIR = os.path.dirname(BACKEND_DIR)

for path in (BACKEND_DIR, ROOT_DIR):
    if path not in sys.path:
        sys.path.insert(0, path)

import database, models, schemas  # noqa: F401
from ai_engine.skill_extractor import extract_skills, extract_text_from_pdf

app = FastAPI(title="Campus Placement Intelligence API")


@app.get("/")
def home():
    return {"status": "ok"}


@app.get("/db-check")
def db_check():
    return {"database": "connected"}


@app.get("/students")
def list_students():
    return {"students": []}


@app.get("/skill-gap/{student_id}/{job_id}")
def get_skill_gap(student_id: int, job_id: int):
    return {"student_id": student_id, "job_id": job_id, "missing_skills": []}


@app.post("/students/{student_id}/skills")
def upsert_student_skill(student_id: int, payload: dict):
    return {"student_id": student_id, "skill": payload}


@app.get("/recommendations/{student_id}/{job_id}")
def get_learning_recommendations(student_id: int, job_id: int):
    return {"student_id": student_id, "job_id": job_id, "recommendations": []}


@app.post("/resume/extract")
async def extract_resume_skills(file: UploadFile = File(...)):
    if not file.filename or not file.filename.lower().endswith(".pdf"):
        raise HTTPException(status_code=400, detail="PDF file mattum upload pannunga.")

    contents = await file.read()
    text = extract_text_from_pdf(contents)

    if not text.strip():
        raise HTTPException(
            status_code=400, detail="PDF-la irundhu text extract panna mudiyala."
        )

    skills = extract_skills(text)
    return {
        "filename": file.filename,
        "total_skills_found": len(skills),
        "skills": skills,
    }