--
-- PostgreSQL database dump
--

\restrict zygkrOunVNalDt5EkdWiKLniCXsxgHDoI8MNwH2k5jqmOgL4P0DDXwWFXyi6l8i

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
-- Data for Name: categories; Type: TABLE DATA; Schema: appschema; Owner: task_user
--

COPY appschema.categories (id, name) FROM stdin;
1	School
2	Work
3	Personal
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: appschema; Owner: task_user
--

COPY appschema.users (id, name, email, password) FROM stdin;
1	Demo User	demo@example.com	pass
\.


--
-- Data for Name: quotes; Type: TABLE DATA; Schema: appschema; Owner: task_user
--

COPY appschema.quotes (id, text, author, saved_at, user_id) FROM stdin;
7	An excellent leader must be passionate because it’s their duty to keep everyone moving forward.	Nico Yazawa	2025-12-07 02:41:50.362538	1
8	Life is not a game of luck. If you wanna win, work hard.	Sora	2025-12-07 02:41:56.202035	1
9	It’s not the years in your life that count. It’s the life in your years.	Abraham Lincoln	2025-12-07 02:42:00.260292	1
10	The person who says it cannot be done should not interrupt the person who is doing it.	Chinese Proverb	2025-12-07 02:42:04.581289	1
11	If you don’t like your destiny, don’t accept it. Instead, have the courage to change it the way you want it to be.	Naruto Uzumaki	2025-12-07 02:42:11.136432	1
12	As Long As We Continue To Fight We Are Not Defeated	Miche Zacharius	2025-12-07 02:42:14.504567	1
13	There are no traffic jams along the extra mile.	Roger Staubach	2025-12-07 02:42:18.632156	1
14	If you want to lift yourself up, lift up someone else.	Booker T. Washington	2025-12-07 02:42:21.466731	1
15	This World Is Cruel And It s Also Very Beautiful	Mikasa	2025-12-07 21:11:14.45133	1
16	Life shrinks or expands in proportion to one’s courage.	Anais Nin	2025-12-07 21:11:17.29541	1
\.


--
-- Data for Name: tasks; Type: TABLE DATA; Schema: appschema; Owner: task_user
--

COPY appschema.tasks (id, title, description, due_date, status, user_id, category_id) FROM stdin;
2	wash dishes		2025-12-01 00:00:00	complete	1	\N
3	Vacum Carpets	living room and bedroom	2025-12-12 00:00:00	pending	1	\N
4	Read a book	Pride and prejudice by jane austine	2026-01-01 00:00:00	pending	1	\N
5	Study Design Patterns	focus on UML	2025-12-15 00:00:00	pending	1	\N
6	Study for Capstone	focus on flashcards	2025-12-15 00:00:00	pending	1	\N
8	Edit Resume	include experience, upcoming projects and reformat the document	2025-12-10 00:00:00	pending	1	\N
7	Walk The Dogs	give calm treats to dogs for anxiety	2025-12-07 00:00:00	complete	1	\N
9	Work On Wellness App	App must have a 1000 lines of code	2025-12-09 00:00:00	complete	1	\N
\.


--
-- Data for Name: task_notes; Type: TABLE DATA; Schema: appschema; Owner: task_user
--

COPY appschema.task_notes (id, content, created_at, task_id) FROM stdin;
1	make sure to dry and put them away	2025-12-07 15:40:10.682731	2
2	make sure to dry and put them away	2025-12-07 15:40:18.251036	7
3	clean vacum after too	2025-12-07 15:40:34.383971	3
4	Remmber it's ASCII UML	2025-12-07 15:40:59.033169	5
5	Textbook link is provided on canvas	2025-12-07 15:41:22.99722	6
6	read 30 pages	2025-12-07 15:41:37.66484	4
7	have resume reviewed through a career counselor	2025-12-07 18:37:03.46052	8
8	Include features such as logging nutrition and viewing steps per day	2025-12-07 18:46:03.126801	9
\.


--
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: appschema; Owner: task_user
--

SELECT pg_catalog.setval('appschema.categories_id_seq', 3, true);


--
-- Name: quotes_id_seq; Type: SEQUENCE SET; Schema: appschema; Owner: task_user
--

SELECT pg_catalog.setval('appschema.quotes_id_seq', 16, true);


--
-- Name: task_notes_id_seq; Type: SEQUENCE SET; Schema: appschema; Owner: task_user
--

SELECT pg_catalog.setval('appschema.task_notes_id_seq', 10, true);


--
-- Name: tasks_id_seq; Type: SEQUENCE SET; Schema: appschema; Owner: task_user
--

SELECT pg_catalog.setval('appschema.tasks_id_seq', 11, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: appschema; Owner: task_user
--

SELECT pg_catalog.setval('appschema.users_id_seq', 1, true);


--
-- PostgreSQL database dump complete
--

\unrestrict zygkrOunVNalDt5EkdWiKLniCXsxgHDoI8MNwH2k5jqmOgL4P0DDXwWFXyi6l8i

