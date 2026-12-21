--
-- PostgreSQL database dump
--

\restrict TWePun0Bh6MbMcYnx5HI56wYhJPD89juhBhkp6EzgkBR5F5AzdAAa4fZDypNLKo

-- Dumped from database version 18.7
-- Dumped by pg_dump version 19.0

-- Started on 2026-12-21 12:47:56

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 240 (class 1259 OID 17187)
-- Name: applications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.applications (
    application_id integer NOT NULL,
    drive_id integer NOT NULL,
    student_id integer NOT NULL,
    application_status character varying(30) DEFAULT 'Applied'::character varying,
    applied_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.applications OWNER TO postgres;

--
-- TOC entry 239 (class 1259 OID 17186)
-- Name: applications_application_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.applications_application_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.applications_application_id_seq OWNER TO postgres;

--
-- TOC entry 5209 (class 0 OID 0)
-- Dependencies: 239
-- Name: applications_application_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.applications_application_id_seq OWNED BY public.applications.application_id;


--
-- TOC entry 242 (class 1259 OID 17211)
-- Name: assessments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.assessments (
    assessment_id integer NOT NULL,
    student_id integer NOT NULL,
    assessment_type character varying(50) NOT NULL,
    score numeric(5,2),
    max_score numeric(5,2),
    assessment_date date DEFAULT CURRENT_DATE
);


ALTER TABLE public.assessments OWNER TO postgres;

--
-- TOC entry 241 (class 1259 OID 17210)
-- Name: assessments_assessment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.assessments_assessment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.assessments_assessment_id_seq OWNER TO postgres;

--
-- TOC entry 5210 (class 0 OID 0)
-- Dependencies: 241
-- Name: assessments_assessment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.assessments_assessment_id_seq OWNED BY public.assessments.assessment_id;


--
-- TOC entry 227 (class 1259 OID 16454)
-- Name: companies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.companies (
    company_id integer NOT NULL,
    company_name character varying(150) NOT NULL,
    industry character varying(100),
    location character varying(100)
);


ALTER TABLE public.companies OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 16453)
-- Name: companies_company_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.companies ALTER COLUMN company_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.companies_company_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 220 (class 1259 OID 16393)
-- Name: departments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.departments (
    department_id integer NOT NULL,
    department_name character varying(100) NOT NULL
);


ALTER TABLE public.departments OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16392)
-- Name: departments_department_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.departments ALTER COLUMN department_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.departments_department_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 234 (class 1259 OID 17131)
-- Name: faculty; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.faculty (
    faculty_id integer NOT NULL,
    user_id integer NOT NULL,
    department_id integer NOT NULL
);


ALTER TABLE public.faculty OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 17130)
-- Name: faculty_faculty_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.faculty_faculty_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.faculty_faculty_id_seq OWNER TO postgres;

--
-- TOC entry 5211 (class 0 OID 0)
-- Dependencies: 233
-- Name: faculty_faculty_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.faculty_faculty_id_seq OWNED BY public.faculty.faculty_id;


--
-- TOC entry 230 (class 1259 OID 16476)
-- Name: job_required_skills; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.job_required_skills (
    job_id integer NOT NULL,
    skill_id integer NOT NULL,
    required_level character varying(30)
);


ALTER TABLE public.job_required_skills OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 16462)
-- Name: job_roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.job_roles (
    job_id integer NOT NULL,
    company_id integer,
    job_title character varying(150) NOT NULL,
    job_description text,
    minimum_cgpa numeric(4,2),
    job_location character varying(100)
);


