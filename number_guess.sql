--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer NOT NULL,
    tries integer
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    name character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 12, 12);
INSERT INTO public.games VALUES (2, 12, 8);
INSERT INTO public.games VALUES (3, 35, 499);
INSERT INTO public.games VALUES (4, 35, 874);
INSERT INTO public.games VALUES (5, 36, 551);
INSERT INTO public.games VALUES (6, 36, 138);
INSERT INTO public.games VALUES (7, 35, 286);
INSERT INTO public.games VALUES (8, 35, 1001);
INSERT INTO public.games VALUES (9, 35, 413);
INSERT INTO public.games VALUES (10, 37, 704);
INSERT INTO public.games VALUES (11, 37, 657);
INSERT INTO public.games VALUES (12, 38, 51);
INSERT INTO public.games VALUES (13, 38, 36);
INSERT INTO public.games VALUES (14, 37, 550);
INSERT INTO public.games VALUES (15, 37, 520);
INSERT INTO public.games VALUES (16, 37, 472);
INSERT INTO public.games VALUES (17, 12, 12);
INSERT INTO public.games VALUES (18, 39, 490);
INSERT INTO public.games VALUES (19, 39, 198);
INSERT INTO public.games VALUES (20, 40, 675);
INSERT INTO public.games VALUES (21, 40, 335);
INSERT INTO public.games VALUES (22, 39, 391);
INSERT INTO public.games VALUES (23, 39, 468);
INSERT INTO public.games VALUES (24, 39, 802);
INSERT INTO public.games VALUES (25, 41, 16);
INSERT INTO public.games VALUES (26, 41, 329);
INSERT INTO public.games VALUES (27, 42, 849);
INSERT INTO public.games VALUES (28, 42, 980);
INSERT INTO public.games VALUES (29, 41, 784);
INSERT INTO public.games VALUES (30, 41, 865);
INSERT INTO public.games VALUES (31, 41, 735);
INSERT INTO public.games VALUES (32, 43, 328);
INSERT INTO public.games VALUES (33, 43, 100);
INSERT INTO public.games VALUES (34, 44, 6);
INSERT INTO public.games VALUES (35, 44, 344);
INSERT INTO public.games VALUES (36, 43, 614);
INSERT INTO public.games VALUES (37, 43, 966);
INSERT INTO public.games VALUES (38, 43, 767);
INSERT INTO public.games VALUES (39, 45, 928);
INSERT INTO public.games VALUES (40, 45, 686);
INSERT INTO public.games VALUES (41, 46, 95);
INSERT INTO public.games VALUES (42, 46, 105);
INSERT INTO public.games VALUES (43, 45, 334);
INSERT INTO public.games VALUES (44, 45, 930);
INSERT INTO public.games VALUES (45, 45, 179);
INSERT INTO public.games VALUES (46, 12, 9);
INSERT INTO public.games VALUES (47, 47, 419);
INSERT INTO public.games VALUES (48, 47, 454);
INSERT INTO public.games VALUES (49, 48, 873);
INSERT INTO public.games VALUES (50, 48, 667);
INSERT INTO public.games VALUES (51, 47, 742);
INSERT INTO public.games VALUES (52, 47, 443);
INSERT INTO public.games VALUES (53, 47, 112);
INSERT INTO public.games VALUES (54, 49, 67);
INSERT INTO public.games VALUES (55, 49, 408);
INSERT INTO public.games VALUES (56, 50, 675);
INSERT INTO public.games VALUES (57, 50, 713);
INSERT INTO public.games VALUES (58, 49, 356);
INSERT INTO public.games VALUES (59, 49, 544);
INSERT INTO public.games VALUES (60, 49, 654);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (12, 'NAJI');
INSERT INTO public.users VALUES (13, 'user_1781375950890');
INSERT INTO public.users VALUES (14, 'user_1781375950889');
INSERT INTO public.users VALUES (15, 'user_1781376485688');
INSERT INTO public.users VALUES (16, 'user_1781376485687');
INSERT INTO public.users VALUES (17, 'MOHZMD');
INSERT INTO public.users VALUES (18, 'user_1781376536414');
INSERT INTO public.users VALUES (19, 'user_1781376536413');
INSERT INTO public.users VALUES (20, 'user_1781376563753');
INSERT INTO public.users VALUES (21, 'user_1781376563752');
INSERT INTO public.users VALUES (22, 'user_1781376714273');
INSERT INTO public.users VALUES (23, 'user_1781376714272');
INSERT INTO public.users VALUES (24, 'user_1781376730726');
INSERT INTO public.users VALUES (25, 'user_1781376730725');
INSERT INTO public.users VALUES (26, 'HHH');
INSERT INTO public.users VALUES (27, 'user_1781376860541');
INSERT INTO public.users VALUES (28, 'user_1781376860540');
INSERT INTO public.users VALUES (29, 'user_1781407491324');
INSERT INTO public.users VALUES (30, 'user_1781407491323');
INSERT INTO public.users VALUES (31, 'user_1781407951553');
INSERT INTO public.users VALUES (32, 'user_1781407951552');
INSERT INTO public.users VALUES (33, 'user_1781408165453');
INSERT INTO public.users VALUES (34, 'user_1781408165452');
INSERT INTO public.users VALUES (35, 'user_1781411044079');
INSERT INTO public.users VALUES (36, 'user_1781411044078');
INSERT INTO public.users VALUES (37, 'user_1781411102761');
INSERT INTO public.users VALUES (38, 'user_1781411102760');
INSERT INTO public.users VALUES (39, 'user_1781411198330');
INSERT INTO public.users VALUES (40, 'user_1781411198329');
INSERT INTO public.users VALUES (41, 'user_1781411258200');
INSERT INTO public.users VALUES (42, 'user_1781411258199');
INSERT INTO public.users VALUES (43, 'user_1781411303359');
INSERT INTO public.users VALUES (44, 'user_1781411303358');
INSERT INTO public.users VALUES (45, 'user_1781411344286');
INSERT INTO public.users VALUES (46, 'user_1781411344284');
INSERT INTO public.users VALUES (47, 'user_1781411414019');
INSERT INTO public.users VALUES (48, 'user_1781411414018');
INSERT INTO public.users VALUES (49, 'user_1781411430831');
INSERT INTO public.users VALUES (50, 'user_1781411430830');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 60, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 50, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

