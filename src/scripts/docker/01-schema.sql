
CREATE SEQUENCE public.seq_tbl_comment_id_comment
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

CREATE TABLE public.tbl_class (
    "position" numeric(38,2) NOT NULL,
    create_at timestamp(6) without time zone,
    create_by bigint,
    id_class bigint NOT NULL,
    id_company bigint NOT NULL,
    id_course bigint NOT NULL,
    id_teacher bigint NOT NULL,
    update_at timestamp(6) without time zone,
    update_by bigint,
    title character varying(100) NOT NULL,
    description character varying(250) NOT NULL,
    markdown_content character varying(4000),
    id_video character varying(255),
    status character varying(255),
    type_class character varying(255) NOT NULL,
    url_image character varying(255),
    url_video character varying(255),
    CONSTRAINT tbl_class_type_class_check CHECK (((type_class)::text = ANY ((ARRAY['PROMO'::character varying, 'SEPARATOR'::character varying, 'TAG'::character varying, 'CLASS'::character varying, 'FINAL'::character varying, 'START'::character varying])::text[])))
);

CREATE TABLE public.tbl_comment (
    dislike_comment integer,
    like_comment integer,
    register_date timestamp(6) without time zone,
    create_at timestamp(6) without time zone,
    create_by bigint,
    id_class bigint NOT NULL,
    id_comment bigint NOT NULL,
    id_comment_ref bigint,
    id_company bigint NOT NULL,
    register_user bigint,
    update_at timestamp(6) without time zone,
    update_by bigint,
    markdown_content character varying(255),
    status character varying(255),
    type_comment character varying(255) NOT NULL,
    CONSTRAINT tbl_comment_type_comment_check CHECK (((type_comment)::text = ANY ((ARRAY['QUEST'::character varying, 'RESPONSE'::character varying, 'CONTRIBUTION'::character varying])::text[])))
);

CREATE TABLE public.tbl_company (
    create_at timestamp(6) without time zone,
    create_by bigint,
    id_company bigint NOT NULL,
    update_at timestamp(6) without time zone,
    update_by bigint,
    company character varying(255),
    name character varying(255),
    status character varying(255),
    url_logo character varying(255),
    gloss bytea
);

CREATE TABLE public.tbl_course (
    create_at timestamp(6) without time zone,
    create_by bigint,
    id_company bigint NOT NULL,
    id_course bigint NOT NULL,
    id_exam bigint NOT NULL,
    id_module bigint NOT NULL,
    id_teacher bigint NOT NULL,
    update_at timestamp(6) without time zone,
    update_by bigint,
    title character varying(100) NOT NULL,
    description character varying(500) NOT NULL,
    markdown_content character varying(4000),
    status character varying(255),
    url_background character varying(255),
    url_icon character varying(255),
    url_logo character varying(255)
);

CREATE TABLE public.tbl_exam (
    max_attempts integer NOT NULL,
    min_score integer NOT NULL,
    number_questions integer NOT NULL,
    "time" integer NOT NULL,
    create_at timestamp(6) without time zone,
    create_by bigint,
    id_company bigint NOT NULL,
    id_course bigint NOT NULL,
    id_exam bigint NOT NULL,
    update_at timestamp(6) without time zone,
    update_by bigint,
    title character varying(100) NOT NULL,
    description character varying(250) NOT NULL,
    markdown_content character varying(4000),
    status character varying(255),
    type_exam character varying(255) NOT NULL,
    CONSTRAINT tbl_exam_type_exam_check CHECK (((type_exam)::text = ANY ((ARRAY['PRACTICE'::character varying, 'QUIZ'::character varying, 'OTHER'::character varying])::text[])))
);

CREATE TABLE public.tbl_module (
    create_at timestamp(6) without time zone,
    create_by bigint,
    id_company bigint NOT NULL,
    id_module bigint NOT NULL,
    update_at timestamp(6) without time zone,
    update_by bigint,
    title character varying(100) NOT NULL,
    description character varying(250) NOT NULL,
    markdown_content character varying(4000),
    status character varying(255),
    url_background character varying(255),
    url_icon character varying(255),
    url_logo character varying(255)
);

