--
-- PostgreSQL database dump
--

\restrict dhNDNR1BPYbjJAtUqsC8S2XeFkWQfCoYy6LrbNhWEZBZefWBfkZbvTjc3CsVnS4

-- Dumped from database version 19.0
-- Dumped by pg_dump version 19.0

-- Started on 2026-12-16 19:27:51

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
-- TOC entry 238 (class 1259 OID 16491)
-- Name: ewidencja_czasu_pracy; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ewidencja_czasu_pracy (
    id_ewidencji integer NOT NULL,
    id_pracownika integer NOT NULL,
    data_pracy date NOT NULL,
    godzina_od time without time zone NOT NULL,
    godzina_do time without time zone NOT NULL,
    liczba_godzin numeric(4,2),
    wprowadzil_uzytkownik integer
);


ALTER TABLE public.ewidencja_czasu_pracy OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 16490)
-- Name: ewidencja_czasu_pracy_id_ewidencji_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ewidencja_czasu_pracy_id_ewidencji_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ewidencja_czasu_pracy_id_ewidencji_seq OWNER TO postgres;

--
-- TOC entry 5186 (class 0 OID 0)
-- Dependencies: 237
-- Name: ewidencja_czasu_pracy_id_ewidencji_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ewidencja_czasu_pracy_id_ewidencji_seq OWNED BY public.ewidencja_czasu_pracy.id_ewidencji;


--
-- TOC entry 230 (class 1259 OID 16425)
-- Name: pracownicy; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pracownicy (
    id_pracownika integer NOT NULL,
    imie character varying(50) NOT NULL,
    nazwisko character varying(80) NOT NULL,
    pesel character(11) NOT NULL,
    id_stanowiska integer NOT NULL,
    czy_aktywny boolean DEFAULT true
);


ALTER TABLE public.pracownicy OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 16424)
-- Name: pracownicy_id_pracownika_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pracownicy_id_pracownika_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pracownicy_id_pracownika_seq OWNER TO postgres;

--
-- TOC entry 5187 (class 0 OID 0)
-- Dependencies: 229
-- Name: pracownicy_id_pracownika_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pracownicy_id_pracownika_seq OWNED BY public.pracownicy.id_pracownika;


--
-- TOC entry 228 (class 1259 OID 16414)
-- Name: role; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.role (
    id_roli integer NOT NULL,
    nazwa character varying(50) NOT NULL
);


ALTER TABLE public.role OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 16413)
-- Name: role_id_roli_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.role_id_roli_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.role_id_roli_seq OWNER TO postgres;

--
-- TOC entry 5188 (class 0 OID 0)
-- Dependencies: 227
-- Name: role_id_roli_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.role_id_roli_seq OWNED BY public.role.id_roli;


--
-- TOC entry 226 (class 1259 OID 16403)
-- Name: stanowiska; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.stanowiska (
    id_stanowiska integer NOT NULL,
    nazwa character varying(100) NOT NULL
);


ALTER TABLE public.stanowiska OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16402)
-- Name: stanowiska_id_stanowiska_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.stanowiska_id_stanowiska_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.stanowiska_id_stanowiska_seq OWNER TO postgres;

--
-- TOC entry 5189 (class 0 OID 0)
-- Dependencies: 225
-- Name: stanowiska_id_stanowiska_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.stanowiska_id_stanowiska_seq OWNED BY public.stanowiska.id_stanowiska;


--
-- TOC entry 234 (class 1259 OID 16471)
-- Name: typy_urlopow; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.typy_urlopow (
    id_typu_urlopu integer NOT NULL,
    nazwa character varying(100) NOT NULL
);


ALTER TABLE public.typy_urlopow OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 16470)
-- Name: typy_urlopow_id_typu_urlopu_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.typy_urlopow_id_typu_urlopu_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.typy_urlopow_id_typu_urlopu_seq OWNER TO postgres;

--
-- TOC entry 5190 (class 0 OID 0)
-- Dependencies: 233
-- Name: typy_urlopow_id_typu_urlopu_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.typy_urlopow_id_typu_urlopu_seq OWNED BY public.typy_urlopow.id_typu_urlopu;


