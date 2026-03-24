--
-- PostgreSQL database dump
--

\restrict ycKQtDVHfAiyaIUZFQYtARngAIgvPNdK07i9HWeDEihzU2pbpPUBLXG6slsrSg2

-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.1 (Homebrew)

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

--
-- Name: appschema; Type: SCHEMA; Schema: -; Owner: task_user
--

CREATE SCHEMA appschema;


ALTER SCHEMA appschema OWNER TO task_user;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: categories; Type: TABLE; Schema: appschema; Owner: task_user
--

CREATE TABLE appschema.categories (
    id integer NOT NULL,
    name character varying(80) NOT NULL
);


ALTER TABLE appschema.categories OWNER TO task_user;

--
-- Name: categories_id_seq; Type: SEQUENCE; Schema: appschema; Owner: task_user
--

CREATE SEQUENCE appschema.categories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE appschema.categories_id_seq OWNER TO task_user;

--
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: appschema; Owner: task_user
--

ALTER SEQUENCE appschema.categories_id_seq OWNED BY appschema.categories.id;


--
-- Name: quotes; Type: TABLE; Schema: appschema; Owner: task_user
--

CREATE TABLE appschema.quotes (
    id integer NOT NULL,
    text text NOT NULL,
    author character varying(120),
    saved_at timestamp without time zone NOT NULL,
    user_id integer NOT NULL
);


ALTER TABLE appschema.quotes OWNER TO task_user;

--
-- Name: quotes_id_seq; Type: SEQUENCE; Schema: appschema; Owner: task_user
--

CREATE SEQUENCE appschema.quotes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE appschema.quotes_id_seq OWNER TO task_user;

--
-- Name: quotes_id_seq; Type: SEQUENCE OWNED BY; Schema: appschema; Owner: task_user
--

ALTER SEQUENCE appschema.quotes_id_seq OWNED BY appschema.quotes.id;


--
-- Name: task_notes; Type: TABLE; Schema: appschema; Owner: task_user
--

CREATE TABLE appschema.task_notes (
    id integer NOT NULL,
    content text NOT NULL,
    created_at timestamp without time zone NOT NULL,
    task_id integer NOT NULL
);


ALTER TABLE appschema.task_notes OWNER TO task_user;

--
-- Name: task_notes_id_seq; Type: SEQUENCE; Schema: appschema; Owner: task_user
--

CREATE SEQUENCE appschema.task_notes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE appschema.task_notes_id_seq OWNER TO task_user;

--
-- Name: task_notes_id_seq; Type: SEQUENCE OWNED BY; Schema: appschema; Owner: task_user
--

ALTER SEQUENCE appschema.task_notes_id_seq OWNED BY appschema.task_notes.id;


--
-- Name: tasks; Type: TABLE; Schema: appschema; Owner: task_user
--

CREATE TABLE appschema.tasks (
    id integer NOT NULL,
    title character varying(200) NOT NULL,
    description text,
    due_date timestamp without time zone,
    status character varying(20) NOT NULL,
    user_id integer NOT NULL,
    category_id integer
);


ALTER TABLE appschema.tasks OWNER TO task_user;

--
-- Name: tasks_id_seq; Type: SEQUENCE; Schema: appschema; Owner: task_user
--

CREATE SEQUENCE appschema.tasks_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE appschema.tasks_id_seq OWNER TO task_user;

--
-- Name: tasks_id_seq; Type: SEQUENCE OWNED BY; Schema: appschema; Owner: task_user
--

ALTER SEQUENCE appschema.tasks_id_seq OWNED BY appschema.tasks.id;


--
-- Name: users; Type: TABLE; Schema: appschema; Owner: task_user
--

CREATE TABLE appschema.users (
    id integer NOT NULL,
    name character varying(80) NOT NULL,
    email character varying(120) NOT NULL,
    password character varying(128) NOT NULL
);


ALTER TABLE appschema.users OWNER TO task_user;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: appschema; Owner: task_user
--

