--
-- PostgreSQL database dump
--

\restrict h8sxf6GjjkzOSth9KVqBzttXW2n3bL31edFMHpk0yT4sFdzqp88ZJETaPtwE771

-- Dumped from database version 16.8 (Debian 16.8-1.pgdg120+1)
-- Dumped by pg_dump version 18.0

-- Started on 2026-02-22 01:57:32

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
-- TOC entry 216 (class 1259 OID 34821)
-- Name: absences; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.absences (
    id integer NOT NULL,
    collaborator character varying(255) NOT NULL,
    department character varying(255),
    type character varying(50) NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    reason text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone,
    source character varying(50) DEFAULT 'app'::character varying,
    user_id integer,
    start_time time without time zone DEFAULT '00:00:00'::time without time zone,
    end_time time without time zone DEFAULT '23:59:59'::time without time zone,
    is_full_day boolean DEFAULT true
);


ALTER TABLE public.absences OWNER TO postgres;

--
-- TOC entry 215 (class 1259 OID 34820)
-- Name: absences_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.absences_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.absences_id_seq OWNER TO postgres;

--
-- TOC entry 3392 (class 0 OID 0)
-- Dependencies: 215
-- Name: absences_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.absences_id_seq OWNED BY public.absences.id;


--
-- TOC entry 218 (class 1259 OID 34832)
-- Name: roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.roles (
    id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.roles OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 34831)
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.roles_id_seq OWNER TO postgres;

--
-- TOC entry 3393 (class 0 OID 0)
-- Dependencies: 217
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- TOC entry 220 (class 1259 OID 34844)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username character varying(100) NOT NULL,
    email character varying(255) NOT NULL,
    password character varying(255) NOT NULL,
    fullname character varying(255),
    department character varying(100),
    role_id integer,
    last_login timestamp without time zone,
    active boolean DEFAULT true,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 34843)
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
-- TOC entry 3394 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 3213 (class 2604 OID 34824)
-- Name: absences id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.absences ALTER COLUMN id SET DEFAULT nextval('public.absences_id_seq'::regclass);