--
-- TOC entry 236 (class 1259 OID 16482)
-- Name: typy_zwolnien; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.typy_zwolnien (
    id_typu_zwolnienia integer NOT NULL,
    kod_zwolnienia character varying(20) NOT NULL,
    opis character varying(255)
);


ALTER TABLE public.typy_zwolnien OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 16481)
-- Name: typy_zwolnien_id_typu_zwolnienia_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.typy_zwolnien_id_typu_zwolnienia_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.typy_zwolnien_id_typu_zwolnienia_seq OWNER TO postgres;

--
-- TOC entry 5191 (class 0 OID 0)
-- Dependencies: 235
-- Name: typy_zwolnien_id_typu_zwolnienia_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.typy_zwolnien_id_typu_zwolnienia_seq OWNED BY public.typy_zwolnien.id_typu_zwolnienia;


--
-- TOC entry 240 (class 1259 OID 16513)
-- Name: urlopy; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.urlopy (
    id_urlopu integer NOT NULL,
    id_pracownika integer NOT NULL,
    id_typu_urlopu integer NOT NULL,
    data_od date NOT NULL,
    data_do date NOT NULL,
    liczba_dni_roboczych integer NOT NULL,
    czy_zalegly boolean DEFAULT false,
    uwagi text,
    wprowadzil_uzytkownik integer
);


ALTER TABLE public.urlopy OWNER TO postgres;

--
-- TOC entry 239 (class 1259 OID 16512)
-- Name: urlopy_id_urlopu_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.urlopy_id_urlopu_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.urlopy_id_urlopu_seq OWNER TO postgres;

--
-- TOC entry 5192 (class 0 OID 0)
-- Dependencies: 239
-- Name: urlopy_id_urlopu_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.urlopy_id_urlopu_seq OWNED BY public.urlopy.id_urlopu;


--
-- TOC entry 232 (class 1259 OID 16445)
-- Name: uzytkownicy; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.uzytkownicy (
    id_uzytkownika integer NOT NULL,
    login character varying(50) NOT NULL,
    haslo_hash character varying(255) NOT NULL,
    id_roli integer NOT NULL,
    id_pracownika integer,
    czy_aktywne boolean DEFAULT true
);


ALTER TABLE public.uzytkownicy OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 16444)
-- Name: uzytkownicy_id_uzytkownika_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.uzytkownicy_id_uzytkownika_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.uzytkownicy_id_uzytkownika_seq OWNER TO postgres;

--
-- TOC entry 5193 (class 0 OID 0)
-- Dependencies: 231
-- Name: uzytkownicy_id_uzytkownika_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.uzytkownicy_id_uzytkownika_seq OWNED BY public.uzytkownicy.id_uzytkownika;


--
-- TOC entry 244 (class 1259 OID 16574)
-- Name: zastepstwa; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.zastepstwa (
    id_zastepstwa integer NOT NULL,
    id_pracownika_nieobecnego integer NOT NULL,
    id_pracownika_zastepujacego integer NOT NULL,
    id_urlopu integer,
    id_zwolnienia integer,
    data_od date NOT NULL,
    data_do date NOT NULL,
    uwagi character varying(255)
);


ALTER TABLE public.zastepstwa OWNER TO postgres;

--
-- TOC entry 243 (class 1259 OID 16573)
-- Name: zastepstwa_id_zastepstwa_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.zastepstwa_id_zastepstwa_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.zastepstwa_id_zastepstwa_seq OWNER TO postgres;

--
-- TOC entry 5194 (class 0 OID 0)
-- Dependencies: 243
-- Name: zastepstwa_id_zastepstwa_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.zastepstwa_id_zastepstwa_seq OWNED BY public.zastepstwa.id_zastepstwa;


--
-- TOC entry 242 (class 1259 OID 16544)
-- Name: zwolnienia_lekarskie; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.zwolnienia_lekarskie (
    id_zwolnienia integer NOT NULL,
    id_pracownika integer NOT NULL,
    id_typu_zwolnienia integer NOT NULL,
    numer_zwolnienia character varying(50) NOT NULL,
    data_od date NOT NULL,
    data_do date NOT NULL,
    data_dostarczenia date,
    wprowadzil_uzytkownik integer
);


ALTER TABLE public.zwolnienia_lekarskie OWNER TO postgres;