CREATE SEQUENCE appschema.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE appschema.users_id_seq OWNER TO task_user;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: appschema; Owner: task_user
--

ALTER SEQUENCE appschema.users_id_seq OWNED BY appschema.users.id;


--
-- Name: categories id; Type: DEFAULT; Schema: appschema; Owner: task_user
--

ALTER TABLE ONLY appschema.categories ALTER COLUMN id SET DEFAULT nextval('appschema.categories_id_seq'::regclass);


--
-- Name: quotes id; Type: DEFAULT; Schema: appschema; Owner: task_user
--

ALTER TABLE ONLY appschema.quotes ALTER COLUMN id SET DEFAULT nextval('appschema.quotes_id_seq'::regclass);


--
-- Name: task_notes id; Type: DEFAULT; Schema: appschema; Owner: task_user
--

ALTER TABLE ONLY appschema.task_notes ALTER COLUMN id SET DEFAULT nextval('appschema.task_notes_id_seq'::regclass);


--
-- Name: tasks id; Type: DEFAULT; Schema: appschema; Owner: task_user
--

ALTER TABLE ONLY appschema.tasks ALTER COLUMN id SET DEFAULT nextval('appschema.tasks_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: appschema; Owner: task_user
--

ALTER TABLE ONLY appschema.users ALTER COLUMN id SET DEFAULT nextval('appschema.users_id_seq'::regclass);


--
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: appschema; Owner: task_user
--

ALTER TABLE ONLY appschema.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- Name: quotes quotes_pkey; Type: CONSTRAINT; Schema: appschema; Owner: task_user
--

ALTER TABLE ONLY appschema.quotes
    ADD CONSTRAINT quotes_pkey PRIMARY KEY (id);


--
-- Name: task_notes task_notes_pkey; Type: CONSTRAINT; Schema: appschema; Owner: task_user
--

ALTER TABLE ONLY appschema.task_notes
    ADD CONSTRAINT task_notes_pkey PRIMARY KEY (id);


--
-- Name: tasks tasks_pkey; Type: CONSTRAINT; Schema: appschema; Owner: task_user
--

ALTER TABLE ONLY appschema.tasks
    ADD CONSTRAINT tasks_pkey PRIMARY KEY (id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: appschema; Owner: task_user
--

ALTER TABLE ONLY appschema.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: appschema; Owner: task_user
--

ALTER TABLE ONLY appschema.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: quotes quotes_user_id_fkey; Type: FK CONSTRAINT; Schema: appschema; Owner: task_user
--

ALTER TABLE ONLY appschema.quotes
    ADD CONSTRAINT quotes_user_id_fkey FOREIGN KEY (user_id) REFERENCES appschema.users(id);


--
-- Name: task_notes task_notes_task_id_fkey; Type: FK CONSTRAINT; Schema: appschema; Owner: task_user
--

ALTER TABLE ONLY appschema.task_notes
    ADD CONSTRAINT task_notes_task_id_fkey FOREIGN KEY (task_id) REFERENCES appschema.tasks(id);


--
-- Name: tasks tasks_category_id_fkey; Type: FK CONSTRAINT; Schema: appschema; Owner: task_user
--

ALTER TABLE ONLY appschema.tasks
    ADD CONSTRAINT tasks_category_id_fkey FOREIGN KEY (category_id) REFERENCES appschema.categories(id);


--
-- Name: tasks tasks_user_id_fkey; Type: FK CONSTRAINT; Schema: appschema; Owner: task_user
--

ALTER TABLE ONLY appschema.tasks
    ADD CONSTRAINT tasks_user_id_fkey FOREIGN KEY (user_id) REFERENCES appschema.users(id);


--
-- PostgreSQL database dump complete
--

\unrestrict ycKQtDVHfAiyaIUZFQYtARngAIgvPNdK07i9HWeDEihzU2pbpPUBLXG6slsrSg2