CREATE SEQUENCE public.tbl_module_id_company_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE public.tbl_module_id_company_seq OWNED BY public.tbl_module.id_company;

CREATE TABLE public.tbl_question (
    id_answer integer NOT NULL,
    "position" numeric(38,2) NOT NULL,
    score integer NOT NULL,
    type_question smallint NOT NULL,
    id_company bigint NOT NULL,
    id_exam bigint NOT NULL,
    id_question bigint NOT NULL,
    alternative1 character varying(250) NOT NULL,
    alternative2 character varying(250) NOT NULL,
    alternative3 character varying(250) NOT NULL,
    alternative4 character varying(250) NOT NULL,
    alternative5 character varying(250) NOT NULL,
    question character varying(250) NOT NULL,
    answer character varying(255) NOT NULL,
    CONSTRAINT tbl_question_type_question_check CHECK (((type_question >= 0) AND (type_question <= 4)))
);

CREATE TABLE public.tbl_teacher (
    create_at timestamp(6) without time zone,
    create_by bigint,
    id_company bigint NOT NULL,
    id_teacher bigint NOT NULL,
    update_at timestamp(6) without time zone,
    update_by bigint,
    last_name character varying(255),
    name character varying(255),
    status character varying(255),
    url_photo character varying(255)
);

CREATE TABLE public.tbl_user (
    expire_date date,
    nivel integer,
    regist_date date,
    create_at timestamp(6) without time zone,
    create_by bigint,
    id_company bigint NOT NULL,
    id_user bigint NOT NULL,
    update_at timestamp(6) without time zone,
    update_by bigint,
    address character varying(255),
    comment character varying(255),
    email character varying(255),
    encode character varying(255) NOT NULL,
    last_name character varying(255),
    name character varying(255),
    phone character varying(255),
    role character varying(255),
    secret_code character varying(255),
    status character varying(255),
    url_photo character varying(255),
    username character varying(255) NOT NULL
);

CREATE TABLE public.tbl_user_class (
    advance numeric(38,2),
    begin boolean,
    end_date date,
    expiration_date date,
    finalized boolean,
    locked boolean,
    progress boolean,
    register_date date,
    required_time numeric(38,2),
    start_date date,
    create_at timestamp(6) without time zone,
    create_by bigint,
    id_class bigint NOT NULL,
    id_company bigint NOT NULL,
    id_user bigint NOT NULL,
    update_at timestamp(6) without time zone,
    update_by bigint,
    user_register bigint,
    status character varying(255)
);

CREATE TABLE public.tbl_user_course (
    advance numeric(38,2),
    begin boolean,
    end_date date,
    expiration_date date,
    finalized boolean,
    locked boolean,
    progress boolean,
    register_date date,
    required_time numeric(38,2),
    start_date date,
    create_at timestamp(6) without time zone,
    create_by bigint,
    id_company bigint NOT NULL,
    id_course bigint NOT NULL,
    id_last_exam bigint,
    id_user bigint NOT NULL,
    update_at timestamp(6) without time zone,
    update_by bigint,
    user_register bigint,
    status character varying(255)
);

CREATE TABLE public.tbl_user_module (
    advance numeric(38,2),
    begin boolean,
    end_date date,
    expiration_date date,
    finalized boolean,
    locked boolean,
    progress boolean,
    register_date date,
    required_time numeric(38,2),
    start_date date,
    id_company bigint NOT NULL,
    id_module bigint NOT NULL,
    id_user bigint NOT NULL,
    user_register bigint
);

ALTER TABLE ONLY public.tbl_module ALTER COLUMN id_company SET DEFAULT nextval('public.tbl_module_id_company_seq'::regclass);

ALTER TABLE ONLY public.tbl_class
    ADD CONSTRAINT tbl_class_pkey PRIMARY KEY (id_class, id_company);