ALTER TABLE public.job_roles OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 16461)
-- Name: job_roles_job_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.job_roles ALTER COLUMN job_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.job_roles_job_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 248 (class 1259 OID 17267)
-- Name: learning_plans; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.learning_plans (
    plan_id integer NOT NULL,
    student_id integer NOT NULL,
    job_id integer NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.learning_plans OWNER TO postgres;

--
-- TOC entry 247 (class 1259 OID 17266)
-- Name: learning_plans_plan_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.learning_plans_plan_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.learning_plans_plan_id_seq OWNER TO postgres;

--
-- TOC entry 5212 (class 0 OID 0)
-- Dependencies: 247
-- Name: learning_plans_plan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.learning_plans_plan_id_seq OWNED BY public.learning_plans.plan_id;


--
-- TOC entry 250 (class 1259 OID 17291)
-- Name: learning_progress; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.learning_progress (
    progress_id integer NOT NULL,
    plan_id integer NOT NULL,
    resource_id integer NOT NULL,
    status character varying(30) DEFAULT 'Not Started'::character varying,
    completed_at timestamp without time zone
);


ALTER TABLE public.learning_progress OWNER TO postgres;

--
-- TOC entry 249 (class 1259 OID 17290)
-- Name: learning_progress_progress_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.learning_progress_progress_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.learning_progress_progress_id_seq OWNER TO postgres;

--
-- TOC entry 5213 (class 0 OID 0)
-- Dependencies: 249
-- Name: learning_progress_progress_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.learning_progress_progress_id_seq OWNED BY public.learning_progress.progress_id;


--
-- TOC entry 246 (class 1259 OID 17250)
-- Name: learning_resources; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.learning_resources (
    resource_id integer NOT NULL,
    skill_id integer NOT NULL,
    resource_title character varying(200) NOT NULL,
    resource_url text,
    resource_type character varying(50)
);


ALTER TABLE public.learning_resources OWNER TO postgres;

--
-- TOC entry 245 (class 1259 OID 17249)
-- Name: learning_resources_resource_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.learning_resources_resource_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.learning_resources_resource_id_seq OWNER TO postgres;

--
-- TOC entry 5214 (class 0 OID 0)
-- Dependencies: 245
-- Name: learning_resources_resource_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.learning_resources_resource_id_seq OWNED BY public.learning_resources.resource_id;


--
-- TOC entry 238 (class 1259 OID 17172)
-- Name: placement_drives; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.placement_drives (
    drive_id integer NOT NULL,
    job_id integer NOT NULL,
    drive_date date,
    application_deadline date,
    drive_status character varying(30) DEFAULT 'Upcoming'::character varying
);


ALTER TABLE public.placement_drives OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 17171)
-- Name: placement_drives_drive_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.placement_drives_drive_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.placement_drives_drive_id_seq OWNER TO postgres;

--
-- TOC entry 5215 (class 0 OID 0)
-- Dependencies: 237
-- Name: placement_drives_drive_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.placement_drives_drive_id_seq OWNED BY public.placement_drives.drive_id;


--
-- TOC entry 236 (class 1259 OID 17153)
-- Name: resumes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.resumes (
    resume_id integer NOT NULL,
    student_id integer NOT NULL,
    file_name character varying(255) NOT NULL,
    file_path text NOT NULL,
    extracted_text text,
    uploaded_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.resumes OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 17152)
-- Name: resumes_resume_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.resumes_resume_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.resumes_resume_id_seq OWNER TO postgres;

--
-- TOC entry 5216 (class 0 OID 0)
-- Dependencies: 235
-- Name: resumes_resume_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.resumes_resume_id_seq OWNED BY public.resumes.resume_id;


