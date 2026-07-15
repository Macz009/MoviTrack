--
-- PostgreSQL database dump
--

\restrict K47hyZH0UkXkqBRqwjL7PZkFDkegt0HiQ0t2Qiq7ZSz9vlO33ZcG1RK6ACcWM9R

-- Dumped from database version 17.9
-- Dumped by pg_dump version 17.9

-- Started on 2026-07-15 00:48:37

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
-- TOC entry 218 (class 1259 OID 16473)
-- Name: cliente; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cliente (
    id_cliente integer NOT NULL,
    nombre character varying(100),
    correo character varying(100),
    telefono character varying(20),
    estado character varying(20)
);


ALTER TABLE public.cliente OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16472)
-- Name: cliente_id_cliente_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cliente_id_cliente_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cliente_id_cliente_seq OWNER TO postgres;

--
-- TOC entry 4936 (class 0 OID 0)
-- Dependencies: 217
-- Name: cliente_id_cliente_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cliente_id_cliente_seq OWNED BY public.cliente.id_cliente;


--
-- TOC entry 220 (class 1259 OID 16480)
-- Name: pedido; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pedido (
    id_pedido integer NOT NULL,
    cliente character varying(100) NOT NULL,
    direccion_entrega character varying(200) NOT NULL,
    producto character varying(100) NOT NULL,
    lote character varying(50) NOT NULL,
    temperatura_min numeric(5,2),
    temperatura_max numeric(5,2),
    conductor character varying(100),
    estado character varying(30) DEFAULT 'En progreso'::character varying,
    fecha_registro timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    id_repartidor integer
);


ALTER TABLE public.pedido OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16479)
-- Name: pedido_id_pedido_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pedido_id_pedido_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pedido_id_pedido_seq OWNER TO postgres;

--
-- TOC entry 4937 (class 0 OID 0)
-- Dependencies: 219
-- Name: pedido_id_pedido_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pedido_id_pedido_seq OWNED BY public.pedido.id_pedido;


--
-- TOC entry 224 (class 1259 OID 16500)
-- Name: repartidores; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.repartidores (
    id_repartidor integer NOT NULL,
    dni character varying(8) NOT NULL,
    nombres character varying(100) NOT NULL,
    licencia character varying(20) NOT NULL,
    telefono character varying(15),
    unidad character varying(20),
    estado character varying(20) DEFAULT 'Disponible'::character varying NOT NULL,
    ultima_actualizacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.repartidores OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16499)
-- Name: repartidores_id_repartidor_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.repartidores_id_repartidor_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.repartidores_id_repartidor_seq OWNER TO postgres;

--
-- TOC entry 4938 (class 0 OID 0)
-- Dependencies: 223
-- Name: repartidores_id_repartidor_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.repartidores_id_repartidor_seq OWNED BY public.repartidores.id_repartidor;


--
-- TOC entry 222 (class 1259 OID 16491)
-- Name: usuario; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuario (
    id_usuario integer NOT NULL,
    correo character varying(100) NOT NULL,
    clave character varying(100) NOT NULL,
    nombre character varying(100),
    rol character varying(50)
);


ALTER TABLE public.usuario OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16490)
-- Name: usuario_id_usuario_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuario_id_usuario_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuario_id_usuario_seq OWNER TO postgres;

--
-- TOC entry 4939 (class 0 OID 0)
-- Dependencies: 221
-- Name: usuario_id_usuario_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuario_id_usuario_seq OWNED BY public.usuario.id_usuario;


--
-- TOC entry 4757 (class 2604 OID 16476)
-- Name: cliente id_cliente; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cliente ALTER COLUMN id_cliente SET DEFAULT nextval('public.cliente_id_cliente_seq'::regclass);


--
-- TOC entry 4758 (class 2604 OID 16483)
-- Name: pedido id_pedido; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pedido ALTER COLUMN id_pedido SET DEFAULT nextval('public.pedido_id_pedido_seq'::regclass);


--
-- TOC entry 4762 (class 2604 OID 16503)
-- Name: repartidores id_repartidor; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.repartidores ALTER COLUMN id_repartidor SET DEFAULT nextval('public.repartidores_id_repartidor_seq'::regclass);