--
-- TOC entry 3219 (class 2604 OID 34835)
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- TOC entry 3221 (class 2604 OID 34847)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 3382 (class 0 OID 34821)
-- Dependencies: 216
-- Data for Name: absences; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.absences VALUES (42, 'ANA JULIA CRISTIANO', 'Atendimento', 'vacation', '2025-06-30', '2025-07-28', 'Férias


', '2025-04-23 11:44:53.283505', '2025-04-23 11:46:21.927584', 'app', 3, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (43, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'vacation', '2025-09-01', '2025-09-14', 'Férias', '2025-04-23 13:36:37.920078', NULL, 'app', 19, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (44, 'ANA LUIZA MORETI DOS SANTOS', 'Administrativo', 'sick', '2025-04-25', '2025-04-25', 'médico', '2025-04-23 18:26:08.012725', NULL, 'app', 5, '16:30:00', '18:00:00', false);
INSERT INTO public.absences VALUES (45, 'JESSICA SAYURI KAZUMA', 'Criação', 'sick', '2025-04-24', '2025-04-24', 'Horário marcado médico', '2025-04-24 11:31:29.683161', NULL, 'app', 17, '15:20:00', '18:00:00', false);
INSERT INTO public.absences VALUES (46, 'FERNANDO PASINI', 'Comercial', 'sick', '2025-04-28', '2025-04-28', 'Médico', '2025-04-24 14:17:30.558181', NULL, 'app', 12, '09:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (47, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'vacation', '2025-04-28', '2025-04-30', 'Férias', '2025-04-24 14:38:39.571876', NULL, 'app', 19, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (48, 'WAGNER FLORA', 'Atendimento', 'vacation', '2025-05-01', '2025-05-11', 'Férias', '2025-04-28 17:44:20.047902', NULL, 'app', 30, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (49, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'vacation', '2025-07-29', '2025-08-12', 'FÉRIAS', '2025-04-28 17:45:00.819319', NULL, 'app', 26, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (50, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'external', '2025-04-29', '2025-04-29', 'VISITAS LOCAÇÕES VISCARDI
', '2025-04-28 17:45:49.513351', NULL, 'app', 7, '09:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (51, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-04-29', '2025-04-29', 'VISITAS LOCAÇÕES VISCARDI', '2025-04-28 18:48:27.112493', NULL, 'app', 11, '09:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (34, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-04-24', '2025-04-24', 'Gravação Viscardi ', '2025-04-14 19:51:06.647089', '2025-04-28 18:48:47.442932', 'app', 11, '09:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (52, 'FERNANDO PASINI', 'Comercial', 'sick', '2025-04-29', '2025-04-29', 'Exames médicos ', '2025-04-29 14:24:46.566306', NULL, 'app', 12, '15:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (53, 'Karina Satomi Nakamura', 'Criação', 'personal', '2025-05-09', '2025-05-09', 'Off aniversário ', '2025-05-05 19:02:54.502845', NULL, 'app', 32, '13:20:00', '17:00:00', false);
INSERT INTO public.absences VALUES (26, 'LUCAS ANTONIO BONFIM BELEM', 'Coordenação', 'personal', '2025-04-14', '2025-04-14', 'Viagem', '2025-04-11 20:35:37.391015', NULL, 'app', 9, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (27, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'sick', '2025-04-15', '2025-04-15', 'Terei medico na terça das 16:30 as 18h', '2025-04-14 12:41:42.63881', NULL, 'app', 6, '16:30:00', '18:00:00', false);
INSERT INTO public.absences VALUES (28, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'sick', '2025-04-17', '2025-04-17', 'CONSULTA MÉDICA', '2025-04-14 13:18:11.996695', NULL, 'app', 7, '17:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (29, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'sick', '2025-04-15', '2025-04-15', 'Consulta Médica', '2025-04-14 19:36:45.299288', NULL, 'app', 11, '16:30:00', '18:00:00', false);
INSERT INTO public.absences VALUES (30, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'personal', '2025-04-17', '2025-04-17', 'Viagem ', '2025-04-14 19:41:49.613432', NULL, 'app', 11, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (32, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'personal', '2025-04-22', '2025-04-22', 'Folga Programada', '2025-04-14 19:46:45.40547', NULL, 'app', 11, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (33, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-04-16', '2025-04-16', 'Gravação MARVI ', '2025-04-14 19:50:24.725068', NULL, 'app', 11, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (35, 'ANA LUIZA MORETI DOS SANTOS', 'Administrativo', 'personal', '2025-04-24', '2025-04-24', 'Off aniversário', '2025-04-16 12:47:28.559663', NULL, 'app', 5, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (36, 'NADIA DORETO DE ANDRADE', 'Atendimento', 'personal', '2025-04-17', '2025-04-17', 'VIAGEM PESSOAL', '2025-04-16 13:31:14.59719', NULL, 'app', 25, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (37, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'external', '2025-04-24', '2025-04-24', 'CAPTAÇÃO VISCARDI', '2025-04-16 13:38:38.908547', NULL, 'app', 7, '14:00:00', '17:00:00', false);
INSERT INTO public.absences VALUES (38, 'VINICIUS HENRIQUE GALLARDO SILVA', 'Criação', 'personal', '2025-05-06', '2000-05-08', 'Compromisso pessoal', '2025-04-16 13:54:17.490145', NULL, 'app', 29, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (39, 'VINICIUS HENRIQUE GALLARDO SILVA', 'Criação', 'sick', '2025-04-23', '2025-04-23', 'Consulta médica', '2025-04-22 14:08:53.392465', NULL, 'app', 29, '17:30:00', '18:00:00', false);
INSERT INTO public.absences VALUES (41, 'VINICIUS HENRIQUE GALLARDO SILVA', 'Criação', 'personal', '2025-05-06', '2025-05-07', 'Viagem', '2025-04-22 14:10:35.940105', NULL, 'app', 29, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (55, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'external', '2025-05-06', '2025-05-06', 'CAPTAÇÃO SR EQUIPAMENTOS', '2025-05-06 11:35:13.491324', NULL, 'app', 7, '14:30:00', '16:30:00', false);
INSERT INTO public.absences VALUES (58, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-05-12', '2025-05-12', 'dentista, tirar o aparelho!!!!!!!!! :D', '2025-05-07 13:47:29.869912', NULL, 'app', 19, '09:00:00', '09:30:00', false);
INSERT INTO public.absences VALUES (59, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-05-15', '2025-05-15', 'Consulta médica', '2025-05-07 13:48:33.621774', NULL, 'app', 19, '09:00:00', '10:30:00', false);
INSERT INTO public.absences VALUES (61, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'external', '2025-05-08', '2025-05-08', 'Reunião externa na Carraro', '2025-05-07 15:06:23.700133', NULL, 'app', 6, '14:00:00', '15:00:00', false);
INSERT INTO public.absences VALUES (63, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-05-09', '2025-05-09', 'Consulta médica', '2025-05-07 17:43:00.152963', NULL, 'app', 19, '10:00:00', '11:30:00', false);
INSERT INTO public.absences VALUES (64, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'personal', '2025-05-13', '2025-05-13', 'Estenderei meu almoço por motivos pessoais', '2025-05-07 18:28:28.382595', NULL, 'app', 6, '13:00:00', '15:00:00', false);
INSERT INTO public.absences VALUES (65, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'sick', '2025-05-15', '2025-05-15', 'tenho consulta medica', '2025-05-07 18:28:54.941078', NULL, 'app', 6, '16:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (66, 'FERNANDO PASINI', 'Comercial', 'sick', '2025-05-08', '2025-05-08', 'Tenho duas consultas médicas, uma as 13h30 no psiquiatra e outra as 15h20 no cardiologista', '2025-05-08 12:44:27.92032', NULL, 'app', 12, '13:30:00', '16:30:00', false);
INSERT INTO public.absences VALUES (67, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'external', '2025-05-08', '2025-05-08', 'REUNIÃO SESCAP ', '2025-05-08 14:39:41.684762', NULL, 'app', 7, '09:00:00', '10:30:00', false);
INSERT INTO public.absences VALUES (68, 'ANA LUIZA MORETI DOS SANTOS', 'Administrativo', 'sick', '2025-05-21', '2025-05-21', 'Médico', '2025-05-09 17:13:42.863874', NULL, 'app', 5, '16:30:00', '18:00:00', false);
INSERT INTO public.absences VALUES (69, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'sick', '2025-05-14', '2025-05-14', 'CONSULTA MÉDICA
', '2025-05-12 16:44:02.563544', NULL, 'app', 7, '09:00:00', '10:30:00', false);
INSERT INTO public.absences VALUES (70, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'personal', '2025-05-20', '2025-05-20', 'FOLGA PESSOAL', '2025-05-12 18:38:40.112462', NULL, 'app', 7, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (71, 'ANA LUIZA MORETI DOS SANTOS', 'Administrativo', 'sick', '2025-05-14', '2025-05-04', 'Consulta médica', '2025-05-13 12:19:23.201576', NULL, 'app', 5, '16:30:00', '18:00:00', false);
INSERT INTO public.absences VALUES (72, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-05-13', '2025-05-13', 'Gravações do VT do Viscardi.', '2025-05-13 13:20:25.406133', NULL, 'app', 11, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (73, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-05-14', '2025-05-14', 'Gravações do VT do Viscardi.', '2025-05-13 13:21:33.26837', NULL, 'app', 11, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (74, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-05-15', '2025-05-15', 'Gravações do VT do Viscardi.', '2025-05-13 13:22:18.100094', NULL, 'app', 11, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (75, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-05-16', '2025-05-16', 'Reunião SESCAP.', '2025-05-13 13:23:07.973107', NULL, 'app', 11, '10:00:00', '11:30:00', false);
INSERT INTO public.absences VALUES (76, 'WAGNER FLORA', 'Atendimento', 'external', '2025-05-13', '2025-05-13', 'GRAVAÇÃO VISCARDI ', '2025-05-13 14:05:31.445998', NULL, 'app', 30, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (77, 'WAGNER FLORA', 'Atendimento', 'external', '2025-05-14', '2025-05-14', 'GRAVAÇÃO VISCARDI', '2025-05-13 14:05:58.749988', NULL, 'app', 30, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (78, 'WAGNER FLORA', 'Atendimento', 'external', '2025-05-15', '2025-05-15', 'GRAVAAÇÃO VISCARDI', '2025-05-13 14:06:13.71698', NULL, 'app', 30, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (79, 'ANA LUIZA MORETI DOS SANTOS', 'Administrativo', 'sick', '2025-05-14', '2025-05-14', 'Consulta', '2025-05-14 12:46:41.083011', NULL, 'app', 5, '16:30:00', '18:00:00', false);
INSERT INTO public.absences VALUES (80, 'FERNANDO PASINI', 'Comercial', 'external', '2025-05-14', '2025-05-14', 'Reunião de relacionamento com Samuel Sr Ramirez', '2025-05-14 14:29:09.221564', NULL, 'app', 12, '14:00:00', '15:30:00', false);
INSERT INTO public.absences VALUES (81, 'FERNANDO PASINI', 'Comercial', 'external', '2025-05-16', '2025-05-16', 'Reunião de relacionamento com Karina!', '2025-05-16 13:43:43.972222', NULL, 'app', 12, '14:00:00', '15:00:00', false);
INSERT INTO public.absences VALUES (82, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-05-21', '2025-05-21', 'exames médicos', '2025-05-16 14:48:32.683276', NULL, 'app', 19, '09:00:00', '11:30:00', false);
INSERT INTO public.absences VALUES (83, 'ANA JULIA CRISTIANO', 'Atendimento', 'external', '2025-05-19', '2025-05-19', 'Captação externa', '2025-05-19 12:40:22.277942', '2025-05-19 19:37:18.628525', 'app', 3, '10:00:00', '16:30:00', false);
INSERT INTO public.absences VALUES (84, 'FERNANDO PASINI', 'Comercial', 'external', '2025-05-21', '2025-05-21', 'Tentativa de conato com o Rafal Shopping Quintino ', '2025-05-21 14:41:05.417918', NULL, 'app', 12, '14:30:00', '15:30:00', false);
INSERT INTO public.absences VALUES (85, 'FERNANDO PASINI', 'Comercial', 'external', '2025-05-22', '2025-05-22', 'Reunião com Shopping Cidade Jardim ', '2025-05-22 14:36:02.418792', NULL, 'app', 12, '16:00:00', '17:30:00', false);
INSERT INTO public.absences VALUES (86, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-05-27', '2025-05-27', 'Consulta médica', '2025-05-23 14:33:54.247895', NULL, 'app', 19, '09:00:00', '10:30:00', false);
INSERT INTO public.absences VALUES (87, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'personal', '2025-06-09', '2025-06-12', 'VIAGEM', '2025-05-23 20:21:32.976688', NULL, 'app', 7, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (88, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'sick', '2025-06-10', '2025-06-10', 'Consulta Médica.', '2025-05-26 12:49:45.072082', NULL, 'app', 11, '10:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (89, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'external', '2025-05-27', '2025-05-27', 'VISITA NA RIC TV', '2025-05-26 14:14:43.409344', NULL, 'app', 7, '08:30:00', '10:30:00', false);
INSERT INTO public.absences VALUES (90, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'external', '2025-05-27', '2025-05-27', 'reunião externa na RIC TV', '2025-05-26 14:19:09.348503', NULL, 'app', 6, '09:00:00', '10:30:00', false);
INSERT INTO public.absences VALUES (91, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'external', '2025-05-29', '2025-05-29', 'gravação na Carraro', '2025-05-26 14:19:34.275742', NULL, 'app', 6, '09:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (92, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'external', '2025-05-29', '2025-05-29', 'Apresentação do planejamento do Green Açaí', '2025-05-26 14:20:39.943236', NULL, 'app', 6, '16:30:00', '18:00:00', false);
INSERT INTO public.absences VALUES (93, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'external', '2025-05-30', '2025-05-30', 'Reunião na Dogh King', '2025-05-26 14:21:03.456921', NULL, 'app', 6, '14:00:00', '15:00:00', false);
INSERT INTO public.absences VALUES (94, 'ANA JULIA CRISTIANO', 'Atendimento', 'external', '2025-05-27', '2025-05-27', 'Reunião na Ric TV', '2025-05-26 14:21:15.636306', NULL, 'app', 3, '08:30:00', '10:30:00', false);
INSERT INTO public.absences VALUES (95, 'BEATRIZ CARDOSO DE SOUZA', 'Atendimento', 'external', '2025-05-27', '2025-05-27', 'visita na RIC', '2025-05-26 14:21:23.959224', NULL, 'app', 8, '08:30:00', '10:30:00', false);
INSERT INTO public.absences VALUES (96, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'external', '2025-05-27', '2025-05-27', 'Reunião na RIC TV', '2025-05-26 14:22:09.079659', '2025-05-26 14:22:27.167657', 'app', 26, '08:30:00', '10:30:00', false);
INSERT INTO public.absences VALUES (97, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'external', '2025-05-28', '2025-05-28', 'reuniao no AM', '2025-05-26 14:24:21.125184', NULL, 'app', 26, '16:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (98, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'external', '2025-05-28', '2025-05-28', 'Reunião Usina de Ideias ', '2025-05-26 14:35:20.72576', NULL, 'app', 7, '14:30:00', '16:30:00', false);
INSERT INTO public.absences VALUES (99, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-05-29', '2025-05-29', 'gravação na Carraro', '2025-05-26 15:10:29.183655', '2025-05-26 15:11:55.405319', 'app', 15, '09:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (100, 'MATEUS HENRIQUE DA ROSA', 'Redação', 'external', '2025-05-27', '2025-05-27', 'reunião externa na RIC TV', '2025-05-26 16:14:25.551094', NULL, 'app', 24, '08:30:00', '10:30:00', false);
INSERT INTO public.absences VALUES (101, 'FERNANDO PASINI', 'Comercial', 'external', '2025-05-26', '2025-05-26', 'Visita Monfer ', '2025-05-26 16:30:45.369777', NULL, 'app', 12, '14:00:00', '15:00:00', false);
INSERT INTO public.absences VALUES (102, 'FERNANDO PASINI', 'Comercial', 'external', '2025-05-27', '2025-05-27', 'Reunião Externa ', '2025-05-26 16:31:26.592576', NULL, 'app', 12, '14:00:00', '16:00:00', false);
INSERT INTO public.absences VALUES (103, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'external', '2025-05-30', '2025-05-30', 'CAPTAÇÃO VISCARDI', '2025-05-26 18:14:29.022535', NULL, 'app', 7, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (104, 'GABRIEL SILVEIRA FRANCO', 'Redação', 'external', '2025-05-27', '2025-05-27', 'Café Conecta, na RICTV', '2025-05-26 18:46:04.272132', NULL, 'app', 14, '09:00:00', '11:00:00', false);
INSERT INTO public.absences VALUES (106, 'MARINA BOTURA MATARAN', 'Revisão', 'sick', '2025-06-11', '2025-06-11', 'DENTISTA', '2025-05-27 13:16:10.8439', NULL, 'app', 23, '15:30:00', '17:00:00', false);
INSERT INTO public.absences VALUES (107, 'MARINA BOTURA MATARAN', 'Revisão', 'external', '2025-06-03', '2025-06-03', 'REUNIÃO COM POTENCIAL CLIENTE', '2025-05-27 13:20:22.677223', NULL, 'app', 23, '10:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (108, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-05-30', '2025-05-30', 'Captação Viscardi', '2025-05-27 13:50:11.815153', NULL, 'app', 15, '14:00:00', '17:30:00', false);
INSERT INTO public.absences VALUES (109, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-05-28', '2025-05-28', 'Reunião com a Usina de Ideias.', '2025-05-27 16:44:03.938273', NULL, 'app', 11, '14:30:00', '16:30:00', false);
INSERT INTO public.absences VALUES (110, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-05-30', '2025-05-30', 'consulta médica', '2025-05-29 12:42:56.25396', NULL, 'app', 19, '10:45:00', '12:00:00', false);
INSERT INTO public.absences VALUES (111, 'ANA JULIA CRISTIANO', 'Atendimento', 'sick', '2025-06-04', '2025-06-04', 'Médico', '2025-05-30 18:10:34.730078', NULL, 'app', 3, '14:00:00', '15:50:00', false);
INSERT INTO public.absences VALUES (112, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'sick', '2025-06-02', '2025-06-02', 'médico', '2025-06-02 10:45:36.306517', NULL, 'app', 6, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (113, 'ANA JULIA CRISTIANO', 'Atendimento', 'personal', '2025-06-06', '2025-06-06', 'Folga de aniversário :)', '2025-06-02 13:20:50.990712', NULL, 'app', 3, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (114, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-06-10', '2025-06-10', 'consulta médica', '2025-06-03 19:45:34.926882', NULL, 'app', 26, '08:00:00', '09:30:00', false);
INSERT INTO public.absences VALUES (116, 'MARINA BOTURA MATARAN', 'Revisão', 'external', '2025-06-05', '2025-06-05', '.', '2025-06-04 18:59:15.83937', NULL, 'app', 23, '11:00:00', '13:00:00', false);
INSERT INTO public.absences VALUES (117, 'FERNANDO PASINI', 'Comercial', 'external', '2025-06-05', '2025-06-05', 'Reunião de prospecção - Danilo Guitti ', '2025-06-05 17:41:10.044331', NULL, 'app', 12, '17:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (118, 'FERNANDO PASINI', 'Comercial', 'external', '2025-06-09', '2025-06-09', 'Viagem para SR Equipamento para reunião com Silvinho ', '2025-06-05 17:42:03.047304', NULL, 'app', 12, '09:30:00', '11:00:00', false);
INSERT INTO public.absences VALUES (120, 'MARIA EDUARDA MACIEL FERREIRA', 'Redação', 'personal', '2025-06-06', '2025-06-06', 'Folga pessoal :)
', '2025-06-06 13:58:37.424506', NULL, 'app', 22, '15:30:00', '18:00:00', false);
INSERT INTO public.absences VALUES (121, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-06-09', '2025-06-09', 'Reunião Externa.', '2025-06-09 12:29:47.990932', NULL, 'app', 11, '09:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (123, 'GABRIEL SILVEIRA FRANCO', 'Redação', 'vacation', '2025-07-01', '2025-07-30', 'feriassss', '2025-06-09 14:09:59.077827', NULL, 'app', 14, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (125, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'external', '2025-06-10', '2025-06-10', 'reunião RPC', '2025-06-09 14:16:25.162651', NULL, 'app', 26, '08:30:00', '10:30:00', false);
INSERT INTO public.absences VALUES (126, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'external', '2025-06-10', '2025-06-10', 'reunião na RPC', '2025-06-09 14:16:37.681746', NULL, 'app', 6, '08:30:00', '10:30:00', false);
INSERT INTO public.absences VALUES (130, 'MATEUS HENRIQUE DA ROSA', 'Redação', 'external', '2025-06-10', '2025-06-10', 'reunião na RPC

', '2025-06-09 20:36:59.606717', NULL, 'app', 24, '08:30:00', '10:30:00', false);
INSERT INTO public.absences VALUES (124, 'ANA JULIA CRISTIANO', 'Atendimento', 'external', '2025-06-10', '2025-06-10', 'Reunião RPC', '2025-06-09 14:14:37.119231', '2025-06-09 14:19:20.967722', 'app', 3, '08:00:00', '10:00:00', false);
INSERT INTO public.absences VALUES (127, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-06-30', '2025-06-30', 'dentista', '2025-06-09 18:57:50.246641', NULL, 'app', 19, '09:00:00', '09:30:00', false);
INSERT INTO public.absences VALUES (129, 'FERNANDO PASINI', 'Comercial', 'external', '2025-06-12', '2025-06-12', 'Reunião Sr Equipamentos ', '2025-06-09 20:05:41.953474', NULL, 'app', 12, '09:00:00', '11:00:00', false);
INSERT INTO public.absences VALUES (131, 'GABRIEL SILVEIRA FRANCO', 'Redação', 'external', '2025-06-10', '2025-06-10', 'Ida á RPC', '2025-06-09 20:57:27.343944', NULL, 'app', 14, '08:00:00', '11:00:00', false);
INSERT INTO public.absences VALUES (132, 'MARIA EDUARDA MACIEL FERREIRA', 'Redação', 'sick', '2025-06-10', '2025-06-10', 'Consulta médica', '2025-06-09 21:01:33.412799', NULL, 'app', 22, '09:15:00', '10:15:00', false);
INSERT INTO public.absences VALUES (133, 'FERNANDO PASINI', 'Comercial', 'personal', '2025-06-10', '2025-06-10', 'Viagem particular ', '2025-06-10 17:01:32.695005', NULL, 'app', 12, '17:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (122, 'ANA LUIZA MORETI DOS SANTOS', 'Administrativo', 'sick', '2025-06-18', '2025-06-18', 'consulta', '2025-06-09 13:21:46.957433', '2025-06-16 19:40:08.348914', 'app', 5, '16:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (105, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-07-03', '2025-07-03', 'Consulta médica', '2025-05-26 20:04:47.824353', '2025-07-02 12:53:36.484818', 'app', 19, '10:50:00', '12:00:00', false);
INSERT INTO public.absences VALUES (134, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-06-12', '2025-06-12', 'consulta', '2025-06-11 12:00:25.375338', '2025-06-11 17:41:54.976809', 'app', 26, '11:30:00', '12:30:00', false);
INSERT INTO public.absences VALUES (135, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'sick', '2025-06-12', '2025-06-12', 'consulta medica', '2025-06-11 17:07:54.573618', '2025-06-11 17:58:56.741109', 'app', 6, '10:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (136, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-06-12', '2025-06-12', 'consulta médica', '2025-06-12 15:17:15.548963', NULL, 'app', 19, '13:50:00', '15:00:00', false);
INSERT INTO public.absences VALUES (137, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'sick', '2025-06-16', '2025-06-16', 'exame medico', '2025-06-12 17:42:10.971099', '2025-06-12 17:45:52.903872', 'app', 6, '12:00:00', '14:00:00', false);
INSERT INTO public.absences VALUES (138, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'sick', '2025-06-30', '2025-06-30', 'exame medico', '2025-06-12 17:46:23.969634', NULL, 'app', 6, '09:00:00', '10:00:00', false);
INSERT INTO public.absences VALUES (139, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'sick', '2025-07-01', '2025-07-01', 'consulta medica', '2025-06-12 17:46:57.035797', NULL, 'app', 6, '09:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (140, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'sick', '2025-07-03', '2025-07-03', 'consulta medica', '2025-06-12 17:47:19.284229', NULL, 'app', 6, '15:30:00', '18:00:00', false);
INSERT INTO public.absences VALUES (141, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'sick', '2025-06-17', '2025-06-17', 'exame medico', '2025-06-12 17:49:11.876607', NULL, 'app', 6, '17:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (142, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'sick', '2025-07-04', '2025-07-04', 'exame medico', '2025-06-12 17:50:02.858092', NULL, 'app', 6, '09:00:00', '10:00:00', false);
INSERT INTO public.absences VALUES (143, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'sick', '2025-08-05', '2025-08-05', 'exame medico', '2025-06-12 17:50:44.638517', NULL, 'app', 6, '09:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (144, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-06-25', '2025-06-25', 'exame médico', '2025-06-13 13:11:30.737442', NULL, 'app', 26, '09:00:00', '11:00:00', false);
INSERT INTO public.absences VALUES (145, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'sick', '2025-06-16', '2025-06-16', 'Consulta Médica', '2025-06-16 11:50:29.907265', NULL, 'app', 11, '09:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (146, 'FERNANDO PASINI', 'Comercial', 'external', '2025-06-16', '2025-06-16', 'Reunião de prospecção - Colégio Prisma - Arapongas ', '2025-06-16 12:22:11.375728', NULL, 'app', 12, '10:30:00', '12:00:00', false);
INSERT INTO public.absences VALUES (149, 'KARINA BREVE DE BARROS', 'Mídia', 'sick', '2025-06-25', '2025-06-25', 'Consulta médica', '2025-06-16 17:34:06.410808', NULL, 'app', 20, '15:10:00', '17:00:00', false);
INSERT INTO public.absences VALUES (150, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-06-17', '2025-06-17', 'acompanhar a mãe durante cirurgia', '2025-06-16 18:08:00.534737', '2025-06-16 18:11:20.837755', 'app', 19, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (151, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-06-24', '2025-06-24', 'Captação', '2025-06-16 19:16:41.754312', NULL, 'app', 15, '14:00:00', '17:30:00', false);
INSERT INTO public.absences VALUES (153, 'LUCAS ANTONIO BONFIM BELEM', 'Coordenação', 'personal', '2025-06-20', '2025-06-20', 'Folga programada', '2025-06-17 18:00:09.525068', NULL, 'app', 9, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (154, 'MARINA BOTURA MATARAN', 'Revisão', 'personal', '2025-06-18', '2025-06-18', 'imobiliária ', '2025-06-17 21:07:03.202888', NULL, 'app', 23, '08:00:00', '09:40:00', false);
INSERT INTO public.absences VALUES (152, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'external', '2025-06-18', '2025-06-18', 'REUNIÃO EXTERNA SESCAP ', '2025-06-17 11:27:35.100673', '2025-06-18 11:45:41.363612', 'app', 7, '08:30:00', '11:00:00', false);
INSERT INTO public.absences VALUES (156, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-06-23', '2025-06-23', 'exame + consulta médica', '2025-06-18 13:56:50.587511', NULL, 'app', 19, '14:45:00', '17:15:00', false);
INSERT INTO public.absences VALUES (157, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'sick', '2025-06-25', '2025-06-25', 'Consulta Médica', '2025-06-18 14:28:45.392859', NULL, 'app', 11, '16:30:00', '18:00:00', false);
INSERT INTO public.absences VALUES (158, 'MARIA EDUARDA MACIEL FERREIRA', 'Redação', 'sick', '2025-06-18', '2025-06-18', 'Consulta médica', '2025-06-18 19:10:18.191972', NULL, 'app', 22, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (159, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-06-20', '2025-06-20', 'Naming Marvi', '2025-06-20 17:03:06.841279', NULL, 'app', 11, '15:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (160, 'MATEUS HENRIQUE DA ROSA', 'Redação', 'external', '2025-06-20', '2025-06-20', 'Naming Marvi', '2025-06-20 17:05:50.432963', NULL, 'app', 24, '15:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (161, 'VINICIUS HENRIQUE GALLARDO SILVA', 'Criação', 'sick', '2025-06-23', '2025-06-23', 'Consulta Médica', '2025-06-20 20:15:19.106634', NULL, 'app', 29, '14:30:00', '15:30:00', false);
INSERT INTO public.absences VALUES (162, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-07-07', '2025-07-07', 'consulta médica', '2025-06-23 12:40:39.76331', NULL, 'app', 26, '09:30:00', '11:30:00', false);
INSERT INTO public.absences VALUES (163, 'MARINA BOTURA MATARAN', 'Revisão', 'sick', '2025-06-25', '2025-06-25', 'consulta', '2025-06-23 14:27:00.528821', NULL, 'app', 23, '08:00:00', '11:30:00', false);
INSERT INTO public.absences VALUES (164, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'external', '2025-07-02', '2025-07-02', 'gravação Green Açaí', '2025-06-24 14:10:17.101354', NULL, 'app', 6, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (165, 'FERNANDO PASINI', 'Comercial', 'external', '2025-06-24', '2025-06-24', 'Vista Hidromar', '2025-06-24 18:01:13.551686', NULL, 'app', 12, '16:00:00', '17:30:00', false);
INSERT INTO public.absences VALUES (166, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'external', '2025-06-26', '2025-06-26', 'REUNIÃO EXTERNA SR', '2025-06-24 19:28:54.409901', NULL, 'app', 7, '09:00:00', '11:00:00', false);
INSERT INTO public.absences VALUES (167, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'external', '2025-06-30', '2025-06-30', 'PLANEJAMENTO SESCAP', '2025-06-24 19:29:56.768601', NULL, 'app', 7, '14:00:00', '16:00:00', false);
INSERT INTO public.absences VALUES (168, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-06-30', '2025-06-30', 'Apresentação de Planejamento SESCAP', '2025-06-24 20:16:14.589538', NULL, 'app', 11, '14:00:00', '16:00:00', false);
INSERT INTO public.absences VALUES (169, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-07-02', '2025-07-02', 'Captação Green Açaí', '2025-06-24 20:17:07.863651', '2025-06-24 20:18:23.461693', 'app', 11, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (170, 'FERNANDO PASINI', 'Comercial', 'external', '2025-06-25', '2025-06-25', 'Visita Colégio Villasboas', '2025-06-25 13:17:00.464534', NULL, 'app', 12, '14:00:00', '15:30:00', false);
INSERT INTO public.absences VALUES (172, 'FERNANDO PASINI', 'Comercial', 'sick', '2025-06-26', '2025-06-26', 'Consulta Neurologista ', '2025-06-25 13:41:49.262786', NULL, 'app', 12, '16:00:00', '17:30:00', false);
INSERT INTO public.absences VALUES (173, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'sick', '2025-07-23', '2025-07-23', 'Consulta Médica', '2025-06-25 17:09:53.50564', NULL, 'app', 11, '17:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (174, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'personal', '2025-07-02', '2025-07-02', 'DAY OFF ANIVERSÁRIO 🥳', '2025-06-25 20:06:40.478914', NULL, 'app', 7, '12:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (175, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'personal', '2025-07-17', '2025-07-17', 'compromisso pessoal', '2025-06-27 20:28:10.920421', NULL, 'app', 6, '13:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (176, 'NICOLAS CARDOSO DA SILVA', 'Criação', 'personal', '2025-06-27', '2025-06-27', 'Folga Programada', '2025-06-30 13:30:12.435643', NULL, 'app', 28, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (177, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-07-04', '2025-07-04', 'Cap Viscardi', '2025-07-01 21:07:10.962901', NULL, 'app', 15, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (178, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-07-02', '2025-07-02', 'Cap. Green Açaí', '2025-07-01 21:08:08.0981', NULL, 'app', 15, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (179, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-07-03', '2025-07-03', 'consulta médica', '2025-07-02 12:53:56.8969', NULL, 'app', 19, '14:30:00', '16:00:00', false);
INSERT INTO public.absences VALUES (180, 'FERNANDO PASINI', 'Comercial', 'external', '2025-07-02', '2025-07-02', 'Clinica Mahal ', '2025-07-02 14:09:48.975316', NULL, 'app', 12, '17:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (185, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-07-08', '2025-07-08', 'consulta', '2025-07-03 20:20:48.226843', NULL, 'app', 26, '12:40:00', '14:00:00', false);
INSERT INTO public.absences VALUES (182, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-07-03', '2025-07-03', 'Viscardi Alpha', '2025-07-02 20:26:01.777648', NULL, 'app', 15, '09:00:00', '10:30:00', false);
INSERT INTO public.absences VALUES (183, 'NADIA DORETO DE ANDRADE', 'Atendimento', 'personal', '2025-07-06', '2025-07-12', 'Folga programada
', '2025-07-03 17:58:27.529497', NULL, 'app', 25, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (184, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'external', '2025-07-04', '2025-07-04', 'Captação Viscardi', '2025-07-03 18:43:15.06998', NULL, 'app', 7, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (186, 'Thiago Henrique Fujimoto', 'Criação', 'personal', '2025-07-08', '2025-07-08', 'dia de folga em aberto devido ao feriado municipal, irei tirar o dia para trabalhar em um projeto academico.', '2025-07-04 14:46:41.652341', NULL, 'app', 36, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (187, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'sick', '2025-07-09', '2025-07-09', 'CONSULTA MÉDICA', '2025-07-07 12:09:56.679652', NULL, 'app', 7, '08:50:00', '10:00:00', false);
INSERT INTO public.absences VALUES (188, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-07-07', '2025-07-07', 'Cap engeprojetos', '2025-07-07 13:46:29.063689', NULL, 'app', 15, '13:30:00', '18:00:00', false);
INSERT INTO public.absences VALUES (189, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-07-07', '2025-07-07', 'Captação ENGEPROJETOS. ', '2025-07-07 13:55:56.023108', NULL, 'app', 11, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (191, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-08-19', '2025-08-19', 'Cap Marvi', '2025-07-07 14:03:01.730437', NULL, 'app', 15, '08:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (192, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'external', '2025-07-07', '2025-07-07', 'REUNIÃO USINA DE IDEIAS', '2025-07-07 14:44:04.056177', NULL, 'app', 7, '16:00:00', '17:30:00', false);
INSERT INTO public.absences VALUES (190, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'sick', '2025-07-08', '2025-07-08', 'Consulta Médica', '2025-07-07 13:56:45.29702', '2025-07-07 20:39:16.865202', 'app', 11, '16:00:00', '17:30:00', false);
INSERT INTO public.absences VALUES (193, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-07-17', '2025-07-17', 'exames ', '2025-07-08 12:45:19.428808', NULL, 'app', 26, '10:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (194, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'sick', '2025-07-08', '2025-07-08', 'consulta médica', '2025-07-08 13:05:53.75396', NULL, 'app', 38, '15:30:00', '17:00:00', false);
INSERT INTO public.absences VALUES (195, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-07-14', '2025-07-14', 'CAP SR', '2025-07-10 18:33:09.937873', NULL, 'app', 15, '09:00:00', '13:00:00', false);
INSERT INTO public.absences VALUES (196, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'external', '2025-07-16', '2025-07-16', 'captação dog king', '2025-07-10 19:22:35.515619', NULL, 'app', 6, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (197, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'external', '2025-07-11', '2025-07-11', 'reunião na dog king', '2025-07-10 19:23:05.47117', NULL, 'app', 6, '14:00:00', '15:00:00', false);
INSERT INTO public.absences VALUES (198, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-07-11', '2025-07-11', 'consulta médica', '2025-07-10 19:36:00.654127', NULL, 'app', 19, '11:30:00', '12:00:00', false);
INSERT INTO public.absences VALUES (199, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'external', '2025-07-14', '2025-07-14', 'Captação SR', '2025-07-14 11:18:30.393267', NULL, 'app', 7, '09:00:00', '13:00:00', false);
INSERT INTO public.absences VALUES (201, 'MARIA EDUARDA MACIEL FERREIRA', 'Redação', 'sick', '2025-07-15', '2025-07-15', 'Consulta médica', '2025-07-14 16:32:53.737836', NULL, 'app', 22, '13:50:00', '14:50:00', false);
INSERT INTO public.absences VALUES (202, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-07-16', '2025-07-16', 'Cap Dog King', '2025-07-14 18:13:01.131503', NULL, 'app', 15, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (203, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-07-18', '2025-07-18', 'CAPTAÇÃO SESCAP', '2025-07-14 18:22:06.544453', NULL, 'app', 15, '09:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (204, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'external', '2025-07-15', '2025-07-15', 'CAPTAÇÃO VISCARDI', '2025-07-14 19:43:40.164728', NULL, 'app', 7, '14:00:00', '16:00:00', false);
INSERT INTO public.absences VALUES (205, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-07-15', '2025-07-15', 'Cap Viscardi', '2025-07-15 13:10:39.860592', NULL, 'app', 15, '14:00:00', '16:00:00', false);
INSERT INTO public.absences VALUES (206, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-07-16', '2025-07-16', 'consulta médica', '2025-07-16 13:30:09.451175', NULL, 'app', 19, '17:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (208, 'GUSTAVO ALVES FERMINO', 'Mídia', 'personal', '2025-07-24', '2025-07-24', 'Day off de Aniversário', '2025-07-16 13:33:03.511713', NULL, 'app', 16, '12:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (209, 'Karina Satomi Nakamura', 'Criação', 'personal', '2025-08-08', '2025-08-08', 'Folga programada', '2025-07-16 17:05:10.271419', NULL, 'app', 32, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (241, 'MATEUS HENRIQUE DA ROSA', 'Redação', 'external', '2025-08-19', '2025-08-19', 'Reunião e Captação MARVI', '2025-08-07 16:57:10.566638', NULL, 'app', 24, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (242, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-08-29', '2025-08-29', 'consulta médica', '2025-08-08 18:03:06.72703', NULL, 'app', 19, '11:20:00', '12:00:00', false);
INSERT INTO public.absences VALUES (211, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'external', '2025-07-18', '2025-07-18', 'CAPTAÇÃO SESCAP', '2025-07-17 12:05:32.146748', NULL, 'app', 7, '09:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (212, 'CLARA RYE KOIKE', 'Criação', 'personal', '2025-08-04', '2025-08-04', 'DIA OFF - ANIVERSÁRIO MEIO PERÍODO
13H AS 18', '2025-07-17 17:19:54.739647', '2025-07-17 17:21:18.440273', 'app', 10, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (213, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'vacation', '2025-07-21', '2025-07-23', 'férias', '2025-07-18 12:28:28.20498', NULL, 'app', 19, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (214, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-07-24', '2025-07-24', 'cirurgia', '2025-07-18 12:28:45.186193', NULL, 'app', 19, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (215, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-07-25', '2025-08-01', 'recuperação pós-cirúrgica', '2025-07-18 12:29:30.944962', NULL, 'app', 19, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (216, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'vacation', '2025-09-15', '2025-09-17', 'férias', '2025-07-18 12:30:20.703062', NULL, 'app', 19, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (217, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'sick', '2025-07-21', '2025-07-21', 'exames medicos', '2025-07-21 00:33:47.42457', NULL, 'app', 6, '08:00:00', '10:00:00', false);
INSERT INTO public.absences VALUES (218, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-07-28', '2025-07-28', 'consulta', '2025-07-22 13:08:19.629105', NULL, 'app', 26, '13:50:00', '15:10:00', false);
INSERT INTO public.absences VALUES (221, 'MARIA EDUARDA MACIEL FERREIRA', 'Redação', 'personal', '2025-10-31', '2025-10-31', 'Folga pessoal :)', '2025-07-23 18:52:15.420194', NULL, 'app', 22, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (222, 'BEATRIZ CARDOSO DE SOUZA', 'Atendimento', 'personal', '2025-07-28', '2025-07-28', 'Day off', '2025-07-23 19:09:06.550401', NULL, 'app', 8, '12:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (223, 'FERNANDO PASINI', 'Comercial', 'external', '2025-07-28', '2025-07-28', 'Reunião DK Guaratuba', '2025-07-28 13:54:07.549216', NULL, 'app', 12, '15:00:00', '16:00:00', false);
INSERT INTO public.absences VALUES (224, 'LUCAS ANTONIO BONFIM BELEM', 'Coordenação', 'personal', '2025-08-01', '2025-08-01', 'folga programada', '2025-07-28 13:58:42.330838', NULL, 'app', 9, '12:00:00', '19:00:00', false);
INSERT INTO public.absences VALUES (225, 'LUCAS ANTONIO BONFIM BELEM', 'Coordenação', 'personal', '2025-08-18', '2025-08-18', 'Folga programa', '2025-07-28 14:52:23.546419', NULL, 'app', 9, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (227, 'FERNANDO PASINI', 'Comercial', 'sick', '2025-07-30', '2025-07-30', 'Consulta ', '2025-07-28 19:04:40.932691', NULL, 'app', 12, '17:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (228, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'sick', '2025-07-29', '2025-07-29', 'Consulta Médica', '2025-07-28 19:09:49.38648', NULL, 'app', 15, '11:30:00', '13:30:00', false);
INSERT INTO public.absences VALUES (229, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-07-31', '2025-07-31', 'Captação Viscardi', '2025-07-28 19:11:24.797831', NULL, 'app', 15, '15:00:00', '15:45:00', false);
INSERT INTO public.absences VALUES (230, 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 'sick', '2025-07-29', '2025-07-29', 'Fisioterapia.', '2025-07-29 12:42:03.089242', NULL, 'app', 7, '17:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (231, 'MATEUS HENRIQUE DA ROSA', 'Redação', 'personal', '2025-08-04', '2025-08-05', 'folga programada', '2025-07-31 14:44:27.133377', NULL, 'app', 24, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (232, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'sick', '2025-08-05', '2025-08-05', 'consulta medica', '2025-07-31 17:43:13.024717', NULL, 'app', 6, '16:30:00', '18:00:00', false);
INSERT INTO public.absences VALUES (235, 'MARINA BOTURA MATARAN', 'Revisão', 'personal', '2025-08-06', '2025-08-06', 'compensação do feriado', '2025-08-04 18:01:15.870391', NULL, 'app', 23, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (236, 'FERNANDO PASINI', 'Comercial', 'sick', '2025-08-06', '2025-08-06', 'Avaliação Neuro ', '2025-08-06 19:10:19.533143', NULL, 'app', 12, '17:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (237, 'MARIA EDUARDA MACIEL FERREIRA', 'Redação', 'sick', '2025-08-08', '2025-08-08', 'Consulta médica', '2025-08-07 13:55:39.667203', NULL, 'app', 22, '16:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (238, 'MARINA BOTURA MATARAN', 'Revisão', 'external', '2025-08-07', '2025-08-07', 'reunião Fibrafort', '2025-08-07 13:57:20.899366', NULL, 'app', 23, '14:00:00', '15:00:00', false);
INSERT INTO public.absences VALUES (239, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-08-07', '2025-08-07', 'Visita às lojas do Almeida Mercados', '2025-08-07 15:59:18.012484', NULL, 'app', 11, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (240, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-08-19', '2025-08-19', 'Reunião e Captação MARVI', '2025-08-07 16:00:05.873108', NULL, 'app', 11, '09:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (243, 'Murilo Santos Sena Pereira', 'Criação', 'personal', '2025-08-29', '2025-08-29', 'Folga Programada', '2025-08-11 12:20:13.272038', NULL, 'app', 35, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (245, 'Paulo Henrique De Almeida Alves', 'Atendimento', 'external', '2025-08-11', '2025-08-11', 'Captação Dog King', '2025-08-11 12:40:47.193909', NULL, 'app', 42, '10:30:00', '15:00:00', false);
INSERT INTO public.absences VALUES (246, 'ANA JULIA CRISTIANO', 'Atendimento', 'personal', '2025-08-13', '2025-08-13', 'Compromisso pessoal', '2025-08-11 14:39:58.646329', NULL, 'app', 3, '17:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (247, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-08-11', '2025-08-11', 'CAP`VISCARDI', '2025-08-11 16:47:46.530187', NULL, 'app', 15, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (244, 'ANA JULIA CRISTIANO', 'Atendimento', 'external', '2025-08-11', '2025-08-11', 'Captação da Dog King.', '2025-08-11 12:29:18.688735', '2025-08-11 15:02:18.00026', 'app', 3, '12:00:00', '17:00:00', false);
INSERT INTO public.absences VALUES (248, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'personal', '2025-08-12', '2025-08-12', 'Folga programada.', '2025-08-12 13:31:59.150072', NULL, 'app', 11, '10:30:00', '13:00:00', false);
INSERT INTO public.absences VALUES (249, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'sick', '2025-08-12', '2025-08-12', 'consulta odontológica ', '2025-08-12 14:48:15.542243', '2025-08-12 17:11:36.474892', 'app', 38, '12:40:00', '14:10:00', false);
INSERT INTO public.absences VALUES (250, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-08-18', '2025-08-18', 'retorno médico', '2025-08-18 12:35:16.353435', NULL, 'app', 19, '17:20:00', '18:00:00', false);
INSERT INTO public.absences VALUES (251, 'KARINA BREVE DE BARROS', 'Mídia', 'sick', '2025-08-21', '2025-08-21', 'Consulta Médica', '2025-08-18 13:00:47.711291', '2025-08-18 13:01:00.835445', 'app', 20, '10:45:00', '13:00:00', false);
INSERT INTO public.absences VALUES (252, 'MATEUS HENRIQUE DA ROSA', 'Redação', 'sick', '2025-08-21', '2025-08-21', 'Exame médico', '2025-08-18 13:28:08.359557', NULL, 'app', 24, '16:30:00', '18:00:00', false);
INSERT INTO public.absences VALUES (254, 'MARIA EDUARDA MACIEL FERREIRA', 'Redação', 'external', '2025-08-19', '2025-08-19', 'Reunião externa', '2025-08-18 20:29:23.658684', NULL, 'app', 22, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (255, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-08-19', '2025-08-19', 'laserterapia', '2025-08-19 13:12:27.770857', NULL, 'app', 19, '13:30:00', '14:20:00', false);
INSERT INTO public.absences VALUES (256, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-08-20', '2025-08-20', 'laserterapia', '2025-08-19 13:12:41.431977', NULL, 'app', 19, '13:30:00', '14:20:00', false);
INSERT INTO public.absences VALUES (257, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-08-21', '2025-08-21', 'laserterapia', '2025-08-19 13:12:53.326335', NULL, 'app', 19, '13:30:00', '14:20:00', false);
INSERT INTO public.absences VALUES (258, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-08-22', '2025-08-22', 'laserterapia', '2025-08-19 13:13:17.806589', NULL, 'app', 19, '13:30:00', '14:20:00', false);
INSERT INTO public.absences VALUES (259, 'LUCAS ANTONIO BONFIM BELEM', 'Coordenação', 'personal', '2025-09-25', '2025-09-25', 'Folga programada', '2025-08-19 13:16:18.974383', NULL, 'app', 9, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (260, 'LUCAS ANTONIO BONFIM BELEM', 'Coordenação', 'personal', '2025-09-26', '2025-09-26', 'Folga programada', '2025-08-19 13:16:31.935825', NULL, 'app', 9, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (261, 'LUCAS ANTONIO BONFIM BELEM', 'Coordenação', 'personal', '2025-09-24', '2025-09-24', 'Folga programada', '2025-08-19 13:32:27.393699', NULL, 'app', 9, '12:00:00', '19:00:00', false);
INSERT INTO public.absences VALUES (262, 'MARINA BOTURA MATARAN', 'Revisão', 'sick', '2025-08-21', '2025-08-21', 'médico', '2025-08-19 19:17:36.209262', NULL, 'app', 23, '08:00:00', '10:30:00', false);
INSERT INTO public.absences VALUES (263, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-08-20', '2025-08-20', 'consulta médica', '2025-08-19 20:51:25.729636', NULL, 'app', 26, '16:45:00', '18:00:00', false);
INSERT INTO public.absences VALUES (264, 'Thiago Henrique Fujimoto', 'Criação', 'personal', '2025-08-22', '2025-08-22', 'Folga pessoal.', '2025-08-20 12:52:08.773163', NULL, 'app', 36, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (265, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-08-25', '2025-08-25', 'Captação Viscardi', '2025-08-21 19:52:46.120704', NULL, 'app', 11, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (266, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-08-27', '2025-08-27', 'Captação Viscardi', '2025-08-21 19:53:05.354875', NULL, 'app', 11, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (267, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-08-28', '2025-08-28', 'Evento Conect SESCAP', '2025-08-21 19:53:52.93132', NULL, 'app', 11, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (268, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-09-03', '2025-09-03', 'Captação Viscardi.', '2025-08-21 20:04:14.09832', NULL, 'app', 11, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (270, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-09-09', '2025-09-09', 'nutricionista', '2025-08-21 20:10:59.298127', NULL, 'app', 26, '15:00:00', '16:30:00', false);
INSERT INTO public.absences VALUES (271, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-09-11', '2025-09-11', 'médico', '2025-08-21 20:11:21.262291', NULL, 'app', 26, '10:30:00', '12:00:00', false);
INSERT INTO public.absences VALUES (272, 'FERNANDO PASINI', 'Comercial', 'sick', '2025-08-25', '2025-08-25', 'Consulta ', '2025-08-22 13:45:16.031293', NULL, 'app', 12, '14:20:00', '15:30:00', false);
INSERT INTO public.absences VALUES (273, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-09-16', '2025-09-29', 'Licença médica', '2025-08-22 18:22:05.231869', NULL, 'app', 26, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (274, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'personal', '2025-08-25', '2025-08-25', 'Folga Programada', '2025-08-25 12:41:12.287181', NULL, 'app', 11, '09:30:00', '12:00:00', false);
INSERT INTO public.absences VALUES (276, 'FERNANDO PASINI', 'Comercial', 'external', '2025-08-28', '2025-08-28', 'Evento Sescap 
', '2025-08-25 20:22:51.96551', NULL, 'app', 12, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (277, 'FERNANDO PASINI', 'Comercial', 'sick', '2025-08-27', '2025-08-27', 'Avaliação Neuro ', '2025-08-25 20:23:19.063671', NULL, 'app', 12, '17:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (278, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-08-29', '2025-08-29', 'exame médico', '2025-08-26 18:17:28.409725', NULL, 'app', 19, '13:30:00', '14:20:00', false);
INSERT INTO public.absences VALUES (279, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-08-27', '2025-08-27', 'dentista', '2025-08-26 18:56:33.847682', NULL, 'app', 19, '17:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (275, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'sick', '2025-08-26', '2025-08-26', 'Consulta médica ', '2025-08-25 14:29:43.361508', '2025-08-26 19:00:52.146914', 'app', 38, '16:00:00', '17:00:00', false);
INSERT INTO public.absences VALUES (280, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'sick', '2025-09-05', '2025-09-05', 'consulta medica', '2025-08-27 12:53:09.691761', NULL, 'app', 6, '09:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (282, 'BEATRIZ CARDOSO DE SOUZA', 'Atendimento', 'sick', '2025-09-12', '2025-09-12', 'Consulta médica', '2025-08-28 14:02:10.753417', NULL, 'app', 8, '15:30:00', '16:30:00', false);
INSERT INTO public.absences VALUES (283, 'Paulo Henrique De Almeida Alves', 'Atendimento', 'external', '2025-08-29', '2025-08-29', 'Treinamento e gravação do modo de preparo do novo lanche.', '2025-08-28 14:35:32.582744', NULL, 'app', 42, '14:00:00', '16:00:00', false);
INSERT INTO public.absences VALUES (284, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-08-29', '2025-08-29', 'CAP TREINAMENTO DOG KING', '2025-08-28 14:49:39.454844', NULL, 'app', 15, '14:00:00', '17:00:00', false);
INSERT INTO public.absences VALUES (285, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-08-27', '2025-08-27', 'CAP VISCARDI', '2025-08-28 14:50:35.352334', NULL, 'app', 15, '14:00:00', '17:00:00', false);
INSERT INTO public.absences VALUES (286, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-08-25', '2025-08-25', 'CAP VISCARDI', '2025-08-28 14:51:11.658936', NULL, 'app', 15, '14:00:00', '17:00:00', false);
INSERT INTO public.absences VALUES (287, 'KARINA BREVE DE BARROS', 'Mídia', 'sick', '2025-09-03', '2025-09-03', 'Consulta Médica', '2025-08-29 19:02:48.612827', NULL, 'app', 20, '09:30:00', '11:30:00', false);
INSERT INTO public.absences VALUES (288, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'sick', '2025-09-02', '2025-09-02', 'Consulta médica
', '2025-09-01 13:07:53.667151', NULL, 'app', 38, '15:30:00', '17:00:00', false);
INSERT INTO public.absences VALUES (289, 'MATEUS HENRIQUE DA ROSA', 'Redação', 'external', '2025-09-05', '2025-09-05', 'Reunião de naming na Marvi e gravação na Castor.', '2025-09-01 14:54:27.128587', NULL, 'app', 24, '09:00:00', '15:00:00', false);
INSERT INTO public.absences VALUES (290, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-09-03', '2025-09-03', 'CAP VISCARDI', '2025-09-01 17:03:36.515052', NULL, 'app', 15, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (291, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-09-05', '2025-09-05', 'MARVI E CASTOR EM OURINHOS', '2025-09-01 17:06:53.221138', NULL, 'app', 15, '09:00:00', '16:00:00', false);
INSERT INTO public.absences VALUES (292, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'personal', '2025-09-02', '2025-09-02', 'compromisso pessoal', '2025-09-01 17:26:15.223095', NULL, 'app', 6, '17:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (281, 'BEATRIZ CARDOSO DE SOUZA', 'Atendimento', 'sick', '2025-09-04', '2025-09-04', 'Consulta médica', '2025-08-28 14:01:39.514829', '2025-09-02 12:50:23.182759', 'app', 8, '10:20:00', '11:20:00', false);
INSERT INTO public.absences VALUES (293, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-09-05', '2025-09-05', 'Captação Castor e Reunião Marvi', '2025-09-02 14:10:32.064156', NULL, 'app', 11, '09:00:00', '15:00:00', false);
INSERT INTO public.absences VALUES (294, 'NADIA DORETO DE ANDRADE', 'Atendimento', 'external', '2025-09-05', '2025-09-05', 'Reunião Externa', '2025-09-02 19:37:05.658248', NULL, 'app', 25, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (295, 'NADIA DORETO DE ANDRADE', 'Atendimento', 'external', '2025-09-11', '2025-09-11', 'Gravação Marvi', '2025-09-02 19:37:24.627453', NULL, 'app', 25, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (296, 'MARIA EDUARDA MACIEL FERREIRA', 'Redação', 'external', '2025-09-05', '2025-09-05', 'Gravação Castor', '2025-09-03 12:27:30.053285', NULL, 'app', 22, '09:00:00', '15:00:00', false);
INSERT INTO public.absences VALUES (297, 'Karina Satomi Nakamura', 'Criação', 'personal', '2025-09-05', '2025-09-05', 'Folga programada', '2025-09-03 17:57:36.144092', NULL, 'app', 32, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (298, 'Karina Satomi Nakamura', 'Criação', 'personal', '2025-09-09', '2025-09-09', 'Folga programada', '2025-09-03 17:57:52.72488', NULL, 'app', 32, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (269, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-09-05', '2025-09-05', 'médico', '2025-08-21 20:10:33.67984', '2025-09-04 21:01:55.007155', 'app', 26, '09:45:00', '11:30:00', false);
INSERT INTO public.absences VALUES (299, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-10-17', '2025-10-17', 'consulta médica', '2025-09-05 14:38:55.084052', NULL, 'app', 26, '08:00:00', '09:30:00', false);
INSERT INTO public.absences VALUES (301, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'sick', '2025-09-22', '2025-09-22', 'Tenho medico e alguns exames no dia', '2025-09-08 17:59:47.569049', NULL, 'app', 6, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (300, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'personal', '2025-09-08', '2025-09-08', 'Compromisso pessoal', '2025-09-08 12:26:29.542876', '2025-09-08 19:30:33.428728', 'app', 38, '16:40:00', '17:00:00', false);
INSERT INTO public.absences VALUES (302, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'sick', '2025-10-02', '2025-10-02', 'Consulta medica', '2025-09-09 14:41:32.248248', NULL, 'app', 6, '16:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (303, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'sick', '2025-09-16', '2025-09-16', 'Exame medico', '2025-09-09 14:42:51.603822', NULL, 'app', 6, '09:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (304, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-09-08', '2025-09-08', 'CAP VISCARDI', '2025-09-09 20:33:51.019272', NULL, 'app', 15, '14:00:00', '17:00:00', false);
INSERT INTO public.absences VALUES (305, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-09-12', '2025-09-12', 'CAP VISCARDI', '2025-09-09 20:34:36.825028', NULL, 'app', 15, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (306, 'VINICIUS HENRIQUE GALLARDO SILVA', 'Criação', 'personal', '2025-09-19', '2025-09-19', 'Folga ', '2025-09-10 16:45:34.690587', NULL, 'app', 29, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (307, 'MATEUS HENRIQUE DA ROSA', 'Redação', 'external', '2025-09-11', '2025-09-11', 'Gravação Marvi', '2025-09-10 17:19:51.083013', NULL, 'app', 24, '08:00:00', '15:00:00', false);
INSERT INTO public.absences VALUES (309, 'FERNANDO PASINI', 'Comercial', 'external', '2025-09-12', '2025-09-12', 'Visita Paulo, indicação Leandro', '2025-09-12 17:21:35.465796', NULL, 'app', 12, '15:00:00', '16:30:00', false);
INSERT INTO public.absences VALUES (310, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'sick', '2025-09-16', '2025-09-16', 'Consulta médica ', '2025-09-15 13:58:12.650713', NULL, 'app', 38, '15:30:00', '17:00:00', false);
INSERT INTO public.absences VALUES (312, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-09-17', '2025-09-17', 'Captação Viscardi', '2025-09-15 17:06:51.239965', NULL, 'app', 11, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (313, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-09-17', '2025-09-17', 'CAP VISCARDI 70 anos', '2025-09-17 14:58:18.845335', NULL, 'app', 15, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (311, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'sick', '2025-09-17', '2025-09-17', 'Dentista ', '2025-09-15 14:06:49.431585', '2025-09-17 16:22:54.307054', 'app', 38, '09:00:00', '10:30:00', false);
INSERT INTO public.absences VALUES (314, 'BEATRIZ CARDOSO DE SOUZA', 'Atendimento', 'vacation', '2025-09-29', '2025-10-12', 'Férias', '2025-09-19 15:07:21.844551', '2025-09-19 15:10:03.865541', 'app', 8, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (315, 'MARINA BOTURA MATARAN', 'Revisão', 'personal', '2025-10-06', '2025-10-06', '.', '2025-09-25 12:58:44.208041', NULL, 'app', 23, '08:00:00', '13:30:00', false);
INSERT INTO public.absences VALUES (316, 'MARINA BOTURA MATARAN', 'Revisão', 'personal', '2025-10-13', '2025-10-13', 'day off aniversário', '2025-09-25 17:21:54.434832', NULL, 'app', 23, '12:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (317, 'MARINA BOTURA MATARAN', 'Revisão', 'vacation', '2025-10-27', '2025-11-11', 'férias', '2025-09-25 17:22:36.416434', NULL, 'app', 23, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (318, 'MARINA BOTURA MATARAN', 'Revisão', 'sick', '2025-10-03', '2025-10-03', 'exame', '2025-09-29 13:47:07.592719', NULL, 'app', 23, '13:00:00', '15:00:00', false);
INSERT INTO public.absences VALUES (319, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-09-29', '2025-09-29', 'dentista', '2025-09-29 14:14:46.270564', NULL, 'app', 19, '17:20:00', '18:00:00', false);
INSERT INTO public.absences VALUES (320, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'sick', '2025-09-30', '2025-09-30', 'Consulta médica', '2025-09-30 01:12:11.275551', NULL, 'app', 38, '16:00:00', '17:00:00', false);
INSERT INTO public.absences VALUES (321, 'LUCAS ANTONIO BONFIM BELEM', 'Coordenação', 'personal', '2025-10-07', '2025-10-07', 'Preciso levar minha cachorra no veterinário, consegui um encaixe. ', '2025-10-06 18:26:56.117724', NULL, 'app', 9, '11:00:00', '13:30:00', false);
INSERT INTO public.absences VALUES (322, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-10-08', '2025-10-08', 'consulta médica', '2025-10-07 14:35:41.478626', NULL, 'app', 19, '09:00:00', '10:30:00', false);
INSERT INTO public.absences VALUES (323, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-10-08', '2025-10-08', 'CAP SESCAP', '2025-10-07 19:02:38.961009', NULL, 'app', 15, '08:00:00', '16:00:00', false);
INSERT INTO public.absences VALUES (325, 'Murilo Santos Sena Pereira', 'Criação', 'sick', '2025-10-08', '2025-10-08', 'Consulta Médica', '2025-10-07 20:40:44.875477', NULL, 'app', 35, '16:30:00', '18:00:00', false);
INSERT INTO public.absences VALUES (326, 'Murilo Santos Sena Pereira', 'Criação', 'sick', '2025-10-09', '2025-10-09', 'Exame Médico', '2025-10-07 20:41:19.413892', NULL, 'app', 35, '16:30:00', '18:00:00', false);
INSERT INTO public.absences VALUES (327, 'MARINA BOTURA MATARAN', 'Revisão', 'sick', '2025-10-08', '2025-10-08', '.', '2025-10-08 12:44:02.052305', NULL, 'app', 23, '10:00:00', '11:00:00', false);
INSERT INTO public.absences VALUES (329, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'personal', '2025-10-27', '2025-10-27', 'Folga Programada.', '2025-10-09 14:34:54.563135', NULL, 'app', 11, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (330, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'personal', '2025-10-28', '2025-10-28', 'Folga Programada.', '2025-10-09 14:35:00.669524', NULL, 'app', 11, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (331, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'personal', '2025-10-29', '2025-10-29', 'Folga Programada.', '2025-10-09 14:35:09.909763', NULL, 'app', 11, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (332, 'Allan Fernando Camillo da Silva', 'Atendimento', 'external', '2025-10-10', '2025-10-10', 'Externo particular', '2025-10-10 12:42:18.714563', NULL, 'app', 43, '12:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (333, 'FERNANDO PASINI', 'Comercial', 'sick', '2025-10-10', '2025-10-10', 'Avaliação Neuro', '2025-10-10 17:51:27.394222', NULL, 'app', 12, '15:00:00', '17:00:00', false);
INSERT INTO public.absences VALUES (334, 'Allan Fernando Camillo da Silva', 'Atendimento', 'sick', '2025-10-14', '2025-10-14', 'RETORNO ENDOSCOPIA -  Dr Pedro Humberto - Av. Bandeirantes, 865 1° andar sala 102', '2025-10-13 14:45:59.392171', NULL, 'app', 43, '17:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (335, 'FERNANDO PASINI', 'Comercial', 'external', '2025-10-13', '2025-10-13', 'HOME OFFICE ', '2025-10-13 15:21:16.913536', NULL, 'app', 12, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (336, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'personal', '2025-10-17', '2025-10-17', 'Folga Programada. ', '2025-10-13 17:34:53.698652', NULL, 'app', 11, '12:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (337, 'LUCAS ANTONIO BONFIM BELEM', 'Coordenação', 'personal', '2025-10-14', '2025-10-14', 'Levar minha cachorra para fazer Raio-x', '2025-10-13 21:16:00.986365', NULL, 'app', 9, '09:00:00', '10:30:00', false);
INSERT INTO public.absences VALUES (338, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'personal', '2025-10-14', '2025-10-14', 'Folga Programada. ', '2025-10-13 21:37:51.147424', NULL, 'app', 11, '09:00:00', '10:30:00', false);
INSERT INTO public.absences VALUES (339, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'sick', '2025-10-14', '2025-10-14', 'Consulta médica', '2025-10-14 14:16:01.487124', '2025-10-14 15:04:38.771845', 'app', 38, '15:30:00', '17:00:00', false);
INSERT INTO public.absences VALUES (340, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'sick', '2025-10-15', '2025-10-15', 'Dentista', '2025-10-14 17:43:56.716134', NULL, 'app', 38, '09:00:00', '09:40:00', false);
INSERT INTO public.absences VALUES (341, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'external', '2025-10-15', '2025-10-15', 'Reunião AM', '2025-10-15 11:48:52.20294', NULL, 'app', 26, '15:30:00', '18:00:00', false);
INSERT INTO public.absences VALUES (342, 'MARIA EDUARDA MACIEL FERREIRA', 'Redação', 'personal', '2025-11-03', '2025-11-03', 'Folga pessoal', '2025-10-15 12:31:26.443158', NULL, 'app', 22, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (343, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-10-15', '2025-10-15', 'CAP DOG KING CAMBÉ', '2025-10-15 12:36:40.402018', NULL, 'app', 15, '09:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (344, 'NADIA DORETO DE ANDRADE', 'Atendimento', 'personal', '2025-10-24', '2025-10-24', 'folga pessoal', '2025-10-15 13:23:59.883309', NULL, 'app', 25, '13:30:00', '17:30:00', false);
INSERT INTO public.absences VALUES (345, 'Thiago Henrique Fujimoto', 'Criação', 'personal', '2025-11-06', '2025-11-06', 'Folga pessoal', '2025-10-15 13:50:34.099035', NULL, 'app', 36, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (346, 'Thiago Henrique Fujimoto', 'Criação', 'personal', '2025-11-07', '2025-11-07', 'Folga pessoal', '2025-10-15 13:50:40.887898', NULL, 'app', 36, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (347, 'GUSTAVO ALVES FERMINO', 'Mídia', 'personal', '2025-11-21', '2025-11-21', 'Folga referente ao dia do padroeiro de Londrina ', '2025-10-15 18:38:17.502886', NULL, 'app', 16, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (348, 'GUSTAVO ALVES FERMINO', 'Mídia', 'vacation', '2026-01-05', '2026-01-18', 'Férias. ', '2025-10-15 18:39:11.474681', NULL, 'app', 16, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (349, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'personal', '2025-10-16', '2025-10-16', 'Folga Programada. ', '2025-10-16 12:13:47.015182', NULL, 'app', 11, '10:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (350, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-11-04', '2025-11-04', 'consulta', '2025-10-20 15:05:07.65191', NULL, 'app', 26, '09:40:00', '12:00:00', false);
INSERT INTO public.absences VALUES (351, 'Murilo Santos Sena Pereira', 'Criação', 'personal', '2025-11-03', '2025-11-03', 'Folga programada', '2025-10-24 13:03:29.869561', NULL, 'app', 35, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (352, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'personal', '2025-12-10', '2025-12-10', 'folga programada', '2025-10-24 18:50:04.759759', NULL, 'app', 19, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (354, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-11-06', '2025-11-06', 'exame médico', '2025-10-27 19:07:29.883778', NULL, 'app', 26, '13:00:00', '14:00:00', false);
INSERT INTO public.absences VALUES (355, 'FRANCIELLI CRISTINI CARVALHO', 'Atendimento', 'sick', '2025-11-04', '2025-11-04', 'Consulta Médica + Exames', '2025-10-28 13:38:10.355403', NULL, 'app', 13, '16:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (356, 'Gleisiane Leite de Brito', 'Criação', 'personal', '2025-11-05', '2025-11-05', 'Folga programada', '2025-10-29 12:32:38.006848', NULL, 'app', 40, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (357, 'Gleisiane Leite de Brito', 'Criação', 'personal', '2025-11-06', '2025-11-06', 'Folga programada', '2025-10-29 12:32:46.170784', NULL, 'app', 40, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (358, 'Gleisiane Leite de Brito', 'Criação', 'personal', '2025-11-07', '2025-11-07', 'Folga programada', '2025-10-29 12:32:51.055483', NULL, 'app', 40, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (353, 'José Augusto Dias Diamante', 'Criação', 'personal', '2025-10-31', '2025-10-31', 'Day off', '2025-10-25 01:02:01.699128', '2025-10-30 21:34:00.109002', 'app', 39, '13:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (359, 'José Augusto Dias Diamante', 'Criação', 'personal', '2025-11-03', '2025-11-03', 'Folga programada', '2025-10-30 21:34:22.272727', NULL, 'app', 39, '08:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (360, 'VINICIUS HENRIQUE GALLARDO SILVA', 'Criação', 'personal', '2025-12-09', '2025-12-10', 'Viagem', '2025-10-31 12:15:53.155749', NULL, 'app', 29, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (361, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-11-14', '2025-11-14', 'consulta médica', '2025-11-03 13:14:27.728098', NULL, 'app', 19, '09:00:00', '10:00:00', false);
INSERT INTO public.absences VALUES (362, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-11-17', '2025-11-17', 'consulta médica', '2025-11-03 13:15:04.405536', NULL, 'app', 19, '09:00:00', '10:30:00', false);
INSERT INTO public.absences VALUES (363, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'personal', '2025-11-07', '2025-11-07', 'Compromisso pessoal', '2025-11-03 14:54:48.928511', NULL, 'app', 38, '14:30:00', '17:00:00', false);
INSERT INTO public.absences VALUES (364, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-12-08', '2025-12-08', 'consulta médica', '2025-11-04 12:36:56.854958', NULL, 'app', 26, '09:30:00', '11:30:00', false);
INSERT INTO public.absences VALUES (365, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-11-26', '2025-11-26', 'exame', '2025-11-04 12:37:23.731421', NULL, 'app', 26, '14:30:00', '16:00:00', false);
INSERT INTO public.absences VALUES (366, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'personal', '2025-11-28', '2025-11-28', 'Folga Pessoal', '2025-11-05 17:54:26.833786', NULL, 'app', 15, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (367, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'personal', '2025-11-27', '2025-11-27', 'Aniversário', '2025-11-05 18:15:21.581189', NULL, 'app', 15, '13:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (368, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'sick', '2025-11-05', '2025-11-05', 'Licença Médica.', '2025-11-06 16:26:43.618405', NULL, 'app', 11, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (369, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'sick', '2025-11-06', '2025-11-06', 'Licença Médica.', '2025-11-06 16:26:53.606859', NULL, 'app', 11, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (370, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'sick', '2025-11-07', '2025-11-07', 'Licença Médica.', '2025-11-06 16:27:02.525841', NULL, 'app', 11, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (371, 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 'external', '2025-11-10', '2025-11-10', 'Gravação MARVI. ', '2025-11-06 16:27:53.463314', NULL, 'app', 11, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (372, 'MATEUS HENRIQUE DA ROSA', 'Redação', 'external', '2025-11-10', '2025-11-10', 'Gravação MARVI.', '2025-11-07 20:46:43.168079', NULL, 'app', 24, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (373, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-11-10', '2025-11-10', 'CAP MARVI - SP', '2025-11-07 20:59:36.72985', NULL, 'app', 15, '08:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (374, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'sick', '2025-11-11', '2025-11-11', 'Consulta médica', '2025-11-10 12:47:01.245817', NULL, 'app', 38, '15:30:00', '17:00:00', false);
INSERT INTO public.absences VALUES (375, 'BEATRIZ CARDOSO DE SOUZA', 'Atendimento', 'sick', '2025-11-11', '2025-11-11', 'Consulta médica', '2025-11-10 12:50:49.886102', NULL, 'app', 8, '08:00:00', '09:10:00', false);
INSERT INTO public.absences VALUES (376, 'FRANCIELLI CRISTINI CARVALHO', 'Atendimento', 'sick', '2025-11-18', '2025-11-18', 'Exame médico.', '2025-11-13 14:57:31.991927', NULL, 'app', 13, '16:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (379, 'LUCAS ANTONIO BONFIM BELEM', 'Coordenação', 'personal', '2025-12-19', '2025-12-19', 'Folga pessoal', '2025-11-14 12:49:08.401072', NULL, 'app', 9, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (380, 'LUCAS ANTONIO BONFIM BELEM', 'Coordenação', 'personal', '2025-12-20', '2025-12-20', 'Folga pessoal', '2025-11-14 12:49:17.814823', NULL, 'app', 9, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (381, 'VINICIUS HENRIQUE GALLARDO SILVA', 'Criação', 'sick', '2025-11-17', '2025-11-17', 'Consulta Médica ', '2025-11-14 13:40:53.984519', NULL, 'app', 29, '16:30:00', '18:00:00', false);
INSERT INTO public.absences VALUES (382, 'MARINA BOTURA MATARAN', 'Revisão', 'sick', '2025-12-12', '2025-12-12', 'retorno consulta médico', '2025-11-18 18:18:15.461074', NULL, 'app', 23, '16:30:00', '18:00:00', false);
INSERT INTO public.absences VALUES (383, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-11-21', '2025-11-21', 'Retorno médico', '2025-11-19 19:40:37.782467', NULL, 'app', 26, '15:00:00', '16:30:00', false);
INSERT INTO public.absences VALUES (384, 'BEATRIZ CARDOSO DE SOUZA', 'Atendimento', 'sick', '2025-11-26', '2025-11-26', 'Exame médico', '2025-11-21 18:39:14.61501', NULL, 'app', 8, '08:00:00', '10:00:00', false);
INSERT INTO public.absences VALUES (385, 'Gustavo Crizel Nussbaum', 'Diretoria', 'personal', '2025-11-25', '2025-11-26', 'Compromisso Particular', '2025-11-23 23:02:58.191208', NULL, 'app', 31, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (386, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-11-26', '2025-11-26', 'CAP VISCARDI', '2025-11-24 18:40:40.466698', NULL, 'app', 15, '13:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (387, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2025-11-25', '2025-11-25', 'CAP GREEN AÇAÍ', '2025-11-24 18:41:23.495066', NULL, 'app', 15, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (388, 'MARIA EDUARDA MACIEL FERREIRA', 'Redação', 'external', '2025-11-25', '2025-11-25', 'Captação Green Açaí', '2025-11-25 12:24:41.691627', NULL, 'app', 22, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (389, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'personal', '2026-02-16', '2026-02-16', 'folga pessoal', '2025-11-26 12:57:35.450587', NULL, 'app', 26, '08:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (390, 'Allan Fernando Camillo da Silva', 'Atendimento', 'external', '2025-12-01', '2025-12-01', 'REUNIÃO DE ALINHAMENTO EKYTE E PLANEJAMENTO JANEIRO



 ', '2025-11-28 19:14:04.032722', NULL, 'app', 43, '14:00:00', '16:00:00', false);
INSERT INTO public.absences VALUES (391, 'Allan Fernando Camillo da Silva', 'Atendimento', 'sick', '2025-12-01', '2025-12-01', 'consulta com médico psiquiatra ', '2025-12-01 11:42:23.067084', NULL, 'app', 43, '17:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (392, 'Allan Fernando Camillo da Silva', 'Atendimento', 'external', '2025-12-04', '2025-12-04', '13:54 até 14:54
detran', '2025-12-01 11:51:11.056111', NULL, 'app', 43, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (395, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-12-04', '2025-12-04', 'consulta médica e exame', '2025-12-01 19:41:21.956759', '2025-12-03 15:24:15.444874', 'app', 19, '14:45:00', '17:30:00', false);
INSERT INTO public.absences VALUES (393, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'sick', '2025-12-16', '2025-12-16', 'Terapia', '2025-12-01 14:07:05.476336', NULL, 'app', 38, '15:30:00', '17:00:00', false);
INSERT INTO public.absences VALUES (378, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'personal', '2025-12-09', '2025-12-09', 'Compromisso pessoal', '2025-11-13 18:26:57.806086', '2025-12-02 19:32:05.16089', 'app', 38, '15:30:00', '17:00:00', false);
INSERT INTO public.absences VALUES (396, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'sick', '2025-11-25', '2025-11-25', 'consulta', '2025-12-02 19:48:48.326833', NULL, 'app', 38, '15:30:00', '17:00:00', false);
INSERT INTO public.absences VALUES (397, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-12-03', '2025-12-03', 'retorno médico', '2025-12-02 20:02:48.52579', NULL, 'app', 19, '11:15:00', '12:00:00', false);
INSERT INTO public.absences VALUES (398, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2025-12-15', '2025-12-15', 'dentista', '2025-12-08 13:45:36.323449', NULL, 'app', 19, '09:00:00', '09:30:00', false);
INSERT INTO public.absences VALUES (399, 'Júlia Barão de Castro', 'Criação', 'personal', '2025-12-11', '2025-12-11', 'Folga programada', '2025-12-09 12:18:16.460579', NULL, 'app', 46, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (400, 'Allan Fernando Camillo da Silva', 'Atendimento', 'external', '2025-12-11', '2025-12-11', 'reunião de sangosse presencial ', '2025-12-11 12:58:04.36069', NULL, 'app', 43, '10:00:00', '13:00:00', false);
INSERT INTO public.absences VALUES (402, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-12-17', '2025-12-17', 'Consulta médica', '2025-12-16 19:04:28.164024', NULL, 'app', 26, '08:00:00', '10:00:00', false);
INSERT INTO public.absences VALUES (403, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2025-12-18', '2025-12-18', 'exame médico', '2025-12-17 13:14:01.839979', NULL, 'app', 26, '09:00:00', '11:00:00', false);
INSERT INTO public.absences VALUES (404, 'MATEUS HENRIQUE DA ROSA', 'Redação', 'vacation', '2026-01-05', '2026-01-11', 'Férias', '2025-12-18 18:27:44.129231', NULL, 'app', 24, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (406, 'BEATRIZ CARDOSO DE SOUZA', 'Atendimento', 'external', '2026-01-06', '2026-01-06', 'Reunião com o cliente', '2026-01-05 19:27:17.679415', NULL, 'app', 8, '09:00:00', '11:00:00', false);
INSERT INTO public.absences VALUES (407, 'CLARA RYE KOIKE', 'Criação', 'vacation', '2026-01-12', '2026-01-12', 'VIAGEM PESSOAL', '2026-01-05 22:05:39.634541', '2026-01-05 22:06:45.832988', 'app', 10, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (415, 'CLARA RYE KOIKE', 'Criação', 'vacation', '2026-01-13', '2026-01-13', 'VIAGEM PESSOAL', '2026-01-05 22:06:55.751386', NULL, 'app', 10, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (409, 'CLARA RYE KOIKE', 'Criação', 'vacation', '2026-01-14', '2026-01-14', 'VIAGEM PESSOAL', '2026-01-05 22:05:50.556525', '2026-01-05 22:07:17.44241', 'app', 10, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (410, 'CLARA RYE KOIKE', 'Criação', 'vacation', '2026-01-15', '2026-01-15', 'VIAGEM PESSOAL', '2026-01-05 22:05:54.24948', '2026-01-05 22:07:22.168906', 'app', 10, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (411, 'CLARA RYE KOIKE', 'Criação', 'vacation', '2026-01-16', '2026-01-16', 'VIAGEM PESSOAL', '2026-01-05 22:06:01.106968', '2026-01-05 22:07:26.782144', 'app', 10, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (412, 'CLARA RYE KOIKE', 'Criação', 'vacation', '2026-01-17', '2026-01-17', 'VIAGEM PESSOAL', '2026-01-05 22:06:07.966133', '2026-01-05 22:07:34.397771', 'app', 10, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (413, 'CLARA RYE KOIKE', 'Criação', 'vacation', '2026-01-18', '2026-01-18', 'VIAGEM PESSOAL', '2026-01-05 22:06:12.577501', '2026-01-05 22:07:40.159289', 'app', 10, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (414, 'CLARA RYE KOIKE', 'Criação', 'vacation', '2026-01-19', '2026-01-19', 'VIAGEM PESSOAL', '2026-01-05 22:06:20.603624', '2026-01-05 22:07:44.725844', 'app', 10, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (416, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2026-01-07', '2026-01-07', 'exame médico', '2026-01-06 19:07:45.081536', NULL, 'app', 26, '08:00:00', '10:00:00', false);
INSERT INTO public.absences VALUES (417, 'Matheus Giovany Nascimento', 'Atendimento', 'sick', '2026-01-13', '2026-01-13', 'Procedimento odontológico.', '2026-01-07 16:52:27.919095', '2026-01-07 16:52:48.048171', 'app', 45, '09:00:00', '10:00:00', false);
INSERT INTO public.absences VALUES (419, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2026-01-08', '2026-01-08', 'consulta médica', '2026-01-07 19:21:01.016036', NULL, 'app', 19, '09:45:00', '11:30:00', false);
INSERT INTO public.absences VALUES (420, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2026-01-15', '2026-01-15', 'endoscopia', '2026-01-08 15:01:22.47147', NULL, 'app', 19, '08:00:00', '14:00:00', false);
INSERT INTO public.absences VALUES (421, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2026-01-13', '2026-01-13', 'exame médico', '2026-01-08 18:13:27.441497', NULL, 'app', 19, '09:00:00', '09:30:00', false);
INSERT INTO public.absences VALUES (422, 'LUCAS ANTONIO BONFIM BELEM', 'Coordenação', 'sick', '2026-01-13', '2026-01-13', 'Soltura muscular', '2026-01-12 11:41:13.06316', NULL, 'app', 9, '10:30:00', '14:00:00', false);
INSERT INTO public.absences VALUES (423, 'BEATRIZ CARDOSO DE SOUZA', 'Atendimento', 'sick', '2026-01-19', '2026-01-19', 'Consulta médica', '2026-01-12 13:33:41.965686', NULL, 'app', 8, '10:40:00', '13:00:00', false);
INSERT INTO public.absences VALUES (424, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'sick', '2026-01-13', '2026-01-13', 'Consulta psicológica ', '2026-01-12 14:59:38.018369', NULL, 'app', 38, '15:30:00', '17:00:00', false);
INSERT INTO public.absences VALUES (425, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'sick', '2026-01-14', '2026-01-14', 'Dentista', '2026-01-12 15:00:04.901347', NULL, 'app', 38, '13:30:00', '14:30:00', false);
INSERT INTO public.absences VALUES (426, 'Paulo Henrique De Almeida Alves', 'Atendimento', 'personal', '2026-01-12', '2026-01-12', 'Compromisso pessoal!', '2026-01-12 15:16:38.715748', NULL, 'app', 42, '17:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (427, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'personal', '2026-01-12', '2026-01-12', 'Compromisso pessoal
', '2026-01-12 15:17:01.768358', NULL, 'app', 38, '16:30:00', '17:00:00', false);
INSERT INTO public.absences VALUES (428, 'Paulo Henrique De Almeida Alves', 'Atendimento', 'external', '2026-01-16', '2026-01-16', 'Captação Always On Fevereiro. Captação será em Cambé, na Dog King de lá.', '2026-01-12 20:11:28.49252', NULL, 'app', 42, '10:00:00', '16:00:00', false);
INSERT INTO public.absences VALUES (429, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'external', '2026-01-16', '2026-01-16', 'Captação Always On Fevereiro. Captação será em Cambé, na Dog King de lá.', '2026-01-12 20:21:01.976291', NULL, 'app', 38, '10:00:00', '16:00:00', false);
INSERT INTO public.absences VALUES (430, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'personal', '2026-01-20', '2026-01-20', 'Detran', '2026-01-14 17:58:42.758187', NULL, 'app', 15, '09:00:00', '11:30:00', false);
INSERT INTO public.absences VALUES (431, 'Júlia Barão de Castro', 'Criação', 'sick', '2026-01-15', '2026-01-15', 'Consulta psiquiátrica.', '2026-01-15 12:27:11.73262', NULL, 'app', 46, '14:00:00', '16:30:00', false);
INSERT INTO public.absences VALUES (418, 'Matheus Giovany Nascimento', 'Atendimento', 'sick', '2026-01-20', '2026-01-20', 'Procedimento odontológico.', '2026-01-07 16:53:40.146434', '2026-01-15 14:27:15.903246', 'app', 45, '09:00:00', '10:30:00', false);
INSERT INTO public.absences VALUES (434, 'Matheus Giovany Nascimento', 'Atendimento', 'personal', '2026-02-16', '2026-02-16', 'Folga pessoal - Banco de Horas', '2026-01-16 12:12:35.85468', NULL, 'app', 45, '09:00:00', '16:00:00', false);
INSERT INTO public.absences VALUES (435, 'Matheus Giovany Nascimento', 'Atendimento', 'personal', '2026-02-17', '2026-02-17', 'Folga Pessoal - Banco de Horas', '2026-01-16 12:13:06.504177', NULL, 'app', 45, '09:00:00', '16:00:00', false);
INSERT INTO public.absences VALUES (436, 'Murilo Santos Sena Pereira', 'Criação', 'personal', '2026-01-19', '2026-01-19', 'Folga Programada', '2026-01-16 20:10:07.309187', NULL, 'app', 35, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (437, 'LUCAS ANTONIO BONFIM BELEM', 'Coordenação', 'personal', '2026-02-06', '2026-02-10', 'folga programada', '2026-01-16 20:12:00.433633', NULL, 'app', 9, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (438, 'José Augusto Dias Diamante', 'Criação', 'vacation', '2026-02-09', '2026-02-20', 'Dias de folga relativo as férias do fim do ano (estava de plantão)', '2026-01-16 20:12:51.230833', NULL, 'app', 39, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (439, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'sick', '2026-01-27', '2026-01-27', 'consulta psicológica', '2026-01-20 12:50:03.829267', NULL, 'app', 38, '15:30:00', '17:00:00', false);
INSERT INTO public.absences VALUES (440, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2026-01-21', '2026-01-21', 'exame médico ', '2026-01-20 12:50:07.985537', NULL, 'app', 26, '10:30:00', '12:00:00', false);
INSERT INTO public.absences VALUES (441, 'BEATRIZ CARDOSO DE SOUZA', 'Atendimento', 'sick', '2026-01-21', '2026-01-21', 'Dentista', '2026-01-20 20:45:45.900862', NULL, 'app', 8, '13:00:00', '14:30:00', false);
INSERT INTO public.absences VALUES (442, 'MARIA EDUARDA MACIEL FERREIRA', 'Redação', 'sick', '2026-01-21', '2026-01-21', 'Consulta médica', '2026-01-21 12:41:05.608508', NULL, 'app', 22, '17:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (443, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2026-01-28', '2026-01-28', 'Captação em Marvi', '2026-01-21 14:10:04.162628', '2026-01-21 14:10:17.78401', 'app', 15, '09:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (444, 'FRANCIELLI CRISTINI CARVALHO', 'Atendimento', 'external', '2026-01-29', '2026-01-29', 'Viagem para Londrina.', '2026-01-21 15:41:37.894965', NULL, 'app', 13, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (445, 'BEATRIZ CARDOSO DE SOUZA', 'Atendimento', 'sick', '2026-02-02', '2026-02-02', 'Dentista', '2026-01-21 17:34:44.891954', NULL, 'app', 8, '14:45:00', '16:45:00', false);
INSERT INTO public.absences VALUES (446, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'personal', '2026-04-07', '2026-04-07', 'audiência on-line', '2026-01-23 12:44:36.89783', NULL, 'app', 19, '14:00:00', '14:30:00', false);
INSERT INTO public.absences VALUES (449, 'MARIA EDUARDA MACIEL FERREIRA', 'Redação', 'external', '2026-01-28', '2026-01-28', 'Gravação MARVI', '2026-01-26 20:50:00.80111', '2026-01-26 20:50:36.87654', 'app', 22, '09:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (448, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2026-01-26', '2026-01-26', 'consulta médica', '2026-01-23 20:22:38.154105', NULL, 'app', 19, '09:00:00', '09:30:00', false);
INSERT INTO public.absences VALUES (433, 'Allan Fernando Camillo da Silva', 'Atendimento', 'external', '2026-01-26', '2026-01-26', 'reunião no sescap - planejamento ', '2026-01-16 12:09:27.81734', '2026-01-26 14:48:42.818735', 'app', 43, '14:00:00', '16:30:00', false);
INSERT INTO public.absences VALUES (450, 'MATEUS HENRIQUE DA ROSA', 'Redação', 'external', '2026-01-28', '2026-01-28', 'Captação na Marvi', '2026-01-26 20:50:08.831864', NULL, 'app', 24, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (451, 'MARINA BOTURA MATARAN', 'Revisão', 'sick', '2026-01-27', '2026-01-27', 'acompanhante em consulta médica de dependente [mãe]', '2026-01-27 00:35:53.263056', NULL, 'app', 23, '08:00:00', '11:30:00', false);
INSERT INTO public.absences VALUES (453, 'Allan Fernando Camillo da Silva', 'Atendimento', 'sick', '2026-01-30', '2026-01-30', 'consulta médica esposa', '2026-01-29 19:55:00.281212', NULL, 'app', 43, '14:00:00', '16:00:00', false);
INSERT INTO public.absences VALUES (454, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2026-01-30', '2026-01-30', 'Cap Viscardi', '2026-01-30 16:27:47.917702', NULL, 'app', 15, '14:00:00', '17:00:00', false);
INSERT INTO public.absences VALUES (456, 'KARINA BREVE DE BARROS', 'Mídia', 'personal', '2026-02-04', '2026-02-04', 'Folga Pessoal', '2026-01-30 17:53:54.19276', '2026-01-30 17:54:48.446904', 'app', 20, '13:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (457, 'KARINA BREVE DE BARROS', 'Mídia', 'personal', '2026-02-02', '2026-02-02', 'Folga Pessoal', '2026-01-30 17:55:33.837477', NULL, 'app', 20, '08:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (432, 'BEATRIZ CARDOSO DE SOUZA', 'Atendimento', 'sick', '2026-03-02', '2026-03-02', 'Oftalmo', '2026-01-15 17:40:12.699751', '2026-01-30 20:15:21.234296', 'app', 8, '09:30:00', '13:00:00', false);
INSERT INTO public.absences VALUES (458, 'Gleisiane Leite de Brito', 'Criação', 'personal', '2026-02-05', '2026-02-05', 'Folga pessoal', '2026-01-30 20:16:02.327238', NULL, 'app', 40, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (459, 'Gleisiane Leite de Brito', 'Criação', 'personal', '2026-02-06', '2026-02-06', 'Folga pessoal', '2026-01-30 20:16:12.974049', NULL, 'app', 40, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (460, 'Allan Fernando Camillo da Silva', 'Atendimento', 'personal', '2026-03-06', '2026-03-06', 'Banco de horas', '2026-02-02 12:46:06.678078', NULL, 'app', 43, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (461, 'Allan Fernando Camillo da Silva', 'Atendimento', 'personal', '2026-03-06', '2026-03-06', 'banco de horas
', '2026-02-02 12:46:29.586083', NULL, 'app', 43, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (462, 'Allan Fernando Camillo da Silva', 'Atendimento', 'personal', '2026-03-09', '2026-03-09', 'banco de horas', '2026-02-02 12:47:12.59476', NULL, 'app', 43, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (463, 'Allan Fernando Camillo da Silva', 'Atendimento', 'external', '2026-02-09', '2026-02-09', 'captação de reels - sescap', '2026-02-02 20:13:58.650304', NULL, 'app', 43, '09:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (465, 'Allan Fernando Camillo da Silva', 'Atendimento', 'external', '2026-02-11', '2026-02-11', 'captação reels com advogado', '2026-02-03 19:29:37.068652', NULL, 'app', 43, '14:00:00', '17:00:00', false);
INSERT INTO public.absences VALUES (464, 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 'external', '2026-02-11', '2026-02-11', 'Cap para SESCAP LDR', '2026-02-02 21:22:28.891744', '2026-02-03 19:33:37.728931', 'app', 15, '14:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (466, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'sick', '2026-02-10', '2026-02-10', 'consulta psicóloga ', '2026-02-04 12:52:51.554382', NULL, 'app', 38, '15:30:00', '17:00:00', false);
INSERT INTO public.absences VALUES (467, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'personal', '2026-02-12', '2026-02-12', 'folga pessoal', '2026-02-04 12:53:34.361778', NULL, 'app', 38, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (468, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'personal', '2026-02-13', '2026-02-13', 'folga pessoal', '2026-02-04 12:53:55.508096', NULL, 'app', 38, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (469, 'BEATRIZ CARDOSO DE SOUZA', 'Atendimento', 'sick', '2026-02-06', '2026-02-06', 'Consulta médica', '2026-02-04 18:55:19.506644', NULL, 'app', 8, '08:00:00', '10:00:00', false);
INSERT INTO public.absences VALUES (470, 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 'sick', '2026-05-04', '2026-05-04', 'nutricionista', '2026-02-04 19:01:53.937364', NULL, 'app', 26, '11:50:00', '13:00:00', false);
INSERT INTO public.absences VALUES (471, 'NADIA DORETO DE ANDRADE', 'Atendimento', 'sick', '2026-02-11', '2026-02-11', 'Médico', '2026-02-06 13:29:03.046944', NULL, 'app', 25, '09:40:00', '10:40:00', false);
INSERT INTO public.absences VALUES (472, 'JOSYELLE BONFANTE CURTI', 'Revisão', 'sick', '2026-02-10', '2026-02-10', 'consulta médica', '2026-02-09 20:22:52.250841', NULL, 'app', 19, '10:45:00', '12:00:00', false);
INSERT INTO public.absences VALUES (473, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'personal', '2026-02-11', '2026-02-11', 'folga pessoal', '2026-02-10 18:00:13.93801', NULL, 'app', 38, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (474, 'Paulo Henrique De Almeida Alves', 'Atendimento', 'external', '2026-02-11', '2026-02-11', 'Captação Dog King | Always On Março', '2026-02-11 12:01:18.197872', NULL, 'app', 42, '09:30:00', '16:00:00', false);
INSERT INTO public.absences VALUES (475, 'MATEUS HENRIQUE DA ROSA', 'Redação', 'personal', '2026-02-16', '2026-02-19', 'folga pessoal', '2026-02-12 12:14:24.471786', NULL, 'app', 24, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (476, 'Murilo Santos Sena Pereira', 'Criação', 'vacation', '2026-03-09', '2026-03-22', 'Férias', '2026-02-18 12:54:45.939484', NULL, 'app', 35, '00:00:00', '23:59:59', true);
INSERT INTO public.absences VALUES (477, 'Camily Vitória Bonfim de Lana', 'Atendimento', 'sick', '2026-02-19', '2026-02-19', 'Dentista', '2026-02-19 13:35:42.462856', NULL, 'app', 38, '14:30:00', '15:10:00', false);
INSERT INTO public.absences VALUES (478, 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 'sick', '2026-03-03', '2026-03-03', 'Consulta médica', '2026-02-20 18:33:30.716985', NULL, 'app', 6, '08:30:00', '10:00:00', false);
INSERT INTO public.absences VALUES (479, 'Allan Fernando Camillo da Silva', 'Atendimento', 'personal', '2026-02-20', '2026-02-20', 'descontar banco de hrs ', '2026-02-20 19:11:42.730509', NULL, 'app', 43, '17:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (480, 'KARINA BREVE DE BARROS', 'Mídia', 'personal', '2026-02-24', '2026-02-24', 'Folga Pessoal', '2026-02-20 20:01:52.870093', NULL, 'app', 20, '13:00:00', '18:00:00', false);
INSERT INTO public.absences VALUES (481, 'KARINA BREVE DE BARROS', 'Mídia', 'personal', '2026-03-03', '2026-03-03', 'Folga Pessoal', '2026-02-20 20:02:54.624044', NULL, 'app', 20, '08:00:00', '12:00:00', false);
INSERT INTO public.absences VALUES (482, 'NICOLAS CARDOSO DA SILVA', 'Criação', 'personal', '2026-02-23', '2026-02-23', 'viagem agendada', '2026-02-20 20:11:38.024218', NULL, 'app', 28, '00:00:00', '23:59:59', true);


--
-- TOC entry 3384 (class 0 OID 34832)
-- Dependencies: 218
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.roles VALUES (1, 'admin', 'Administrador com acesso completo ao sistema', '2025-03-08 04:51:36.091385');
INSERT INTO public.roles VALUES (2, 'user', 'Usuário padrão que gerencia apenas suas próprias ausências', '2025-03-08 04:51:36.091385');


--
-- TOC entry 3386 (class 0 OID 34844)
-- Dependencies: 220
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.users VALUES (12, 'fernandopasini@ygom.com.br', 'fernandopasini@ygom.com.br', '$2b$10$GaeTcxbLMQLQkf7dPdRVXuGL1JT1domNNlQYf20XiLONF6TqBycwy', 'FERNANDO PASINI', 'Comercial', 2, '2025-10-13 15:20:46.98862', true, '2025-03-10 00:21:59.029534', '2025-04-29 14:16:58.002657');
INSERT INTO public.users VALUES (6, 'ariadne@ygom.com.br', 'ariadne@ygom.com.br', '$2b$10$kM6/ze3qIGCMZoLrZ6YhBOllPgZI4ytpN9nSk0IksP4qdN.o/W1x6', 'ARIADNE BATISTA GONÇALVES', 'Atendimento', 2, '2026-02-20 18:31:51.410081', true, '2025-03-10 00:21:58.701351', '2025-03-10 00:24:18.590017');
INSERT INTO public.users VALUES (3, 'anajulia@ygom.com.br', 'anajulia@ygom.com.br', '$2b$10$noAuLJHhZV91RzhGzxrDmeYJC7FPJa9W8bJSNWjJx8MCNKUPm1SKa', 'ANA JULIA CRISTIANO', 'Atendimento', 2, '2025-08-11 12:28:35.2809', false, '2025-03-10 00:21:58.528188', '2025-09-03 03:19:14.968712');
INSERT INTO public.users VALUES (20, 'karina@ygom.com.br', 'karina@ygom.com.br', '$2b$10$AUaf.X2/KVHHXT6bSTzBTe2YpMF583MaE2nAzEFeQ.zdKkNUeBfWu', 'KARINA BREVE DE BARROS', 'Mídia', 2, '2026-02-20 20:01:07.606903', true, '2025-03-10 00:21:59.462705', '2025-03-10 00:23:35.563009');
INSERT INTO public.users VALUES (7, 'beatrizferreira@ygom.com.br', 'beatrizferreira@ygom.com.br', '$2b$10$8CCn/rYWgFB1Cq38mn6YK.v0avRjK.SBivdtfx1Ikr24bDbGCh04K', 'BEATRIZ DE PAULA FERREIRA', 'Atendimento', 2, '2025-08-01 14:46:22.715582', false, '2025-03-10 00:21:58.756066', '2025-09-03 03:19:25.893017');
INSERT INTO public.users VALUES (13, 'francielli@ygom.com.br', 'francielli@ygom.com.br', '$2b$10$EbgbeQR3G69zrDUNh5J6BewQFtNBEAmzr6IyQ9LOHtXHTlatWBkXi', 'FRANCIELLI CRISTINI CARVALHO', 'Atendimento', 2, '2026-01-21 15:41:17.769643', true, '2025-03-10 00:21:59.083928', '2025-09-04 12:30:48.848181');
INSERT INTO public.users VALUES (25, 'nadia@ygom.com.br', 'nadia@ygom.com.br', '$2b$10$yX0mm2DJ0frWcBMx4QB66uK9WIlDKK95jy38P4W23GljUtth9vDVm', 'NADIA DORETO DE ANDRADE', 'Atendimento', 2, '2026-02-06 13:26:05.901429', true, '2025-03-10 00:21:59.730667', NULL);
INSERT INTO public.users VALUES (15, 'glauber@ygom.com.br', 'glauber@ygom.com.br', '$2b$10$bi3DdEoAjHxWqlt3pT2eSOPP5T5268y6hQRlxPQv/ZstdAIvLCPjG', 'GLAUBER TASSIANO TEIXEIRA', 'Mobile', 2, '2026-02-09 12:50:12.453685', true, '2025-03-10 00:21:59.192342', NULL);
INSERT INTO public.users VALUES (19, 'josyelle@ygom.com.br', 'josyelle@ygom.com.br', '$2b$10$b6aLLwzXezRbwB/Fq7sD/.JBa/kZ53rx1ndJj0OyPYoUNBV59pcqi', 'JOSYELLE BONFANTE CURTI', 'Revisão', 2, '2026-02-09 20:22:25.397563', true, '2025-03-10 00:21:59.408876', '2025-04-11 20:36:02.319491');
INSERT INTO public.users VALUES (4, 'anajuliamedeiros@ygom.com.br', 'anajuliamedeiros@ygom.com.br', '$2b$10$1zGkmrUXQ08hKMA46jQsMukVpK8rlaIzg0dhSfoVXprHTD/Yw9lQi', 'ANA JULIA CARDOZO DE MEDEIROS', 'Criação', 2, NULL, false, '2025-03-10 00:21:58.590782', '2025-05-20 12:45:36.454696');
INSERT INTO public.users VALUES (10, 'clara@ygom.com.br', 'clara@ygom.com.br', '$2b$10$Owol8mTRR28JJ/mrvIuQZOPOB9OZWQwnz2cedApaKFkljkoc9qnBG', 'CLARA RYE KOIKE', 'Criação', 2, '2026-01-05 22:05:03.395365', true, '2025-03-10 00:21:58.917796', '2025-03-10 00:22:37.525047');
INSERT INTO public.users VALUES (21, 'luciana@ygom.com.br', 'luciana@ygom.com.br', '$2b$10$7iPbU7nq5yvH9rcKOfUTxOjoemvXlLsiqJOmW/x8CwsyOzQQYPktu', 'LUCIANA BETONI PAVANELLO', 'Administrativo', 2, NULL, true, '2025-03-10 00:21:59.516025', NULL);
INSERT INTO public.users VALUES (22, 'mariaeduarda@ygom.com.br', 'mariaeduarda@ygom.com.br', '$2b$10$1NqtzATInTzDwy93KtMDausUpWB5r/ppwFQRGEvNIUXYcp0NihJ7O', 'MARIA EDUARDA MACIEL FERREIRA', 'Redação', 2, '2026-01-26 20:49:32.820376', true, '2025-03-10 00:21:59.570094', '2025-03-10 00:23:27.452939');
INSERT INTO public.users VALUES (11, 'edy@ygom.com.br', 'edy@ygom.com.br', '$2b$10$7S4rYjbGmkaely9CPC1tJu/hBpaEtCST/2C.FwH9f3EEGiEflUl5u', 'EDYLEIDE RODRIGUES VIEIRA DOS SANTOS', 'Coordenação', 1, '2026-01-06 03:22:34.492783', true, '2025-03-10 00:21:58.974141', '2025-03-10 01:37:14.988381');
INSERT INTO public.users VALUES (17, 'jessica@ygom.com.br', 'jessica@ygom.com.br', '$2b$10$BHeDznXsxcygdBYoDthF.OiF3aoNliB4LqKLTYHhMyFmvcVxTedOu', 'JESSICA SAYURI KAZUMA', 'Criação', 2, '2025-04-24 11:29:28.299476', false, '2025-03-10 00:21:59.300645', '2025-05-23 21:34:52.567507');
INSERT INTO public.users VALUES (9, 'belem@ygom.com.br', 'belem@ygom.com.br', '$2b$10$ff8Xxr.7lKICqZ44hcTUSeWxbg7QtjqqOoQQWkNjFh0XzWtRlD3Cy', 'LUCAS ANTONIO BONFIM BELEM', 'Coordenação', 1, '2026-01-16 20:10:23.271741', true, '2025-03-10 00:21:58.864025', '2025-03-25 14:29:21.219962');
INSERT INTO public.users VALUES (24, 'mateushenrique@ygom.com.br', 'mateushenrique@ygom.com.br', '$2b$10$KzfHBykgPpbQMXV8GI5EZOsfSiumKhIBtaWW5IrvI545PN2L4Csnq', 'MATEUS HENRIQUE DA ROSA', 'Redação', 2, '2026-02-12 12:13:12.943718', true, '2025-03-10 00:21:59.677314', '2025-03-10 00:23:13.76162');
INSERT INTO public.users VALUES (2, 'teste@teste.com.br', 'teste@teste.com.br', '$2b$10$8GLLvJXVMFJhyVrwwXXrtu6WSIWcLLU3kUwGPNf7T4Lm51RLp26pO', 'Teste da Silva', 'MKT', 2, '2025-03-08 20:34:06.54217', false, '2025-03-08 05:54:15.794227', '2025-03-10 01:37:36.973458');
INSERT INTO public.users VALUES (1, 'admin', 'gustavo@grupoygom.com.br', '$2b$10$F5m9JtiqwY14Ic2.bRdnDeaaRvtvTfbp9yb0pmBR1oFmGLAYd00da', 'Administrador do Sistema', NULL, 1, '2025-03-09 20:34:47.630846', false, '2025-03-08 04:51:36.093017', '2025-03-10 01:38:02.966647');
INSERT INTO public.users VALUES (23, 'marina@ygom.com.br', 'marina@ygom.com.br', '$2b$10$14nZAaLkBPHVQewlzzxF6.36EkYRizXI4iQMAnQHLisw0hV5U3aYO', 'MARINA BOTURA MATARAN', 'Revisão', 2, '2026-01-27 00:34:27.131439', true, '2025-03-10 00:21:59.623449', '2025-03-10 00:23:22.887643');
INSERT INTO public.users VALUES (18, 'jose@ygom.com.br', 'jose@ygom.com.br', '$2b$10$mRj5w.v0SXjfWoNxFlGvvu/kZHZ3uAnO2ojkAMcg0I8ATh0Z/obB.', 'JOSE APARECIDO SARAFIM JUNIOR', 'Criação', 2, NULL, false, '2025-03-10 00:21:59.354732', '2025-08-05 04:21:57.699385');
INSERT INTO public.users VALUES (14, 'gabrielfranco@ygom.com.br', 'gabrielfranco@ygom.com.br', '$2b$10$tthki8S3LL0QDF44GIQvBObAP.iwMP41zlNMicPV/WTTzl2iCyH02', 'GABRIEL SILVEIRA FRANCO', 'Redação', 2, '2025-06-09 14:08:12.509066', true, '2025-03-10 00:21:59.138136', '2025-03-10 00:23:53.488281');
INSERT INTO public.users VALUES (16, 'gustavoalves@ygom.com.br', 'gustavoalves@ygom.com.br', '$2b$10$rSibWX4/WdmNVNwJu/FUFujZ7.9.UhknjFazmhZz.5cbBUpy.DvPO', 'GUSTAVO ALVES FERMINO', 'Mídia', 2, '2026-02-18 12:51:01.901682', true, '2025-03-10 00:21:59.24638', '2025-03-10 00:23:49.33559');
INSERT INTO public.users VALUES (26, 'nathalia@ygom.com.br', 'nathalia@ygom.com.br', '$2b$10$shLb30LLPXdkBWTbqAObfONV.2VurSQzf/y7b5mrRa4vfcP4b.rpK', 'NATHALIA OLIVEIRA GONÇALVES', 'Atendimento', 2, '2026-02-18 19:03:41.360195', true, '2025-03-10 00:21:59.785265', '2025-03-10 00:24:27.455883');
INSERT INTO public.users VALUES (5, 'analuiza@ygom.com.br', 'analuiza@ygom.com.br', '$2b$10$nHOgnpQNJIGO1Q3a/63Uwuktkia1sHDShgnMwg1Hwg9F3rz0sA.6C', 'ANA LUIZA MORETI DOS SANTOS', 'Administrativo', 2, '2025-06-30 11:55:43.10121', false, '2025-03-10 00:21:58.647185', '2025-07-01 02:40:34.646437');
INSERT INTO public.users VALUES (8, 'beatrizsouza@ygom.com.br', 'beatrizsouza@ygom.com.br', '$2b$10$CpClkEHu6/hn/RwVdkXZGetKG5ok2QN.bekhhlzKP/QPBGEEAHKXS', 'BEATRIZ CARDOSO DE SOUZA', 'Atendimento', 2, '2026-02-04 18:54:30.22464', true, '2025-03-10 00:21:58.809922', NULL);
INSERT INTO public.users VALUES (42, 'paulo@ygom.com.br', 'paulo@ygom.com.br', '$2b$10$Mc24ZRbn7ZfY/0cfp6bk4uIBorXNTgL8OZzxxlazlB75EXtOqHLAm', 'Paulo Henrique De Almeida Alves', 'Atendimento', 2, '2026-02-10 17:34:24.01978', true, '2025-08-05 04:22:30.51277', NULL);
INSERT INTO public.users VALUES (45, 'matheusgiovany@ygom.com.br', 'matheusgiovany@ygom.com.br', '$2b$10$2tmhBQEZ5sFRMaQsaFx/x.WD6tQq8F5c2055MvyPvawhTjEwASzSe', 'Matheus Giovany Nascimento', 'Atendimento', 2, '2026-02-16 03:46:41.687308', true, '2025-10-16 14:49:05.368629', '2025-10-23 14:46:54.802084');
INSERT INTO public.users VALUES (30, 'wagner@ygom.com.br', 'wagner@ygom.com.br', '$2b$10$CmsB/ptXzn2cnVRosIaJGu0K9ZD2Q7KMNFgTX4Q6dnqqhrLDPuItu', 'WAGNER FLORA', 'Atendimento', 1, '2025-08-18 15:16:45.529147', true, '2025-03-10 00:22:00.002257', '2025-03-25 14:29:37.290569');
INSERT INTO public.users VALUES (34, 'izabella@ygom.com.br', 'izabella@ygom.com.br', '$2b$10$MI9v/JiDpJ/eJ2eNNSMcU.EtV/uPQD622FTqhh0iEAATI8apz3Gly', 'Izabella Matheus Castilho', 'Criação', 2, '2025-05-13 11:27:40.958477', false, '2025-05-09 14:23:27.513633', '2025-07-23 15:11:50.638872');
INSERT INTO public.users VALUES (40, 'gleisiane@ygom.com.br', 'gleisiane@ygom.com.br', '$2b$10$CxweMZ8WRmc.z.1W9qXHeOJUc5a4qEIjv/nhl2u/fAzWjmn/YdDpu', 'Gleisiane Leite de Brito', 'Criação', 2, '2026-01-30 20:15:26.334028', true, '2025-07-23 15:12:18.618928', NULL);
INSERT INTO public.users VALUES (41, 'alisson@ygom.com.br', 'alisson@ygom.com.br', '$2b$10$tJt8fO2SWVozCcPoKOjq0uRDLr2gzH/g3cqWYB4J96ngplbZFMNQW', 'Alisson Almagro', 'Criação', 2, NULL, true, '2025-07-23 15:12:38.304553', NULL);
INSERT INTO public.users VALUES (35, 'murilo@ygom.com.br', 'murilo@ygom.com.br', '$2b$10$m/Mp6Ce.GQyPxQBxUQKzuOWiEpMkeCzK2Rnbc1MTpkRXlZZMiwIkG', 'Murilo Santos Sena Pereira', 'Criação', 2, '2026-02-18 12:54:10.442314', true, '2025-05-19 06:59:20.214998', NULL);
INSERT INTO public.users VALUES (38, 'camily@ygom.com.br', 'camily@ygom.com.br', '$2b$10$uTb0Py6QfSNGF8mu9.SkOOKSDY2gCSurwEDrbPuCkrdbshBQgvYg2', 'Camily Vitória Bonfim de Lana', 'Atendimento', 2, '2026-02-19 13:34:49.501974', true, '2025-07-01 03:22:33.116923', '2025-07-01 03:23:07.755261');
INSERT INTO public.users VALUES (27, 'naytiara@ygom.com.br', 'naytiara@ygom.com.br', '$2b$10$JXRzKZ04pE0JkkNyBq43fexfctXp2JhsRwyT/M9YEV8dkGcwzYZJq', 'NAYTIARA VERTEIRO FLORENCIO', 'Criação', 2, NULL, false, '2025-03-10 00:21:59.839285', '2025-06-12 05:11:13.174901');
INSERT INTO public.users VALUES (33, 'larissa@ygom.com.br', 'larissa@ygom.com.br', '$2b$10$o4tufnB717Bg/3JSpefnQ.mk6HazGI5wVrvlsTeZmHCFSOnBwE6De', 'Larissa De Miranda Castro', 'Criação', 2, NULL, false, '2025-04-10 20:05:12.690369', '2025-06-12 05:11:34.60103');
INSERT INTO public.users VALUES (37, 'mariana@ygom.com.br', 'mariana@ygom.com.br', '$2b$10$kIjgLoPLgPUtHPGbrmhh4.4vORSNie4P7OoVOtINhKjK5fZW8b3hi', 'Mariana Vieira Leandro', 'Criação', 2, '2025-05-27 15:02:13.47482', false, '2025-05-23 21:34:45.150876', '2025-06-12 05:11:39.768787');
INSERT INTO public.users VALUES (43, 'allan@ygom.com.br', 'allan@ygom.com.br', '$2b$10$hJ.Nz1sHyto4vLQgA.a.0.4gR1NDq8JkMbc3QIah6CR1gvm2SuSpi', 'Allan Fernando Camillo da Silva', 'Atendimento', 2, '2026-02-20 19:10:51.490854', true, '2025-10-09 03:18:15.152168', NULL);
INSERT INTO public.users VALUES (46, 'julia@ygom.com.br', 'julia@ygom.com.br', '$2b$10$Iu0sHr5tGKUKQSjWVP4/0OtL4WkI9sTW.7ut9HFpA24FZgl8lPP/i', 'Júlia Barão de Castro', 'Criação', 2, '2026-01-15 12:23:12.246485', true, '2025-10-16 14:49:26.258741', NULL);
INSERT INTO public.users VALUES (44, 'tatiana@ygom.com.br', 'tatiana@ygom.com.br', '$2b$10$gjD2wvkgumx0K43tgjRM8u.EIe4ix1/sCWuhva1Iy2QQEOYZfqAyG', 'Tatiana Saori Hayashi', 'Criação', 2, '2025-10-17 17:13:39.679281', true, '2025-10-16 14:48:44.631703', NULL);
INSERT INTO public.users VALUES (36, 'thiago@ygom.com.br', 'thiago@ygom.com.br', '$2b$10$OmncytVD8D1C3iOdE3GMIe.dXasjv1Xej/0Gt8exf3Oi11/0yP1R6', 'Thiago Henrique Fujimoto', 'Criação', 2, '2025-10-21 17:31:57.521063', true, '2025-05-19 19:34:30.99522', NULL);
INSERT INTO public.users VALUES (28, 'nicolas@ygom.com.br', 'nicolas@ygom.com.br', '$2b$10$Koz3pSQdn64tQBhiCC.9yuc/MyZKK5UxBd7Y.MHGKyLXqFKwnNN9K', 'NICOLAS CARDOSO DA SILVA', 'Criação', 2, '2026-02-20 20:11:00.173988', true, '2025-03-10 00:21:59.894767', '2025-03-10 00:23:00.400779');
INSERT INTO public.users VALUES (31, 'gustavo@ygom.com.br', 'gustavo@ygom.com.br', '$2b$10$S/MnRvl2.BhaAdREC/7V5uwu7pXFhaMJRGqb76bPQN6MkMUiGZBdG', 'Gustavo Crizel Nussbaum', 'Diretoria', 1, '2026-02-21 21:47:57.770086', true, '2025-03-10 00:25:50.595139', NULL);
INSERT INTO public.users VALUES (39, 'josediamante@ygom.com.br', 'josediamante@ygom.com.br', '$2b$10$lM9V9x5ZCerkL5IZIpkO3erXzssgevkyz/jGycb8lBX44n/tVKBui', 'José Augusto Dias Diamante', 'Criação', 2, '2026-01-16 20:11:45.092486', true, '2025-07-01 03:22:56.488941', NULL);
INSERT INTO public.users VALUES (32, 'karinanakamura@ygom.com.br', 'karinanakamura@ygom.com.br', '$2b$10$z12DLSrSoMRwiSOddNAXHuYpS.viiXkWqcDOHxWiigNZTUXSfarFS', 'Karina Satomi Nakamura', 'Criação', 2, '2025-09-03 17:56:38.77185', false, '2025-04-02 14:06:49.277039', '2025-10-09 03:17:38.427802');
INSERT INTO public.users VALUES (29, 'vinicius@ygom.com.br', 'vinicius@ygom.com.br', '$2b$10$p9sywx5tNQf1ZFPqsDIN4.V.KSMJCqiZ99b8wUp3nUZtmBQmpEbQW', 'VINICIUS HENRIQUE GALLARDO SILVA', 'Criação', 2, '2025-11-14 13:40:09.715901', true, '2025-03-10 00:21:59.948291', '2025-03-10 00:23:05.815044');


--
-- TOC entry 3395 (class 0 OID 0)
-- Dependencies: 215
-- Name: absences_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.absences_id_seq', 482, true);


--
-- TOC entry 3396 (class 0 OID 0)
-- Dependencies: 217
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.roles_id_seq', 2, true);


--
-- TOC entry 3397 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 46, true);


--
-- TOC entry 3225 (class 2606 OID 34830)
-- Name: absences absences_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.absences
    ADD CONSTRAINT absences_pkey PRIMARY KEY (id);


--
-- TOC entry 3227 (class 2606 OID 34842)
-- Name: roles roles_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_name_key UNIQUE (name);


--
-- TOC entry 3229 (class 2606 OID 34840)
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- TOC entry 3231 (class 2606 OID 34857)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 3233 (class 2606 OID 34853)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 3235 (class 2606 OID 34855)
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- TOC entry 3236 (class 2606 OID 34863)
-- Name: absences absences_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.absences
    ADD CONSTRAINT absences_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- TOC entry 3237 (class 2606 OID 34858)
-- Name: users users_role_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_role_id_fkey FOREIGN KEY (role_id) REFERENCES public.roles(id);


-- Completed on 2026-02-22 01:57:34

--
-- PostgreSQL database dump complete
--

\unrestrict h8sxf6GjjkzOSth9KVqBzttXW2n3bL31edFMHpk0yT4sFdzqp88ZJETaPtwE771