--
-- TOC entry 244 (class 1259 OID 17227)
-- Name: skill_analyses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.skill_analyses (
    analysis_id integer NOT NULL,
    student_id integer NOT NULL,
    job_id integer NOT NULL,
    match_score numeric(5,2),
    matched_skills jsonb,
    missing_skills jsonb,
    analyzed_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.skill_analyses OWNER TO postgres;

--
-- TOC entry 243 (class 1259 OID 17226)
-- Name: skill_analyses_analysis_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.skill_analyses_analysis_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.skill_analyses_analysis_id_seq OWNER TO postgres;

--
-- TOC entry 5217 (class 0 OID 0)
-- Dependencies: 243
-- Name: skill_analyses_analysis_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.skill_analyses_analysis_id_seq OWNED BY public.skill_analyses.analysis_id;


--
-- TOC entry 224 (class 1259 OID 16426)
-- Name: skills; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.skills (
    skill_id integer NOT NULL,
    skill_name character varying(100) NOT NULL,
    skill_category character varying(50)
);


ALTER TABLE public.skills OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16425)
-- Name: skills_skill_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.skills ALTER COLUMN skill_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.skills_skill_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 225 (class 1259 OID 16436)
-- Name: student_skills; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.student_skills (
    student_id integer NOT NULL,
    skill_id integer NOT NULL,
    proficiency_level character varying(30)
);


ALTER TABLE public.student_skills OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16407)
-- Name: students; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.students (
    student_id integer NOT NULL,
    register_number character varying(30) NOT NULL,
    student_name character varying(100) NOT NULL,
    email character varying(150) NOT NULL,
    department_id integer,
    graduation_year integer,
    cgpa numeric(4,2)
);


ALTER TABLE public.students OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16406)
-- Name: students_student_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.students ALTER COLUMN student_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.students_student_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 232 (class 1259 OID 17110)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    full_name character varying(100) NOT NULL,
    email character varying(150) NOT NULL,
    password_hash text NOT NULL,
    role character varying(30) NOT NULL,
    is_active boolean DEFAULT true,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT users_role_check CHECK (((role)::text = ANY ((ARRAY['admin'::character varying, 'student'::character varying, 'faculty'::character varying, 'placement_officer'::character varying])::text[])))
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 17109)
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_user_id_seq OWNER TO postgres;

--
-- TOC entry 5218 (class 0 OID 0)
-- Dependencies: 231
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- TOC entry 4942 (class 2604 OID 17190)
-- Name: applications application_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.applications ALTER COLUMN application_id SET DEFAULT nextval('public.applications_application_id_seq'::regclass);


--
-- TOC entry 4945 (class 2604 OID 17214)
-- Name: assessments assessment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.assessments ALTER COLUMN assessment_id SET DEFAULT nextval('public.assessments_assessment_id_seq'::regclass);


--
-- TOC entry 4937 (class 2604 OID 17134)
-- Name: faculty faculty_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.faculty ALTER COLUMN faculty_id SET DEFAULT nextval('public.faculty_faculty_id_seq'::regclass);


--
-- TOC entry 4950 (class 2604 OID 17270)
-- Name: learning_plans plan_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_plans ALTER COLUMN plan_id SET DEFAULT nextval('public.learning_plans_plan_id_seq'::regclass);


--
-- TOC entry 4952 (class 2604 OID 17294)
-- Name: learning_progress progress_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_progress ALTER COLUMN progress_id SET DEFAULT nextval('public.learning_progress_progress_id_seq'::regclass);


--
-- TOC entry 4949 (class 2604 OID 17253)
-- Name: learning_resources resource_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_resources ALTER COLUMN resource_id SET DEFAULT nextval('public.learning_resources_resource_id_seq'::regclass);


--
-- TOC entry 4940 (class 2604 OID 17175)
-- Name: placement_drives drive_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_drives ALTER COLUMN drive_id SET DEFAULT nextval('public.placement_drives_drive_id_seq'::regclass);


--
-- TOC entry 4938 (class 2604 OID 17156)
-- Name: resumes resume_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resumes ALTER COLUMN resume_id SET DEFAULT nextval('public.resumes_resume_id_seq'::regclass);


--
-- TOC entry 4947 (class 2604 OID 17230)
-- Name: skill_analyses analysis_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.skill_analyses ALTER COLUMN analysis_id SET DEFAULT nextval('public.skill_analyses_analysis_id_seq'::regclass);


--
-- TOC entry 4934 (class 2604 OID 17113)
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- TOC entry 5193 (class 0 OID 17187)
-- Dependencies: 240
-- Data for Name: applications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.applications (application_id, drive_id, student_id, application_status, applied_at) FROM stdin;
\.