--
-- TOC entry 4761 (class 2604 OID 16494)
-- Name: usuario id_usuario; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario ALTER COLUMN id_usuario SET DEFAULT nextval('public.usuario_id_usuario_seq'::regclass);


--
-- TOC entry 4924 (class 0 OID 16473)
-- Dependencies: 218
-- Data for Name: cliente; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cliente (id_cliente, nombre, correo, telefono, estado) FROM stdin;
13	Clínica San Gabriela	miguel.contreras@citen.edu.pe	948918902	Activo
17	Miguel Contreras	acuario009@hotmail.com	948918902	Activo
18	Pedro	acuario009@hotmail.com	948918902	Activo
20	Miguel Contreras Zevallos	acuario009@hotmail.com	948918902	Activo
3	Botica San Miguel	botica@sanmiguel.com	948918902	Activo
\.


--
-- TOC entry 4926 (class 0 OID 16480)
-- Dependencies: 220
-- Data for Name: pedido; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pedido (id_pedido, cliente, direccion_entrega, producto, lote, temperatura_min, temperatura_max, conductor, estado, fecha_registro, id_repartidor) FROM stdin;
27	Hospital Central	Jr. Los Cedros 120, Lima	Insulina Glargina	L-8840Y	5.00	12.00	ZAIDA MARISELA 	Completado	2026-07-12 18:22:00.844022	5
15	Clínica San Gabriel	Av. Salud 450, Lima	Vacuna V-19 Bivalente	L-99824X	2.00	8.00	Raul	Completado	2026-06-09 23:12:55.266484	\N
26	Hospital Central	Jr. Los Cedros 120, Lima	Insulina Glargina	L-8840Y	5.00	12.00	ZAIDA MARISELA 	Cancelado	2026-07-12 18:03:57.406455	5
32	Hospital Central	Jr. Los Cedros 120, Lima	Insulina Glargina	L-8840Y	5.00	12.00	ZAIDA MARISELA 	En progreso	2026-07-12 21:11:01.374666	5
18	Botica San Miguel	Jr. Los Cedros 120, Lima	Insulina Glargina	L-8840Y	2.00	8.00	Pedro Luis	Incidencia	2026-06-09 23:12:55.266484	\N
20	Hospital Central	GALVEZ CHIPOCO 340	Vacuna V-19	L-1001	5.00	12.00	Pedro	Incidencia	2026-06-10 12:56:43.981588	\N
13	Clínica San Gabriel	Av. Salud 450, Lima	Vacuna V-19 Bivalente	L-99824X	2.00	8.00	Andrew Parker	Completado	2026-06-09 23:12:55.266484	\N
6	Botica San Miguel	Jr. Los Cedros 120, Lima	Insulina Glargina	L-8840Y	2.00	8.00	Tom Rivera	Cancelado	2026-06-09 23:12:55.266484	3
12	Botica San Miguel	Jr. Los Cedros 120, Lima	Insulina Glargina	L-8840Y	2.00	8.00	Samantha Lee	Completado	2026-06-09 23:12:55.266484	2
28	Hospital Central	Jr. Los Cedros 120, Lima	Insulina Glargina	L-8840Y	5.00	12.00	ZAIDA MARISELA 	Completado	2026-07-12 18:22:55.076658	5
11	Clínica San Gabriel	Av. Salud 450, Lima	Vacuna V-19 Bivalente	L-99824X	2.00	8.00	Andres Perez	Completado	2026-06-09 23:12:55.266484	1
29	Hospital Central	Jr. Los Cedros 120, Lima	Insulina Glargina	L-8840Y	5.00	12.00	Samantha Lopez	Completado	2026-07-12 18:30:31.98829	2
30	Botica San Miguel	Jr. Los Cedros 120, Lima	Vacuna V-19 Bivalente	L-99824X	5.00	12.00	ZAIDA MARISELA 	Completado	2026-07-12 19:00:52.92329	5
31	Botica San Miguel	Jr. Los Cedros 120, Lima	Vacuna V-19 Bivalente	L-99824X	5.00	12.00	Tom Rivera	Completado	2026-07-12 19:47:31.813877	3
33	Hospital Central	GALVEZ CHIPOCO 340	Vacuna V-19	L-99824X	5.00	12.00	Samantha Lopez	Completado	2026-07-12 21:39:06.565332	2
25	Botica San Miguel	GALVEZ CHIPOCO 340	Vacuna V-19	L-1001	2.00	10.00	Andres Perez	Completado	2026-07-12 17:58:21.645779	1
34	Hospital Central	Jr. Los Cedros 120, Lima	Insulina Glargina	L-1001	0.00	10.00	Andres Perez	En progreso	2026-07-13 00:15:07.248105	1
\.