--
-- TOC entry 241 (class 1259 OID 16543)
-- Name: zwolnienia_lekarskie_id_zwolnienia_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.zwolnienia_lekarskie_id_zwolnienia_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.zwolnienia_lekarskie_id_zwolnienia_seq OWNER TO postgres;

--
-- TOC entry 5195 (class 0 OID 0)
-- Dependencies: 241
-- Name: zwolnienia_lekarskie_id_zwolnienia_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.zwolnienia_lekarskie_id_zwolnienia_seq OWNED BY public.zwolnienia_lekarskie.id_zwolnienia;


--
-- TOC entry 4954 (class 2604 OID 16494)
-- Name: ewidencja_czasu_pracy id_ewidencji; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ewidencja_czasu_pracy ALTER COLUMN id_ewidencji SET DEFAULT nextval('public.ewidencja_czasu_pracy_id_ewidencji_seq'::regclass);


--
-- TOC entry 4948 (class 2604 OID 16428)
-- Name: pracownicy id_pracownika; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pracownicy ALTER COLUMN id_pracownika SET DEFAULT nextval('public.pracownicy_id_pracownika_seq'::regclass);


--
-- TOC entry 4947 (class 2604 OID 16417)
-- Name: role id_roli; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role ALTER COLUMN id_roli SET DEFAULT nextval('public.role_id_roli_seq'::regclass);


--
-- TOC entry 4946 (class 2604 OID 16406)
-- Name: stanowiska id_stanowiska; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stanowiska ALTER COLUMN id_stanowiska SET DEFAULT nextval('public.stanowiska_id_stanowiska_seq'::regclass);


--
-- TOC entry 4952 (class 2604 OID 16474)
-- Name: typy_urlopow id_typu_urlopu; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.typy_urlopow ALTER COLUMN id_typu_urlopu SET DEFAULT nextval('public.typy_urlopow_id_typu_urlopu_seq'::regclass);


--
-- TOC entry 4953 (class 2604 OID 16485)
-- Name: typy_zwolnien id_typu_zwolnienia; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.typy_zwolnien ALTER COLUMN id_typu_zwolnienia SET DEFAULT nextval('public.typy_zwolnien_id_typu_zwolnienia_seq'::regclass);


--
-- TOC entry 4955 (class 2604 OID 16516)
-- Name: urlopy id_urlopu; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.urlopy ALTER COLUMN id_urlopu SET DEFAULT nextval('public.urlopy_id_urlopu_seq'::regclass);


--
-- TOC entry 4950 (class 2604 OID 16448)
-- Name: uzytkownicy id_uzytkownika; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.uzytkownicy ALTER COLUMN id_uzytkownika SET DEFAULT nextval('public.uzytkownicy_id_uzytkownika_seq'::regclass);


--
-- TOC entry 4958 (class 2604 OID 16577)
-- Name: zastepstwa id_zastepstwa; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.zastepstwa ALTER COLUMN id_zastepstwa SET DEFAULT nextval('public.zastepstwa_id_zastepstwa_seq'::regclass);


--
-- TOC entry 4957 (class 2604 OID 16547)
-- Name: zwolnienia_lekarskie id_zwolnienia; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.zwolnienia_lekarskie ALTER COLUMN id_zwolnienia SET DEFAULT nextval('public.zwolnienia_lekarskie_id_zwolnienia_seq'::regclass);


--
-- TOC entry 5174 (class 0 OID 16491)
-- Dependencies: 238
-- Data for Name: ewidencja_czasu_pracy; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ewidencja_czasu_pracy (id_ewidencji, id_pracownika, data_pracy, godzina_od, godzina_do, liczba_godzin, wprowadzil_uzytkownik) FROM stdin;
1	1	2026-12-16	08:00:00	16:00:00	8.00	2
2	2	2026-12-16	07:30:00	15:30:00	8.00	2
3	5	2026-12-16	10:00:00	18:00:00	8.00	2
\.


--
-- TOC entry 5166 (class 0 OID 16425)
-- Dependencies: 230
-- Data for Name: pracownicy; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pracownicy (id_pracownika, imie, nazwisko, pesel, id_stanowiska, czy_aktywny) FROM stdin;
1	Jan	Kowalski	85041212345	1	t
2	Anna	Nowak	92082354321	2	t
3	Piotr	Wiśniewski	79110598765	3	t
4	Magdalena	Zielińska	88031523456	1	t
5	Tomasz	Kaczmarek	95071065432	4	t
6	Karolina	Wiśniewska	91012834567	5	t
\.