--
-- TOC entry 5195 (class 0 OID 17211)
-- Dependencies: 242
-- Data for Name: assessments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.assessments (assessment_id, student_id, assessment_type, score, max_score, assessment_date) FROM stdin;
\.


--
-- TOC entry 5180 (class 0 OID 16454)
-- Dependencies: 227
-- Data for Name: companies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.companies (company_id, company_name, industry, location) FROM stdin;
1	TCS	IT Services	Chennai
2	Infosys	IT Services	Bangalore
3	Zoho	Software	Chennai
4	Accenture	Consulting	Chennai
5	Wipro	IT Services	Coimbatore
6	TechNova Labs	Software & AI	Bengaluru
\.


--
-- TOC entry 5173 (class 0 OID 16393)
-- Dependencies: 220
-- Data for Name: departments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.departments (department_id, department_name) FROM stdin;
1	Computer Science and Engineering
2	Information Technology
3	Artificial Intelligence and Data Science
4	Electronics and Communication Engineering
5	Electrical and Electronics Engineering
6	Mechanical Engineering
7	Civil Engineering
8	Cyber Security
9	Data Science
10	Computer Science and Business Systems
11	Computer Science
\.


--
-- TOC entry 5187 (class 0 OID 17131)
-- Dependencies: 234
-- Data for Name: faculty; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.faculty (faculty_id, user_id, department_id) FROM stdin;
\.


--
-- TOC entry 5183 (class 0 OID 16476)
-- Dependencies: 230
-- Data for Name: job_required_skills; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.job_required_skills (job_id, skill_id, required_level) FROM stdin;
1	1	Advanced
1	4	Intermediate
1	2	Intermediate
2	4	Advanced
2	12	Advanced
2	11	Intermediate
3	5	Advanced
3	6	Intermediate
3	8	Advanced
3	7	Advanced
4	1	Advanced
4	9	Advanced
4	10	Intermediate
5	4	Advanced
5	1	Intermediate
11	1	4
11	16	3
11	4	4
11	17	3
\.


--
-- TOC entry 5182 (class 0 OID 16462)
-- Dependencies: 229
-- Data for Name: job_roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.job_roles (job_id, company_id, job_title, job_description, minimum_cgpa, job_location) FROM stdin;
1	1	Software Developer	Python and Java development	7.00	Chennai
2	2	Data Analyst	SQL and Power BI analytics	7.50	Bangalore
3	3	Web Developer	React and JavaScript development	7.00	Chennai
4	4	AI Engineer	Machine Learning and Python	8.00	Chennai
5	5	Database Developer	SQL and Database Management	7.00	Coimbatore
6	1	Software Developer	Python and Java development	7.00	Chennai
7	2	Data Analyst	SQL and Power BI analytics	7.50	Bangalore
8	3	Web Developer	React and JavaScript development	7.00	Chennai
9	4	AI Engineer	Machine Learning and Python	8.00	Chennai
10	5	Database Developer	SQL and Database Management	7.00	Coimbatore
11	6	Backend & ML Engineer	Build FastAPI services, SQL pipelines, and skill-matching APIs.	7.50	Bengaluru
\.


--
-- TOC entry 5201 (class 0 OID 17267)
-- Dependencies: 248
-- Data for Name: learning_plans; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.learning_plans (plan_id, student_id, job_id, created_at) FROM stdin;
\.


--
-- TOC entry 5203 (class 0 OID 17291)
-- Dependencies: 250
-- Data for Name: learning_progress; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.learning_progress (progress_id, plan_id, resource_id, status, completed_at) FROM stdin;
\.


--
-- TOC entry 5199 (class 0 OID 17250)
-- Dependencies: 246
-- Data for Name: learning_resources; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.learning_resources (resource_id, skill_id, resource_title, resource_url, resource_type) FROM stdin;
\.