--
-- TOC entry 4930 (class 0 OID 16500)
-- Dependencies: 224
-- Data for Name: repartidores; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.repartidores (id_repartidor, dni, nombres, licencia, telefono, unidad, estado, ultima_actualizacion) FROM stdin;
5	06602022	ZAIDA MARISELA 	A-II	948918902	AVR-231	En ruta	2026-07-12 21:11:01.422925
3	76321458	Tom Rivera	A-IIIc	985421376	UNI-310	Disponible	2026-07-12 21:20:08.331667
2	75236984	Samantha Lopez	A-IIa	986542310	UNI-118	Disponible	2026-07-12 22:02:26.677406
1	74125896	Andres Perez	A-IIb	987654321	UNI-204	En ruta	2026-07-13 00:15:07.291757
\.


--
-- TOC entry 4928 (class 0 OID 16491)
-- Dependencies: 222
-- Data for Name: usuario; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuario (id_usuario, correo, clave, nombre, rol) FROM stdin;
1	admin@movitrack.com	123456	Administrador	ADMIN
\.


--
-- TOC entry 4940 (class 0 OID 0)
-- Dependencies: 217
-- Name: cliente_id_cliente_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cliente_id_cliente_seq', 20, true);


--
-- TOC entry 4941 (class 0 OID 0)
-- Dependencies: 219
-- Name: pedido_id_pedido_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pedido_id_pedido_seq', 34, true);


--
-- TOC entry 4942 (class 0 OID 0)
-- Dependencies: 223
-- Name: repartidores_id_repartidor_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.repartidores_id_repartidor_seq', 5, true);


--
-- TOC entry 4943 (class 0 OID 0)
-- Dependencies: 221
-- Name: usuario_id_usuario_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuario_id_usuario_seq', 1, true);


--
-- TOC entry 4766 (class 2606 OID 16478)
-- Name: cliente cliente_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cliente
    ADD CONSTRAINT cliente_pkey PRIMARY KEY (id_cliente);


--
-- TOC entry 4768 (class 2606 OID 16489)
-- Name: pedido pedido_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pedido
    ADD CONSTRAINT pedido_pkey PRIMARY KEY (id_pedido);


--
-- TOC entry 4774 (class 2606 OID 16509)
-- Name: repartidores repartidores_dni_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.repartidores
    ADD CONSTRAINT repartidores_dni_key UNIQUE (dni);


--
-- TOC entry 4776 (class 2606 OID 16507)
-- Name: repartidores repartidores_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.repartidores
    ADD CONSTRAINT repartidores_pkey PRIMARY KEY (id_repartidor);


--
-- TOC entry 4770 (class 2606 OID 16498)
-- Name: usuario usuario_correo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_correo_key UNIQUE (correo);


--
-- TOC entry 4772 (class 2606 OID 16496)
-- Name: usuario usuario_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_pkey PRIMARY KEY (id_usuario);


--
-- TOC entry 4777 (class 2606 OID 16510)
-- Name: pedido fk_pedido_repartidor; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pedido
    ADD CONSTRAINT fk_pedido_repartidor FOREIGN KEY (id_repartidor) REFERENCES public.repartidores(id_repartidor) ON UPDATE CASCADE ON DELETE SET NULL;


-- Completed on 2026-07-15 00:48:38

--
-- PostgreSQL database dump complete
--

\unrestrict K47hyZH0UkXkqBRqwjL7PZkFDkegt0HiQ0t2Qiq7ZSz9vlO33ZcG1RK6ACcWM9R