--
-- TOC entry 5164 (class 0 OID 16414)
-- Dependencies: 228
-- Data for Name: role; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.role (id_roli, nazwa) FROM stdin;
1	Pracownik
2	Rejestratorka
3	Kierownik
4	Administrator
\.


--
-- TOC entry 5162 (class 0 OID 16403)
-- Dependencies: 226
-- Data for Name: stanowiska; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.stanowiska (id_stanowiska, nazwa) FROM stdin;
1	Stomatolog
2	Rejestratorka
3	Kierownik poradni
4	Higienistka stomatologiczna
5	Asystentka stomatologiczna
\.


--
-- TOC entry 5170 (class 0 OID 16471)
-- Dependencies: 234
-- Data for Name: typy_urlopow; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.typy_urlopow (id_typu_urlopu, nazwa) FROM stdin;
1	Wypoczynkowy
2	Na żądanie
3	Opieka nad dzieckiem
4	Urlop macierzyński
5	Urlop okolicznościowy
6	Urlop bezpłatny
\.


--
-- TOC entry 5172 (class 0 OID 16482)
-- Dependencies: 236
-- Data for Name: typy_zwolnien; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.typy_zwolnien (id_typu_zwolnienia, kod_zwolnienia, opis) FROM stdin;
1	B	Zwolnienie w okresie ciąży
2	ZLA	Standardowe zwolnienie lekarskie
3	C	Niezdolność do pracy spowodowana nadużyciem alkoholu
4	OPIEKA	Zwolnienie z tytułu opieki nad chorym członkiem rodziny
\.


--
-- TOC entry 5176 (class 0 OID 16513)
-- Dependencies: 240
-- Data for Name: urlopy; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.urlopy (id_urlopu, id_pracownika, id_typu_urlopu, data_od, data_do, liczba_dni_roboczych, czy_zalegly, uwagi, wprowadzil_uzytkownik) FROM stdin;
1	1	1	2026-12-21	2026-12-23	3	f	Urlop świąteczny	2
2	2	3	2026-12-18	2026-12-18	1	t	Opieka zaległa	2
3	3	1	2026-12-15	2026-12-18	4	f	Urlop wypoczynkowy (bieżący)	2
4	4	2	2026-12-16	2026-12-16	1	f	Urlop na żądanie zgłoszony rano	2
5	5	1	2026-11-10	2026-11-13	4	t	Wykorzystanie zaległego urlopu	2
6	6	4	2026-12-01	2027-03-31	85	f	Urlop macierzyński	3
7	1	5	2026-10-05	2026-10-06	2	f	Urlop okolicznościowy	2
\.


--
-- TOC entry 5168 (class 0 OID 16445)
-- Dependencies: 232
-- Data for Name: uzytkownicy; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.uzytkownicy (id_uzytkownika, login, haslo_hash, id_roli, id_pracownika, czy_aktywne) FROM stdin;
1	jkowalski	hash_demo_1	1	1	t
2	anowak	hash_demo_2	2	2	t
3	pwisniewski	hash_demo_3	3	3	t
4	mzielinska	hash_demo_4	1	4	t
5	tkaczmarek	hash_demo_5	1	5	t
6	kwisniewska	hash_demo_6	1	6	t
\.


--
-- TOC entry 5180 (class 0 OID 16574)
-- Dependencies: 244
-- Data for Name: zastepstwa; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.zastepstwa (id_zastepstwa, id_pracownika_nieobecnego, id_pracownika_zastepujacego, id_urlopu, id_zwolnienia, data_od, data_do, uwagi) FROM stdin;
1	1	4	\N	1	2026-12-14	2026-12-17	Przejęcie pacjentów stomatologicznych
2	3	1	3	\N	2026-12-15	2026-12-18	Zastępstwo kierownika poradni
\.