--
-- TOC entry 5191 (class 0 OID 17172)
-- Dependencies: 238
-- Data for Name: placement_drives; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.placement_drives (drive_id, job_id, drive_date, application_deadline, drive_status) FROM stdin;
\.


--
-- TOC entry 5189 (class 0 OID 17153)
-- Dependencies: 236
-- Data for Name: resumes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.resumes (resume_id, student_id, file_name, file_path, extracted_text, uploaded_at) FROM stdin;
\.


--
-- TOC entry 5197 (class 0 OID 17227)
-- Dependencies: 244
-- Data for Name: skill_analyses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.skill_analyses (analysis_id, student_id, job_id, match_score, matched_skills, missing_skills, analyzed_at) FROM stdin;
\.


--
-- TOC entry 5177 (class 0 OID 16426)
-- Dependencies: 224
-- Data for Name: skills; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.skills (skill_id, skill_name, skill_category) FROM stdin;
1	Python	Programming
2	Java	Programming
3	C++	Programming
4	SQL	Database
5	HTML	Web Development
6	CSS	Web Development
7	JavaScript	Programming
8	React.js	Web Development
9	Machine Learning	AI
10	Deep Learning	AI
11	Data Science	Analytics
12	Power BI	Analytics
13	Excel	Analytics
14	Communication	Soft Skills
15	Problem Solving	Soft Skills
16	FastAPI	Backend
17	Docker	DevOps
\.


--
-- TOC entry 5178 (class 0 OID 16436)
-- Dependencies: 225
-- Data for Name: student_skills; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.student_skills (student_id, skill_id, proficiency_level) FROM stdin;
1	1	Advanced
1	4	Intermediate
1	11	Advanced
2	1	Intermediate
2	8	Advanced
2	12	Intermediate
3	2	Advanced
3	4	Advanced
3	7	Intermediate
4	1	Advanced
4	9	Intermediate
4	11	Advanced
5	2	Intermediate
5	3	Advanced
5	4	Advanced
6	1	Advanced
6	5	Intermediate
6	6	Advanced
7	7	Advanced
7	8	Intermediate
7	12	Advanced
8	1	Intermediate
8	9	Advanced
8	10	Intermediate
9	2	Advanced
9	3	Intermediate
9	4	Advanced
10	1	Advanced
10	11	Intermediate
10	14	Advanced
11	1	3
11	16	2
11	4	4
11	17	3
\.


--
-- TOC entry 5175 (class 0 OID 16407)
-- Dependencies: 222
-- Data for Name: students; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.students (student_id, register_number, student_name, email, department_id, graduation_year, cgpa) FROM stdin;
1	REG001	Surya	surya@gmail.com	1	2026	8.50
2	REG002	Priya	priya@gmail.com	2	2026	9.00
3	REG003	Vijay	vijay@gmail.com	3	2026	8.20
4	REG004	Meena	meena@gmail.com	4	2026	8.80
5	REG005	Ajay	ajay@gmail.com	5	2026	7.90
6	REG006	Anitha	anitha@gmail.com	6	2026	8.60
7	REG007	Sneha	sneha@gmail.com	7	2026	7.50
8	REG008	Nithya	nithya@gmail.com	8	2026	9.10
9	REG009	Karthik	karthik@gmail.com	9	2026	8.00
10	REG010	Tamil	tamil@gmail.com	10	2026	8.70
11	CS2026001	Thirumathi C	thiru.cs@example.edu	11	2026	8.60
\.


--
-- TOC entry 5185 (class 0 OID 17110)
-- Dependencies: 232
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (user_id, full_name, email, password_hash, role, is_active, created_at) FROM stdin;
\.


--
-- TOC entry 5219 (class 0 OID 0)
-- Dependencies: 239
-- Name: applications_application_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.applications_application_id_seq', 1, false);


--
-- TOC entry 5220 (class 0 OID 0)
-- Dependencies: 241
-- Name: assessments_assessment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.assessments_assessment_id_seq', 1, false);


