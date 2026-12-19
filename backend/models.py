from sqlalchemy import Float, ForeignKey, Integer, String, Text
from sqlalchemy.orm import Mapped, mapped_column, relationship
from database import Base


class Department(Base):
    __tablename__ = "departments"

    department_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    department_name: Mapped[str] = mapped_column(String(120), unique=True, nullable=False)

    students: Mapped[list["Student"]] = relationship(back_populates="department")


class Student(Base):
    __tablename__ = "students"

    student_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    register_number: Mapped[str] = mapped_column(String(50), unique=True, index=True, nullable=False)
    student_name: Mapped[str] = mapped_column(String(120), nullable=False)
    email: Mapped[str] = mapped_column(String(180), unique=True, index=True, nullable=False)
    department_id: Mapped[int] = mapped_column(ForeignKey("departments.department_id"), nullable=False)
    graduation_year: Mapped[int] = mapped_column(Integer, nullable=False)
    cgpa: Mapped[float] = mapped_column(Float, nullable=False)

    department: Mapped["Department"] = relationship(back_populates="students")
    skills: Mapped[list["StudentSkill"]] = relationship(
        back_populates="student", cascade="all, delete-orphan"
    )


class Skill(Base):
    __tablename__ = "skills"

    skill_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    skill_name: Mapped[str] = mapped_column(String(120), unique=True, nullable=False)
    skill_category: Mapped[str] = mapped_column(String(100), nullable=False)

    student_skills: Mapped[list["StudentSkill"]] = relationship(back_populates="skill")
    job_requirements: Mapped[list["JobRequiredSkill"]] = relationship(back_populates="skill")


class StudentSkill(Base):
    __tablename__ = "student_skills"

    student_id: Mapped[int] = mapped_column(ForeignKey("students.student_id"), primary_key=True)
    skill_id: Mapped[int] = mapped_column(ForeignKey("skills.skill_id"), primary_key=True)
    proficiency_level: Mapped[int] = mapped_column(Integer, nullable=False)

    student: Mapped["Student"] = relationship(back_populates="skills")
    skill: Mapped["Skill"] = relationship(back_populates="student_skills")


class Company(Base):
    __tablename__ = "companies"

    company_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    company_name: Mapped[str] = mapped_column(String(150), unique=True, nullable=False)
    industry: Mapped[str] = mapped_column(String(120), nullable=False)
    location: Mapped[str] = mapped_column(String(120), nullable=False)

    job_roles: Mapped[list["JobRole"]] = relationship(
        back_populates="company", cascade="all, delete-orphan"
    )


class JobRole(Base):
    __tablename__ = "job_roles"

    job_id: Mapped[int] = mapped_column(Integer, primary_key=True, index=True)
    company_id: Mapped[int] = mapped_column(ForeignKey("companies.company_id"), nullable=False)
    job_title: Mapped[str] = mapped_column(String(150), nullable=False)
    job_description: Mapped[str] = mapped_column(Text, nullable=False)
    minimum_cgpa: Mapped[float] = mapped_column(Float, nullable=False)
    job_location: Mapped[str] = mapped_column(String(120), nullable=False)

    company: Mapped["Company"] = relationship(back_populates="job_roles")
    required_skills: Mapped[list["JobRequiredSkill"]] = relationship(
        back_populates="job_role", cascade="all, delete-orphan"
    )


class JobRequiredSkill(Base):
    __tablename__ = "job_required_skills"

    job_id: Mapped[int] = mapped_column(ForeignKey("job_roles.job_id"), primary_key=True)
    skill_id: Mapped[int] = mapped_column(ForeignKey("skills.skill_id"), primary_key=True)
    required_level: Mapped[int] = mapped_column(Integer, nullable=False)

    job_role: Mapped["JobRole"] = relationship(back_populates="required_skills")
    skill: Mapped["Skill"] = relationship(back_populates="job_requirements")