--
-- PostgreSQL database cluster dump
--

\restrict 7ZrzNrVnSHzSgtn4wQkY6XcrSA1FOnBKG1JatZWhne6cltpAZq8DrxJYlE9F8Ge

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Roles
--

CREATE ROLE etudiant;
ALTER ROLE etudiant WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS PASSWORD 'SCRAM-SHA-256$4096:slTdmm2o1hG1sEtxqcZTEA==$Li6ebDcefTdIoIVJnHOAziXGENHixRSWgX+3RYPAN0U=:0r27az/CDDtRqJmJPowGXkPKRitUQRbHI8mDHlSCCfA=';

--
-- User Configurations
--








\unrestrict 7ZrzNrVnSHzSgtn4wQkY6XcrSA1FOnBKG1JatZWhne6cltpAZq8DrxJYlE9F8Ge

--
-- Databases
--

--
-- Database "template1" dump
--

\connect template1

--
-- PostgreSQL database dump
--

\restrict OyqbqVhLYDqAnx5rhgLyDkNRyPkRqME3hjPE5P1XKWvMWc0VFWamtG9WZScwkZX

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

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
-- PostgreSQL database dump complete
--

\unrestrict OyqbqVhLYDqAnx5rhgLyDkNRyPkRqME3hjPE5P1XKWvMWc0VFWamtG9WZScwkZX

--
-- Database "ensah" dump
--

--
-- PostgreSQL database dump
--

\restrict lJ2ukl2xOw8mwUNRTiAIwQ5Ch0PqJypFdO1EOw7ZAysqZBHKBarCE0P3jCCgxjq

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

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
-- Name: ensah; Type: DATABASE; Schema: -; Owner: etudiant
--

CREATE DATABASE ensah WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE ensah OWNER TO etudiant;

\unrestrict lJ2ukl2xOw8mwUNRTiAIwQ5Ch0PqJypFdO1EOw7ZAysqZBHKBarCE0P3jCCgxjq
\connect ensah
\restrict lJ2ukl2xOw8mwUNRTiAIwQ5Ch0PqJypFdO1EOw7ZAysqZBHKBarCE0P3jCCgxjq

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
-- Name: etudiants; Type: TABLE; Schema: public; Owner: etudiant
--

CREATE TABLE public.etudiants (
    id integer NOT NULL,
    nom text
);


ALTER TABLE public.etudiants OWNER TO etudiant;

--
-- Name: etudiants_id_seq; Type: SEQUENCE; Schema: public; Owner: etudiant
--

CREATE SEQUENCE public.etudiants_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.etudiants_id_seq OWNER TO etudiant;

--
-- Name: etudiants_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: etudiant
--

ALTER SEQUENCE public.etudiants_id_seq OWNED BY public.etudiants.id;


--
-- Name: visites; Type: TABLE; Schema: public; Owner: etudiant
--

CREATE TABLE public.visites (
    id integer NOT NULL,
    t timestamp with time zone DEFAULT now()
);


ALTER TABLE public.visites OWNER TO etudiant;

--
-- Name: visites_id_seq; Type: SEQUENCE; Schema: public; Owner: etudiant
--

CREATE SEQUENCE public.visites_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.visites_id_seq OWNER TO etudiant;

--
-- Name: visites_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: etudiant
--

ALTER SEQUENCE public.visites_id_seq OWNED BY public.visites.id;


--
-- Name: etudiants id; Type: DEFAULT; Schema: public; Owner: etudiant
--

ALTER TABLE ONLY public.etudiants ALTER COLUMN id SET DEFAULT nextval('public.etudiants_id_seq'::regclass);


--
-- Name: visites id; Type: DEFAULT; Schema: public; Owner: etudiant
--

ALTER TABLE ONLY public.visites ALTER COLUMN id SET DEFAULT nextval('public.visites_id_seq'::regclass);


--
-- Data for Name: etudiants; Type: TABLE DATA; Schema: public; Owner: etudiant
--

COPY public.etudiants (id, nom) FROM stdin;
1	Amine
2	Salma
\.


--
-- Data for Name: visites; Type: TABLE DATA; Schema: public; Owner: etudiant
--

COPY public.visites (id, t) FROM stdin;
1	2026-12-01 20:36:31.799031+00
2	2026-12-01 20:42:29.625173+00
3	2026-12-01 20:43:00.260301+00
4	2026-12-01 20:43:10.741694+00
5	2026-12-01 20:43:32.989805+00
6	2026-12-01 20:45:56.850989+00
7	2026-12-01 20:46:47.948097+00
8	2026-12-01 20:47:08.3932+00
9	2026-12-01 20:47:27.400855+00
10	2026-12-01 21:16:40.925288+00
11	2026-12-01 21:16:41.088619+00
12	2026-12-01 21:16:41.105586+00
13	2026-12-01 21:16:41.121516+00
14	2026-12-01 21:16:41.136546+00
15	2026-12-01 21:16:41.153266+00
16	2026-12-01 21:16:41.16984+00
17	2026-12-01 21:16:41.188864+00
18	2026-12-01 21:16:41.210057+00
19	2026-12-01 21:16:41.234263+00
20	2026-12-01 21:16:41.250547+00
21	2026-12-01 21:16:41.265328+00
22	2026-12-01 21:16:41.280601+00
23	2026-12-01 21:16:41.296737+00
24	2026-12-01 21:16:41.312768+00
25	2026-12-01 21:16:41.329152+00
26	2026-12-01 21:16:41.344076+00
27	2026-12-01 21:16:41.364642+00
28	2026-12-01 21:16:41.382333+00
29	2026-12-01 21:16:41.401298+00
30	2026-12-01 21:16:41.420724+00
31	2026-12-01 21:16:41.43825+00
32	2026-12-01 21:16:41.457008+00
33	2026-12-01 21:16:41.473343+00
34	2026-12-01 21:16:41.489614+00
35	2026-12-01 21:16:41.505693+00
36	2026-12-01 21:16:41.521808+00
37	2026-12-01 21:16:41.540169+00
38	2026-12-01 21:16:41.555844+00
39	2026-12-01 21:16:41.572956+00
\.


--
-- Name: etudiants_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etudiant
--

SELECT pg_catalog.setval('public.etudiants_id_seq', 2, true);


--
-- Name: visites_id_seq; Type: SEQUENCE SET; Schema: public; Owner: etudiant
--

SELECT pg_catalog.setval('public.visites_id_seq', 39, true);


--
-- PostgreSQL database dump complete
--

\unrestrict lJ2ukl2xOw8mwUNRTiAIwQ5Ch0PqJypFdO1EOw7ZAysqZBHKBarCE0P3jCCgxjq

--
-- Database "postgres" dump
--

\connect postgres

--
-- PostgreSQL database dump
--

\restrict YdXQzMAr8riQntqF0sUflgdopYJ5hKOUM0nzMCob1NByQzbm9EmOnmmtCpJI1gM

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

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
-- PostgreSQL database dump complete
--

\unrestrict YdXQzMAr8riQntqF0sUflgdopYJ5hKOUM0nzMCob1NByQzbm9EmOnmmtCpJI1gM

--
-- PostgreSQL database cluster dump complete
--

