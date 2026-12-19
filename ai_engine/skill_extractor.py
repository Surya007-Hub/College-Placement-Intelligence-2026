import re
from io import BytesIO
from pypdf import PdfReader

SKILL_KEYWORDS = [
    "python", "java", "c++", "c", "javascript", "typescript", "react", "node.js",
    "html", "css", "sql", "postgresql", "mysql", "mongodb", "fastapi", "django",
    "flask", "git", "github", "docker", "aws", "machine learning", "deep learning",
    "nlp", "pandas", "numpy", "scikit-learn", "power bi", "tableau", "excel",
    "data structures", "algorithms", "rest api", "communication", "problem solving",
]

def extract_text_from_pdf(file_bytes: bytes) -> str:
    reader = PdfReader(BytesIO(file_bytes))
    text = ""
    for page in reader.pages:
        page_text = page.extract_text()
        if page_text:
            text += page_text + "\n"
    return text

def extract_skills(text: str) -> list[str]:
    text_lower = text.lower()
    found = []
    for skill in SKILL_KEYWORDS:
        if re.search(r"\b" + re.escape(skill) + r"\b", text_lower):
            found.append(skill)
    return sorted(set(found))