--
-- TOC entry 5178 (class 0 OID 16544)
-- Dependencies: 242
-- Data for Name: zwolnienia_lekarskie; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.zwolnienia_lekarskie (id_zwolnienia, id_pracownika, id_typu_zwolnienia, numer_zwolnienia, data_od, data_do, data_dostarczenia, wprowadzil_uzytkownik) FROM stdin;
1	1	2	eZLA-2026-00145	2026-12-14	2026-12-17	2026-12-14	2
2	2	2	eZLA-2026-00146	2026-12-15	2026-12-19	2026-12-15	2
3	4	4	eZLA-2026-00147	2026-12-16	2026-12-18	2026-12-16	2
4	5	2	eZLA-2026-00148	2026-11-24	2026-11-28	2026-11-25	2
5	6	1	eZLA-2026-00149	2026-11-02	2026-11-30	2026-11-03	3
\.


--
-- TOC entry 5196 (class 0 OID 0)
-- Dependencies: 237
-- Name: ewidencja_czasu_pracy_id_ewidencji_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ewidencja_czasu_pracy_id_ewidencji_seq', 3, true);


--
-- TOC entry 5197 (class 0 OID 0)
-- Dependencies: 229
-- Name: pracownicy_id_pracownika_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pracownicy_id_pracownika_seq', 6, true);


--
-- TOC entry 5198 (class 0 OID 0)
-- Dependencies: 227
-- Name: role_id_roli_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.role_id_roli_seq', 4, true);


--
-- TOC entry 5199 (class 0 OID 0)
-- Dependencies: 225
-- Name: stanowiska_id_stanowiska_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.stanowiska_id_stanowiska_seq', 5, true);


--
-- TOC entry 5200 (class 0 OID 0)
-- Dependencies: 233
-- Name: typy_urlopow_id_typu_urlopu_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.typy_urlopow_id_typu_urlopu_seq', 6, true);


--
-- TOC entry 5201 (class 0 OID 0)
-- Dependencies: 235
-- Name: typy_zwolnien_id_typu_zwolnienia_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.typy_zwolnien_id_typu_zwolnienia_seq', 4, true);


--
-- TOC entry 5202 (class 0 OID 0)
-- Dependencies: 239
-- Name: urlopy_id_urlopu_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.urlopy_id_urlopu_seq', 7, true);


--
-- TOC entry 5203 (class 0 OID 0)
-- Dependencies: 231
-- Name: uzytkownicy_id_uzytkownika_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.uzytkownicy_id_uzytkownika_seq', 6, true);


--
-- TOC entry 5204 (class 0 OID 0)
-- Dependencies: 243
-- Name: zastepstwa_id_zastepstwa_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.zastepstwa_id_zastepstwa_seq', 2, true);


--
-- TOC entry 5205 (class 0 OID 0)
-- Dependencies: 241
-- Name: zwolnienia_lekarskie_id_zwolnienia_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.zwolnienia_lekarskie_id_zwolnienia_seq', 5, true);


--
-- TOC entry 4984 (class 2606 OID 16501)
-- Name: ewidencja_czasu_pracy ewidencja_czasu_pracy_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ewidencja_czasu_pracy
    ADD CONSTRAINT ewidencja_czasu_pracy_pkey PRIMARY KEY (id_ewidencji);


--
-- TOC entry 4968 (class 2606 OID 16438)
-- Name: pracownicy pracownicy_pesel_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pracownicy
    ADD CONSTRAINT pracownicy_pesel_key UNIQUE (pesel);


--
-- TOC entry 4970 (class 2606 OID 16436)
-- Name: pracownicy pracownicy_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pracownicy
    ADD CONSTRAINT pracownicy_pkey PRIMARY KEY (id_pracownika);


--
-- TOC entry 4964 (class 2606 OID 16423)
-- Name: role role_nazwa_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role
    ADD CONSTRAINT role_nazwa_key UNIQUE (nazwa);


--
-- TOC entry 4966 (class 2606 OID 16421)
-- Name: role role_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role
    ADD CONSTRAINT role_pkey PRIMARY KEY (id_roli);


--
-- TOC entry 4960 (class 2606 OID 16412)
-- Name: stanowiska stanowiska_nazwa_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stanowiska
    ADD CONSTRAINT stanowiska_nazwa_key UNIQUE (nazwa);


--
-- TOC entry 4962 (class 2606 OID 16410)
-- Name: stanowiska stanowiska_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stanowiska
    ADD CONSTRAINT stanowiska_pkey PRIMARY KEY (id_stanowiska);