--
-- TOC entry 5221 (class 0 OID 0)
-- Dependencies: 226
-- Name: companies_company_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.companies_company_id_seq', 6, true);


--
-- TOC entry 5222 (class 0 OID 0)
-- Dependencies: 219
-- Name: departments_department_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.departments_department_id_seq', 11, true);


--
-- TOC entry 5223 (class 0 OID 0)
-- Dependencies: 233
-- Name: faculty_faculty_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.faculty_faculty_id_seq', 1, false);


--
-- TOC entry 5224 (class 0 OID 0)
-- Dependencies: 228
-- Name: job_roles_job_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.job_roles_job_id_seq', 11, true);


--
-- TOC entry 5225 (class 0 OID 0)
-- Dependencies: 247
-- Name: learning_plans_plan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.learning_plans_plan_id_seq', 1, false);


--
-- TOC entry 5226 (class 0 OID 0)
-- Dependencies: 249
-- Name: learning_progress_progress_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.learning_progress_progress_id_seq', 1, false);


--
-- TOC entry 5227 (class 0 OID 0)
-- Dependencies: 245
-- Name: learning_resources_resource_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.learning_resources_resource_id_seq', 1, false);


--
-- TOC entry 5228 (class 0 OID 0)
-- Dependencies: 237
-- Name: placement_drives_drive_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.placement_drives_drive_id_seq', 1, false);


--
-- TOC entry 5229 (class 0 OID 0)
-- Dependencies: 235
-- Name: resumes_resume_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.resumes_resume_id_seq', 1, false);


--
-- TOC entry 5230 (class 0 OID 0)
-- Dependencies: 243
-- Name: skill_analyses_analysis_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.skill_analyses_analysis_id_seq', 1, false);


--
-- TOC entry 5231 (class 0 OID 0)
-- Dependencies: 223
-- Name: skills_skill_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.skills_skill_id_seq', 17, true);


--
-- TOC entry 5232 (class 0 OID 0)
-- Dependencies: 221
-- Name: students_student_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.students_student_id_seq', 11, true);


--
-- TOC entry 5233 (class 0 OID 0)
-- Dependencies: 231
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_user_id_seq', 1, false);


--
-- TOC entry 4990 (class 2606 OID 17199)
-- Name: applications applications_drive_id_student_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.applications
    ADD CONSTRAINT applications_drive_id_student_id_key UNIQUE (drive_id, student_id);


--
-- TOC entry 4992 (class 2606 OID 17197)
-- Name: applications applications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.applications
    ADD CONSTRAINT applications_pkey PRIMARY KEY (application_id);


--
-- TOC entry 4994 (class 2606 OID 17220)
-- Name: assessments assessments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.assessments
    ADD CONSTRAINT assessments_pkey PRIMARY KEY (assessment_id);


--
-- TOC entry 4972 (class 2606 OID 16460)
-- Name: companies companies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.companies
    ADD CONSTRAINT companies_pkey PRIMARY KEY (company_id);


--
-- TOC entry 4956 (class 2606 OID 16401)
-- Name: departments departments_department_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_department_name_key UNIQUE (department_name);


--
-- TOC entry 4958 (class 2606 OID 16399)
-- Name: departments departments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_pkey PRIMARY KEY (department_id);


--
-- TOC entry 4982 (class 2606 OID 17139)
-- Name: faculty faculty_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.faculty
    ADD CONSTRAINT faculty_pkey PRIMARY KEY (faculty_id);


--
-- TOC entry 4984 (class 2606 OID 17141)
-- Name: faculty faculty_user_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.faculty
    ADD CONSTRAINT faculty_user_id_key UNIQUE (user_id);


--
-- TOC entry 4976 (class 2606 OID 16482)
-- Name: job_required_skills job_required_skills_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.job_required_skills
    ADD CONSTRAINT job_required_skills_pkey PRIMARY KEY (job_id, skill_id);