ALTER TABLE ONLY public.tbl_comment
    ADD CONSTRAINT tbl_comment_pkey PRIMARY KEY (id_comment, id_company);

ALTER TABLE ONLY public.tbl_company
    ADD CONSTRAINT tbl_company_pkey PRIMARY KEY (id_company);

ALTER TABLE ONLY public.tbl_course
    ADD CONSTRAINT tbl_course_id_company_id_exam_key UNIQUE (id_company, id_exam);

ALTER TABLE ONLY public.tbl_course
    ADD CONSTRAINT tbl_course_pkey PRIMARY KEY (id_company, id_course);

ALTER TABLE ONLY public.tbl_exam
    ADD CONSTRAINT tbl_exam_pkey PRIMARY KEY (id_company, id_exam);

ALTER TABLE ONLY public.tbl_module
    ADD CONSTRAINT tbl_module_pkey PRIMARY KEY (id_company, id_module);

ALTER TABLE ONLY public.tbl_question
    ADD CONSTRAINT tbl_question_pkey PRIMARY KEY (id_company, id_question);

ALTER TABLE ONLY public.tbl_teacher
    ADD CONSTRAINT tbl_teacher_pkey PRIMARY KEY (id_company, id_teacher);

ALTER TABLE ONLY public.tbl_user_class
    ADD CONSTRAINT tbl_user_class_pkey PRIMARY KEY (id_class, id_company, id_user);

ALTER TABLE ONLY public.tbl_user_course
    ADD CONSTRAINT tbl_user_course_pkey PRIMARY KEY (id_company, id_course, id_user);

ALTER TABLE ONLY public.tbl_user_module
    ADD CONSTRAINT tbl_user_module_pkey PRIMARY KEY (id_company, id_module, id_user);

ALTER TABLE ONLY public.tbl_user
    ADD CONSTRAINT tbl_user_pkey PRIMARY KEY (id_company, id_user);

ALTER TABLE ONLY public.tbl_comment
    ADD CONSTRAINT fkd9niocpm4yqqpf8pbq3yootmk FOREIGN KEY (id_class, id_company) REFERENCES public.tbl_class(id_class, id_company);

ALTER TABLE ONLY public.tbl_question
    ADD CONSTRAINT fkhxjbqig5esrl50nbxqwp4u8n3 FOREIGN KEY (id_company, id_exam) REFERENCES public.tbl_exam(id_company, id_exam);

ALTER TABLE ONLY public.tbl_comment
    ADD CONSTRAINT fkmtnsv5g7wnqm4sxs1bqs4b02f FOREIGN KEY (id_comment_ref, id_company) REFERENCES public.tbl_comment(id_comment, id_company);

ALTER TABLE ONLY public.tbl_course
    ADD CONSTRAINT fknt7cj73b1nhw9qco0x6xc321i FOREIGN KEY (id_company, id_teacher) REFERENCES public.tbl_teacher(id_company, id_teacher);

ALTER TABLE ONLY public.tbl_course
    ADD CONSTRAINT fkp9wxah6h6xw4vwihhav8gyjyj FOREIGN KEY (id_company, id_exam) REFERENCES public.tbl_exam(id_company, id_exam);

ALTER TABLE ONLY public.tbl_user
    ADD CONSTRAINT fkq3mv0yowf2wjmtflk23duypt1 FOREIGN KEY (id_company) REFERENCES public.tbl_company(id_company);

ALTER TABLE ONLY public.tbl_course
    ADD CONSTRAINT fkr03548wnyov637u02sm11b99v FOREIGN KEY (id_company, id_module) REFERENCES public.tbl_module(id_company, id_module);

ALTER TABLE ONLY public.tbl_class
    ADD CONSTRAINT fkray8k6quu85j4utai0vvt483h FOREIGN KEY (id_company, id_teacher) REFERENCES public.tbl_teacher(id_company, id_teacher);