--
-- TOC entry 4978 (class 2606 OID 16480)
-- Name: typy_urlopow typy_urlopow_nazwa_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.typy_urlopow
    ADD CONSTRAINT typy_urlopow_nazwa_key UNIQUE (nazwa);


--
-- TOC entry 4980 (class 2606 OID 16478)
-- Name: typy_urlopow typy_urlopow_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.typy_urlopow
    ADD CONSTRAINT typy_urlopow_pkey PRIMARY KEY (id_typu_urlopu);


--
-- TOC entry 4982 (class 2606 OID 16489)
-- Name: typy_zwolnien typy_zwolnien_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.typy_zwolnien
    ADD CONSTRAINT typy_zwolnien_pkey PRIMARY KEY (id_typu_zwolnienia);


--
-- TOC entry 4986 (class 2606 OID 16527)
-- Name: urlopy urlopy_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.urlopy
    ADD CONSTRAINT urlopy_pkey PRIMARY KEY (id_urlopu);


--
-- TOC entry 4972 (class 2606 OID 16459)
-- Name: uzytkownicy uzytkownicy_id_pracownika_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.uzytkownicy
    ADD CONSTRAINT uzytkownicy_id_pracownika_key UNIQUE (id_pracownika);


--
-- TOC entry 4974 (class 2606 OID 16457)
-- Name: uzytkownicy uzytkownicy_login_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.uzytkownicy
    ADD CONSTRAINT uzytkownicy_login_key UNIQUE (login);


--
-- TOC entry 4976 (class 2606 OID 16455)
-- Name: uzytkownicy uzytkownicy_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.uzytkownicy
    ADD CONSTRAINT uzytkownicy_pkey PRIMARY KEY (id_uzytkownika);


--
-- TOC entry 4992 (class 2606 OID 16584)
-- Name: zastepstwa zastepstwa_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.zastepstwa
    ADD CONSTRAINT zastepstwa_pkey PRIMARY KEY (id_zastepstwa);


--
-- TOC entry 4988 (class 2606 OID 16557)
-- Name: zwolnienia_lekarskie zwolnienia_lekarskie_numer_zwolnienia_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.zwolnienia_lekarskie
    ADD CONSTRAINT zwolnienia_lekarskie_numer_zwolnienia_key UNIQUE (numer_zwolnienia);


--
-- TOC entry 4990 (class 2606 OID 16555)
-- Name: zwolnienia_lekarskie zwolnienia_lekarskie_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.zwolnienia_lekarskie
    ADD CONSTRAINT zwolnienia_lekarskie_pkey PRIMARY KEY (id_zwolnienia);


--
-- TOC entry 4996 (class 2606 OID 16502)
-- Name: ewidencja_czasu_pracy ewidencja_czasu_pracy_id_pracownika_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ewidencja_czasu_pracy
    ADD CONSTRAINT ewidencja_czasu_pracy_id_pracownika_fkey FOREIGN KEY (id_pracownika) REFERENCES public.pracownicy(id_pracownika);


--
-- TOC entry 4997 (class 2606 OID 16507)
-- Name: ewidencja_czasu_pracy ewidencja_czasu_pracy_wprowadzil_uzytkownik_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ewidencja_czasu_pracy
    ADD CONSTRAINT ewidencja_czasu_pracy_wprowadzil_uzytkownik_fkey FOREIGN KEY (wprowadzil_uzytkownik) REFERENCES public.uzytkownicy(id_uzytkownika);


--
-- TOC entry 4993 (class 2606 OID 16439)
-- Name: pracownicy pracownicy_id_stanowiska_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pracownicy
    ADD CONSTRAINT pracownicy_id_stanowiska_fkey FOREIGN KEY (id_stanowiska) REFERENCES public.stanowiska(id_stanowiska);


--
-- TOC entry 4998 (class 2606 OID 16528)
-- Name: urlopy urlopy_id_pracownika_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.urlopy
    ADD CONSTRAINT urlopy_id_pracownika_fkey FOREIGN KEY (id_pracownika) REFERENCES public.pracownicy(id_pracownika);