--
-- TOC entry 4974 (class 2606 OID 16470)
-- Name: job_roles job_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.job_roles
    ADD CONSTRAINT job_roles_pkey PRIMARY KEY (job_id);


--
-- TOC entry 5000 (class 2606 OID 17276)
-- Name: learning_plans learning_plans_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_plans
    ADD CONSTRAINT learning_plans_pkey PRIMARY KEY (plan_id);


--
-- TOC entry 5002 (class 2606 OID 17300)
-- Name: learning_progress learning_progress_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_progress
    ADD CONSTRAINT learning_progress_pkey PRIMARY KEY (progress_id);


--
-- TOC entry 5004 (class 2606 OID 17302)
-- Name: learning_progress learning_progress_plan_id_resource_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_progress
    ADD CONSTRAINT learning_progress_plan_id_resource_id_key UNIQUE (plan_id, resource_id);


--
-- TOC entry 4998 (class 2606 OID 17260)
-- Name: learning_resources learning_resources_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_resources
    ADD CONSTRAINT learning_resources_pkey PRIMARY KEY (resource_id);


--
-- TOC entry 4988 (class 2606 OID 17180)
-- Name: placement_drives placement_drives_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_drives
    ADD CONSTRAINT placement_drives_pkey PRIMARY KEY (drive_id);


--
-- TOC entry 4986 (class 2606 OID 17165)
-- Name: resumes resumes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resumes
    ADD CONSTRAINT resumes_pkey PRIMARY KEY (resume_id);


--
-- TOC entry 4996 (class 2606 OID 17238)
-- Name: skill_analyses skill_analyses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.skill_analyses
    ADD CONSTRAINT skill_analyses_pkey PRIMARY KEY (analysis_id);


--
-- TOC entry 4966 (class 2606 OID 16432)
-- Name: skills skills_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.skills
    ADD CONSTRAINT skills_pkey PRIMARY KEY (skill_id);


--
-- TOC entry 4968 (class 2606 OID 16434)
-- Name: skills skills_skill_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.skills
    ADD CONSTRAINT skills_skill_name_key UNIQUE (skill_name);


--
-- TOC entry 4970 (class 2606 OID 16442)
-- Name: student_skills student_skills_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_skills
    ADD CONSTRAINT student_skills_pkey PRIMARY KEY (student_id, skill_id);


--
-- TOC entry 4960 (class 2606 OID 16419)
-- Name: students students_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students
    ADD CONSTRAINT students_email_key UNIQUE (email);


--
-- TOC entry 4962 (class 2606 OID 16415)
-- Name: students students_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students
    ADD CONSTRAINT students_pkey PRIMARY KEY (student_id);


--
-- TOC entry 4964 (class 2606 OID 16417)
-- Name: students students_register_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students
    ADD CONSTRAINT students_register_number_key UNIQUE (register_number);


--
-- TOC entry 4978 (class 2606 OID 17127)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 4980 (class 2606 OID 17125)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- TOC entry 5015 (class 2606 OID 17200)
-- Name: applications applications_drive_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.applications
    ADD CONSTRAINT applications_drive_id_fkey FOREIGN KEY (drive_id) REFERENCES public.placement_drives(drive_id);


--
-- TOC entry 5016 (class 2606 OID 17205)
-- Name: applications applications_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.applications
    ADD CONSTRAINT applications_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(student_id);


--
-- TOC entry 5017 (class 2606 OID 17221)
-- Name: assessments assessments_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.assessments
    ADD CONSTRAINT assessments_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(student_id);


--
-- TOC entry 5011 (class 2606 OID 17147)
-- Name: faculty faculty_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.faculty
    ADD CONSTRAINT faculty_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(department_id);


--
-- TOC entry 5012 (class 2606 OID 17142)
-- Name: faculty faculty_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.faculty
    ADD CONSTRAINT faculty_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- TOC entry 5009 (class 2606 OID 16483)
