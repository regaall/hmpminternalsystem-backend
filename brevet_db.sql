--
-- PostgreSQL database dump
--

\restrict 2FwzdFPsO35n5qpNqYLUughss9inF38z5U9UJh5RP0K1Spy7f28o6dvNs5M30C3

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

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
-- Name: brevet; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.brevet (
    id integer NOT NULL,
    personel_id integer,
    name character varying(100) NOT NULL,
    start_date date,
    expiry_date date,
    file character varying(255),
    created_at timestamp without time zone DEFAULT now(),
    master_brevet_id integer
);


ALTER TABLE public.brevet OWNER TO postgres;

--
-- Name: brevet_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.brevet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.brevet_id_seq OWNER TO postgres;

--
-- Name: brevet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.brevet_id_seq OWNED BY public.brevet.id;


--
-- Name: master_brevet; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.master_brevet (
    id integer NOT NULL,
    nama_brevet character varying(30) NOT NULL,
    issued_by character varying(30) NOT NULL,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.master_brevet OWNER TO postgres;

--
-- Name: master_brevet_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.master_brevet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.master_brevet_id_seq OWNER TO postgres;

--
-- Name: master_brevet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.master_brevet_id_seq OWNED BY public.master_brevet.id;


--
-- Name: master_office; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.master_office (
    id integer NOT NULL,
    lokasi character varying(30) NOT NULL,
    latitude character varying(50),
    longitude character varying(50),
    created_at timestamp without time zone DEFAULT now(),
    address text
);


ALTER TABLE public.master_office OWNER TO postgres;

--
-- Name: master_office_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.master_office_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.master_office_id_seq OWNER TO postgres;

--
-- Name: master_office_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.master_office_id_seq OWNED BY public.master_office.id;


--
-- Name: personel; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.personel (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    foto character varying(255),
    tanggal_lahir date,
    no_telp character varying(20) NOT NULL,
    email character varying(100) NOT NULL,
    nama_cv character varying(100),
    original_cv character varying(255),
    cv_name character varying(255),
    lokasi character varying(50),
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.personel OWNER TO postgres;

--
-- Name: personel_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.personel_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.personel_id_seq OWNER TO postgres;

--
-- Name: personel_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.personel_id_seq OWNED BY public.personel.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username character varying(50) NOT NULL,
    password character varying(255) NOT NULL,
    role character varying(20) NOT NULL,
    created_at timestamp without time zone DEFAULT now(),
    CONSTRAINT users_role_check CHECK (((role)::text = ANY ((ARRAY['admin_full'::character varying, 'admin_brevet'::character varying, 'admin_monitoring'::character varying])::text[])))
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: brevet id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.brevet ALTER COLUMN id SET DEFAULT nextval('public.brevet_id_seq'::regclass);


--
-- Name: master_brevet id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_brevet ALTER COLUMN id SET DEFAULT nextval('public.master_brevet_id_seq'::regclass);


--
-- Name: master_office id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_office ALTER COLUMN id SET DEFAULT nextval('public.master_office_id_seq'::regclass);


--
-- Name: personel id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personel ALTER COLUMN id SET DEFAULT nextval('public.personel_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: brevet; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.brevet (id, personel_id, name, start_date, expiry_date, file, created_at, master_brevet_id) FROM stdin;
3	1	b	2026-03-31	2028-12-31	1774919536897.pdf	2026-03-31 08:12:16.954425	\N
6	2	d	2026-03-10	2026-04-30	1775018571766.pdf	2026-03-31 13:47:48.053785	\N
5	2	c	2026-03-29	2026-06-29	1775018607101.pdf	2026-03-31 13:47:29.63519	\N
2	1	a	2026-03-29	2026-01-28	1774919503079.pdf	2026-03-31 08:11:43.117001	\N
4	2	a	2026-03-30	2024-01-30	1774939615963.pdf	2026-03-31 13:46:56.017403	\N
7	3	a	2023-01-10	2026-01-10	\N	2026-04-13 10:18:14.885663	1
8	4	b	2022-05-15	2025-05-15	\N	2026-04-13 10:18:14.885663	4
9	5	c	2023-03-20	2026-03-20	\N	2026-04-13 10:18:14.885663	5
10	6	d	2021-08-01	2024-08-01	\N	2026-04-13 10:18:14.885663	6
11	7	e	2023-06-10	2026-06-10	\N	2026-04-13 10:18:14.885663	7
12	8	a	2022-11-05	2024-11-05	\N	2026-04-13 10:18:14.885663	1
13	9	b	2023-07-20	2026-07-20	\N	2026-04-13 10:18:14.885663	4
14	10	c	2021-04-15	2024-04-15	\N	2026-04-13 10:18:14.885663	5
15	11	d	2023-09-01	2025-12-01	\N	2026-04-13 10:18:14.885663	6
16	12	e	2022-02-28	2025-02-28	\N	2026-04-13 10:18:14.885663	7
\.


--
-- Data for Name: master_brevet; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.master_brevet (id, nama_brevet, issued_by, created_at) FROM stdin;
4	b	a	2026-04-10 16:04:53.722845
6	d	aa	2026-04-10 16:13:04.427082
7	e	rr	2026-04-10 16:13:14.132795
5	c	c	2026-04-10 16:05:55.903945
1	a	aisyah	2026-04-06 15:20:28.99166
\.


--
-- Data for Name: master_office; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.master_office (id, lokasi, latitude, longitude, created_at, address) FROM stdin;
32	Cabang Jakarta	-6.2615	106.7837	2026-04-07 09:11:36.722976	Jl. Raya Pasar Minggu No.34, Pasar Minggu, Jakarta Selatan
11	Pusat	-6.2615	106.7837	2026-04-07 08:56:53.147794	Jl. Raya Pasar Minggu No.34, Pasar Minggu, Jakarta Selatan 12780
1	Cabang Balikpapan	-1.2654	116.8313	2026-04-07 08:56:53.147794	Jl. Jend. Sudirman No.17, Balikpapan, Kalimantan Timur
2	Cabang Banda Aceh	5.5483	95.3238	2026-04-07 08:56:53.147794	Jl. T. Nyak Arief No.219, Banda Aceh, Aceh
3	Cabang Bandar Lampung	-5.3971	105.2668	2026-04-07 08:56:53.147794	Jl. Jend. Sudirman No.54, Bandar Lampung
4	Cabang Bandung	-6.9175	107.6191	2026-04-07 08:56:53.147794	Jl. Soekarno Hatta No.456, Bandung, Jawa Barat
5	Cabang Banjarmasin	-3.3186	114.5944	2026-04-07 08:56:53.147794	Jl. A. Yani Km.3, Banjarmasin, Kalimantan Selatan
6	Cabang Batam	1.1301	104.0529	2026-04-07 08:56:53.147794	Jl. Raja Ali Haji, Batam, Kepulauan Riau
7	Cabang Bekasi	-6.2383	106.9756	2026-04-07 08:56:53.147794	Jl. Ahmad Yani No.1, Bekasi, Jawa Barat
8	Cabang Bengkulu	-3.7928	102.2608	2026-04-07 08:56:53.147794	Jl. Jend. Sudirman No.7, Bengkulu
9	Cabang Cilegon	-6.0023	106.0052	2026-04-07 08:56:53.147794	Jl. Jend. Achmad Yani No.106, Cilegon, Banten
10	Cabang Denpasar	-8.6705	115.2126	2026-04-07 08:56:53.147794	Jl. Bypass Ngurah Rai No.7, Denpasar, Bali
12	Cabang Jambi	-1.6101	103.6131	2026-04-07 08:56:53.147794	Jl. Jend. Sudirman No.49, Jambi
13	Cabang Jayapura	-2.5916	140.6690	2026-04-07 08:56:53.147794	Jl. Raya Abepura, Jayapura, Papua
14	Cabang Kendari	-4.0017	122.5127	2026-04-07 08:56:53.147794	Jl. Martadinata No.1, Kendari, Sulawesi Tenggara
15	Cabang Kupang	-10.1771	123.6070	2026-04-07 08:56:53.147794	Jl. Eltari No.1, Kupang, Nusa Tenggara Timur
16	Cabang Makassar	-5.1477	119.4327	2026-04-07 08:56:53.147794	Jl. Urip Sumoharjo No.90, Makassar, Sulawesi Selatan
17	Cabang Malang	-7.9666	112.6326	2026-04-07 08:56:53.147794	Jl. Jaksa Agung Suprapto No.38, Malang, Jawa Timur
18	Cabang Manado	1.4748	124.8421	2026-04-07 08:56:53.147794	Jl. Piere Tendean No.1, Manado, Sulawesi Utara
19	Cabang Mataram	-8.5833	116.1167	2026-04-07 08:56:53.147794	Jl. Langko No.23, Mataram, Nusa Tenggara Barat
20	Cabang Medan	3.5952	98.6722	2026-04-07 08:56:53.147794	Jl. Nibung Raya No.21-23, Medan, Sumatera Utara
21	Cabang Padang	-0.9492	100.3543	2026-04-07 08:56:53.147794	Jl. Khatib Sulaiman No.1, Padang, Sumatera Barat
22	Cabang Palembang	-2.9761	104.7754	2026-04-07 08:56:53.147794	Jl. Jend. Sudirman No.1, Palembang, Sumatera Selatan
23	Cabang Palu	-0.9015	119.8707	2026-04-07 08:56:53.147794	Jl. Emmylia No.1, Palu, Sulawesi Tengah
24	Cabang Pekanbaru	0.5071	101.4478	2026-04-07 08:56:53.147794	Jl. Jend. Sudirman No.1, Pekanbaru, Riau
25	Cabang Pontianak	-0.0263	109.3425	2026-04-07 08:56:53.147794	Jl. Ahmad Yani No.1, Pontianak, Kalimantan Barat
26	Cabang Samarinda	-0.5022	117.1536	2026-04-07 08:56:53.147794	Jl. Jend. Sudirman No.1, Samarinda, Kalimantan Timur
27	Cabang Semarang	-6.9932	110.4203	2026-04-07 08:56:53.147794	Jl. Sisingamangaraja No.7, Semarang, Jawa Tengah
28	Cabang Sorong	-0.8917	131.2558	2026-04-07 08:56:53.147794	Jl. Jend. Sudirman No.1, Sorong, Papua Barat
29	Cabang Surabaya	-7.2575	112.7521	2026-04-07 08:56:53.147794	Jl. Kalimantan No.55, Surabaya, Jawa Timur
30	Cabang Surakarta	-7.5561	110.8317	2026-04-07 08:56:53.147794	Jl. Slamet Riyadi No.1, Surakarta, Jawa Tengah
31	Cabang Yogyakarta	-7.7956	110.3695	2026-04-07 08:56:53.147794	Jl. Laksda Adisucipto No.1, Yogyakarta
33	aaaaaaaaaaaa	0,0000	000,00000	2026-04-10 14:52:46.304748	aaaaaaaaaa
\.


--
-- Data for Name: personel; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.personel (id, name, foto, tanggal_lahir, no_telp, email, nama_cv, original_cv, cv_name, lokasi, created_at) FROM stdin;
1	Aisyah Syarif Marie	1774839679475.jpg	2026-03-28	087776669123	aisyahsyarifmarie@gmail.com	aisyah syarif marie_cv	1774839679481.pdf	CV-ALVIN FAIZ.pdf	Pusat	2026-03-30 10:01:19.542092
2	alvin faiz	1774939572102.png	2026-03-30	08111111111122	alvinfaiz@gmail.com	alvin_cv	1774939572105.pdf	daftar Jasa SBU HMPM.pdf	Cabang Jayapura	2026-03-31 13:46:12.184476
3	Budi Santoso	\N	1990-05-15	081234567001	budi.santoso@gmail.com	budi_cv	\N	\N	Pusat	2026-04-13 10:07:12.271774
4	Citra Dewi	\N	1992-08-20	081234567002	citra.dewi@gmail.com	citra_cv	\N	\N	Pusat	2026-04-13 10:07:12.271774
5	Dian Pratama	\N	1988-03-10	081234567003	dian.pratama@gmail.com	dian_cv	\N	\N	Cabang Jayapura	2026-04-13 10:07:12.271774
6	Eko Wahyudi	\N	1995-11-25	081234567004	eko.wahyudi@gmail.com	eko_cv	\N	\N	Pusat	2026-04-13 10:07:12.271774
7	Fitri Rahayu	\N	1993-07-08	081234567005	fitri.rahayu@gmail.com	fitri_cv	\N	\N	Cabang Jayapura	2026-04-13 10:07:12.271774
8	Gilang Permana	\N	1991-01-30	081234567006	gilang.permana@gmail.com	gilang_cv	\N	\N	Pusat	2026-04-13 10:07:12.271774
9	Hani Kusuma	\N	1994-09-14	081234567007	hani.kusuma@gmail.com	hani_cv	\N	\N	Cabang Jayapura	2026-04-13 10:07:12.271774
10	Indra Wijaya	\N	1989-04-22	081234567008	indra.wijaya@gmail.com	indra_cv	\N	\N	Pusat	2026-04-13 10:07:12.271774
11	Joko Susilo	\N	1996-12-05	081234567009	joko.susilo@gmail.com	joko_cv	\N	\N	Cabang Jayapura	2026-04-13 10:07:12.271774
12	Kartika Sari	\N	1990-06-18	081234567010	kartika.sari@gmail.com	kartika_cv	\N	\N	Pusat	2026-04-13 10:07:12.271774
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, username, password, role, created_at) FROM stdin;
1	admin	$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	admin_full	2026-04-02 09:26:58.855969
3	aleks	$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	admin_brevet	2026-04-10 09:02:44.352979
4	tarifah	$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	admin_monitoring	2026-04-10 09:02:44.352979
2	aisyah	$2b$10$JIjqnJdPGK8SZH/EojjOr.q1nlEZMEoNC88Z526WGSCSNis.vsAq.	admin_full	2026-04-10 09:02:44.352979
\.


--
-- Name: brevet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.brevet_id_seq', 16, true);


--
-- Name: master_brevet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.master_brevet_id_seq', 7, true);


--
-- Name: master_office_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.master_office_id_seq', 33, true);


--
-- Name: personel_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.personel_id_seq', 12, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 4, true);


--
-- Name: brevet brevet_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.brevet
    ADD CONSTRAINT brevet_pkey PRIMARY KEY (id);


--
-- Name: master_brevet master_brevet_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_brevet
    ADD CONSTRAINT master_brevet_pkey PRIMARY KEY (id);


--
-- Name: master_office master_office_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_office
    ADD CONSTRAINT master_office_pkey PRIMARY KEY (id);


--
-- Name: personel personel_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personel
    ADD CONSTRAINT personel_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: brevet brevet_master_brevet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.brevet
    ADD CONSTRAINT brevet_master_brevet_id_fkey FOREIGN KEY (master_brevet_id) REFERENCES public.master_brevet(id);


--
-- Name: brevet brevet_personel_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.brevet
    ADD CONSTRAINT brevet_personel_id_fkey FOREIGN KEY (personel_id) REFERENCES public.personel(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict 2FwzdFPsO35n5qpNqYLUughss9inF38z5U9UJh5RP0K1Spy7f28o6dvNs5M30C3