--
-- TOC entry 4999 (class 2606 OID 16533)
-- Name: urlopy urlopy_id_typu_urlopu_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.urlopy
    ADD CONSTRAINT urlopy_id_typu_urlopu_fkey FOREIGN KEY (id_typu_urlopu) REFERENCES public.typy_urlopow(id_typu_urlopu);


--
-- TOC entry 5000 (class 2606 OID 16538)
-- Name: urlopy urlopy_wprowadzil_uzytkownik_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.urlopy
    ADD CONSTRAINT urlopy_wprowadzil_uzytkownik_fkey FOREIGN KEY (wprowadzil_uzytkownik) REFERENCES public.uzytkownicy(id_uzytkownika);


--
-- TOC entry 4994 (class 2606 OID 16465)
-- Name: uzytkownicy uzytkownicy_id_pracownika_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.uzytkownicy
    ADD CONSTRAINT uzytkownicy_id_pracownika_fkey FOREIGN KEY (id_pracownika) REFERENCES public.pracownicy(id_pracownika);


--
-- TOC entry 4995 (class 2606 OID 16460)
-- Name: uzytkownicy uzytkownicy_id_roli_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.uzytkownicy
    ADD CONSTRAINT uzytkownicy_id_roli_fkey FOREIGN KEY (id_roli) REFERENCES public.role(id_roli);


--
-- TOC entry 5004 (class 2606 OID 16585)
-- Name: zastepstwa zastepstwa_id_pracownika_nieobecnego_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.zastepstwa
    ADD CONSTRAINT zastepstwa_id_pracownika_nieobecnego_fkey FOREIGN KEY (id_pracownika_nieobecnego) REFERENCES public.pracownicy(id_pracownika);


--
-- TOC entry 5005 (class 2606 OID 16590)
-- Name: zastepstwa zastepstwa_id_pracownika_zastepujacego_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.zastepstwa
    ADD CONSTRAINT zastepstwa_id_pracownika_zastepujacego_fkey FOREIGN KEY (id_pracownika_zastepujacego) REFERENCES public.pracownicy(id_pracownika);


--
-- TOC entry 5006 (class 2606 OID 16595)
-- Name: zastepstwa zastepstwa_id_urlopu_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.zastepstwa
    ADD CONSTRAINT zastepstwa_id_urlopu_fkey FOREIGN KEY (id_urlopu) REFERENCES public.urlopy(id_urlopu);


--
-- TOC entry 5007 (class 2606 OID 16600)
-- Name: zastepstwa zastepstwa_id_zwolnienia_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.zastepstwa
    ADD CONSTRAINT zastepstwa_id_zwolnienia_fkey FOREIGN KEY (id_zwolnienia) REFERENCES public.zwolnienia_lekarskie(id_zwolnienia);


--
-- TOC entry 5001 (class 2606 OID 16558)
-- Name: zwolnienia_lekarskie zwolnienia_lekarskie_id_pracownika_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.zwolnienia_lekarskie
    ADD CONSTRAINT zwolnienia_lekarskie_id_pracownika_fkey FOREIGN KEY (id_pracownika) REFERENCES public.pracownicy(id_pracownika);


--
-- TOC entry 5002 (class 2606 OID 16563)
-- Name: zwolnienia_lekarskie zwolnienia_lekarskie_id_typu_zwolnienia_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.zwolnienia_lekarskie
    ADD CONSTRAINT zwolnienia_lekarskie_id_typu_zwolnienia_fkey FOREIGN KEY (id_typu_zwolnienia) REFERENCES public.typy_zwolnien(id_typu_zwolnienia);


--
-- TOC entry 5003 (class 2606 OID 16568)
-- Name: zwolnienia_lekarskie zwolnienia_lekarskie_wprowadzil_uzytkownik_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.zwolnienia_lekarskie
    ADD CONSTRAINT zwolnienia_lekarskie_wprowadzil_uzytkownik_fkey FOREIGN KEY (wprowadzil_uzytkownik) REFERENCES public.uzytkownicy(id_uzytkownika);


-- Completed on 2026-12-16 19:27:51

--
-- PostgreSQL database dump complete
--

\unrestrict dhNDNR1BPYbjJAtUqsC8S2XeFkWQfCoYy6LrbNhWEZBZefWBfkZbvTjc3CsVnS4