-- Name: job_required_skills job_required_skills_job_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.job_required_skills
    ADD CONSTRAINT job_required_skills_job_id_fkey FOREIGN KEY (job_id) REFERENCES public.job_roles(job_id) ON DELETE CASCADE;


--
-- TOC entry 5010 (class 2606 OID 16488)
-- Name: job_required_skills job_required_skills_skill_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.job_required_skills
    ADD CONSTRAINT job_required_skills_skill_id_fkey FOREIGN KEY (skill_id) REFERENCES public.skills(skill_id) ON DELETE CASCADE;


--
-- TOC entry 5008 (class 2606 OID 16471)
-- Name: job_roles job_roles_company_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.job_roles
    ADD CONSTRAINT job_roles_company_id_fkey FOREIGN KEY (company_id) REFERENCES public.companies(company_id);


--
-- TOC entry 5021 (class 2606 OID 17282)
-- Name: learning_plans learning_plans_job_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_plans
    ADD CONSTRAINT learning_plans_job_id_fkey FOREIGN KEY (job_id) REFERENCES public.job_roles(job_id);


--
-- TOC entry 5022 (class 2606 OID 17277)
-- Name: learning_plans learning_plans_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_plans
    ADD CONSTRAINT learning_plans_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(student_id);


--
-- TOC entry 5023 (class 2606 OID 17303)
-- Name: learning_progress learning_progress_plan_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_progress
    ADD CONSTRAINT learning_progress_plan_id_fkey FOREIGN KEY (plan_id) REFERENCES public.learning_plans(plan_id);


--
-- TOC entry 5024 (class 2606 OID 17308)
-- Name: learning_progress learning_progress_resource_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_progress
    ADD CONSTRAINT learning_progress_resource_id_fkey FOREIGN KEY (resource_id) REFERENCES public.learning_resources(resource_id);


--
-- TOC entry 5020 (class 2606 OID 17261)
-- Name: learning_resources learning_resources_skill_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.learning_resources
    ADD CONSTRAINT learning_resources_skill_id_fkey FOREIGN KEY (skill_id) REFERENCES public.skills(skill_id);


--
-- TOC entry 5014 (class 2606 OID 17181)
-- Name: placement_drives placement_drives_job_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_drives
    ADD CONSTRAINT placement_drives_job_id_fkey FOREIGN KEY (job_id) REFERENCES public.job_roles(job_id);


--
-- TOC entry 5013 (class 2606 OID 17166)
-- Name: resumes resumes_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resumes
    ADD CONSTRAINT resumes_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(student_id);


--
-- TOC entry 5018 (class 2606 OID 17244)
-- Name: skill_analyses skill_analyses_job_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.skill_analyses
    ADD CONSTRAINT skill_analyses_job_id_fkey FOREIGN KEY (job_id) REFERENCES public.job_roles(job_id);


--
-- TOC entry 5019 (class 2606 OID 17239)
-- Name: skill_analyses skill_analyses_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.skill_analyses
    ADD CONSTRAINT skill_analyses_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(student_id);


--
-- TOC entry 5006 (class 2606 OID 16448)
-- Name: student_skills student_skills_skill_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_skills
    ADD CONSTRAINT student_skills_skill_id_fkey FOREIGN KEY (skill_id) REFERENCES public.skills(skill_id) ON DELETE CASCADE;


--
-- TOC entry 5007 (class 2606 OID 16443)
-- Name: student_skills student_skills_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_skills
    ADD CONSTRAINT student_skills_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(student_id) ON DELETE CASCADE;


--
-- TOC entry 5005 (class 2606 OID 16420)
-- Name: students students_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students
    ADD CONSTRAINT students_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(department_id);


-- Completed on 2026-12-21 12:47:57

--
-- PostgreSQL database dump complete
--

\unrestrict TWePun0Bh6MbMcYnx5HI56wYhJPD89juhBhkp6EzgkBR5F5AzdAAa4fZDypNLKo

