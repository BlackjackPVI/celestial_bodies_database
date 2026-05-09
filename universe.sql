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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    age_million_years integer NOT NULL,
    distance numeric(10,2),
    is_round boolean NOT NULL,
    has_life boolean NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    planet_id integer NOT NULL,
    description text,
    age_million_years integer NOT NULL,
    distance numeric(10,2),
    is_round boolean NOT NULL,
    has_life boolean NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    star_id integer NOT NULL,
    description text,
    age_million_years integer NOT NULL,
    distance numeric(10,2),
    is_round boolean NOT NULL,
    has_life boolean NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: rock; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.rock (
    rock_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    age_million_years integer NOT NULL,
    distance numeric(10,2),
    is_round boolean NOT NULL,
    has_life boolean NOT NULL
);


ALTER TABLE public.rock OWNER TO freecodecamp;

--
-- Name: rock_rock_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.rock_rock_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rock_rock_id_seq OWNER TO freecodecamp;

--
-- Name: rock_rock_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.rock_rock_id_seq OWNED BY public.rock.rock_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    galaxy_id integer NOT NULL,
    description text,
    age_million_years integer NOT NULL,
    distance numeric(10,2),
    is_round boolean NOT NULL,
    has_life boolean NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: rock rock_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rock ALTER COLUMN rock_id SET DEFAULT nextval('public.rock_rock_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'g1', 'galaxy one', 1000, 1.10, false, false);
INSERT INTO public.galaxy VALUES (2, 'g2', 'galaxy two', 2000, 2.20, false, false);
INSERT INTO public.galaxy VALUES (3, 'g3', 'galaxy three', 3000, 3.30, false, false);
INSERT INTO public.galaxy VALUES (4, 'g4', 'galaxy four', 4000, 4.40, false, false);
INSERT INTO public.galaxy VALUES (5, 'g5', 'galaxy five', 5000, 5.50, false, false);
INSERT INTO public.galaxy VALUES (6, 'g6', 'galaxy six', 6000, 6.60, false, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'm1', 1, 'moon one', 1, 1.10, true, false);
INSERT INTO public.moon VALUES (2, 'm2', 1, 'moon two', 2, 2.20, true, false);
INSERT INTO public.moon VALUES (3, 'm3', 2, 'moon three', 3, 3.30, true, false);
INSERT INTO public.moon VALUES (4, 'm4', 2, 'moon four', 4, 4.40, true, false);
INSERT INTO public.moon VALUES (5, 'm5', 3, 'moon five', 5, 5.50, true, false);
INSERT INTO public.moon VALUES (6, 'm6', 3, 'moon six', 6, 6.60, true, false);
INSERT INTO public.moon VALUES (7, 'm7', 4, 'moon seven', 7, 7.70, true, false);
INSERT INTO public.moon VALUES (8, 'm8', 4, 'moon eight', 8, 8.80, true, false);
INSERT INTO public.moon VALUES (9, 'm9', 5, 'moon nine', 9, 9.90, true, false);
INSERT INTO public.moon VALUES (10, 'm10', 5, 'moon ten', 10, 10.10, true, false);
INSERT INTO public.moon VALUES (11, 'm11', 6, 'moon eleven', 11, 11.10, true, false);
INSERT INTO public.moon VALUES (12, 'm12', 6, 'moon twelve', 12, 12.20, true, false);
INSERT INTO public.moon VALUES (13, 'm13', 7, 'moon thirteen', 13, 13.30, true, false);
INSERT INTO public.moon VALUES (14, 'm14', 7, 'moon fourteen', 14, 14.40, true, false);
INSERT INTO public.moon VALUES (15, 'm15', 8, 'moon fifteen', 15, 15.50, true, false);
INSERT INTO public.moon VALUES (16, 'm16', 8, 'moon sixteen', 16, 16.60, true, false);
INSERT INTO public.moon VALUES (17, 'm17', 9, 'moon seventeen', 17, 17.70, true, false);
INSERT INTO public.moon VALUES (18, 'm18', 10, 'moon eighteen', 18, 18.80, true, false);
INSERT INTO public.moon VALUES (19, 'm19', 11, 'moon nineteen', 19, 19.90, true, false);
INSERT INTO public.moon VALUES (20, 'm20', 12, 'moon twenty', 20, 20.20, true, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'p1', 1, 'planet one', 10, 1.10, true, false);
INSERT INTO public.planet VALUES (2, 'p2', 1, 'planet two', 20, 2.20, true, false);
INSERT INTO public.planet VALUES (3, 'p3', 1, 'planet three', 30, 3.30, true, true);
INSERT INTO public.planet VALUES (4, 'p4', 2, 'planet four', 40, 4.40, true, false);
INSERT INTO public.planet VALUES (5, 'p5', 2, 'planet five', 50, 5.50, true, false);
INSERT INTO public.planet VALUES (6, 'p6', 2, 'planet six', 60, 6.60, true, false);
INSERT INTO public.planet VALUES (7, 'p7', 3, 'planet seven', 70, 7.70, true, false);
INSERT INTO public.planet VALUES (8, 'p8', 3, 'planet eight', 80, 8.80, true, false);
INSERT INTO public.planet VALUES (9, 'p9', 4, 'planet nine', 90, 9.90, true, false);
INSERT INTO public.planet VALUES (10, 'p10', 4, 'planet ten', 100, 10.10, true, false);
INSERT INTO public.planet VALUES (11, 'p11', 5, 'planet eleven', 110, 11.10, true, false);
INSERT INTO public.planet VALUES (12, 'p12', 6, 'planet twelve', 120, 12.20, true, false);


--
-- Data for Name: rock; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.rock VALUES (1, 'r1', 'rock one', 1, 1.10, false, false);
INSERT INTO public.rock VALUES (2, 'r2', 'rock two', 2, 2.20, false, false);
INSERT INTO public.rock VALUES (3, 'r3', 'rock three', 3, 3.30, false, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 's1', 1, 'star one', 100, 1.10, true, false);
INSERT INTO public.star VALUES (2, 's2', 1, 'star two', 200, 2.20, true, false);
INSERT INTO public.star VALUES (3, 's3', 2, 'star three', 300, 3.30, true, false);
INSERT INTO public.star VALUES (4, 's4', 2, 'star four', 400, 4.40, true, false);
INSERT INTO public.star VALUES (5, 's5', 3, 'star five', 500, 5.50, true, false);
INSERT INTO public.star VALUES (6, 's6', 3, 'star six', 600, 6.60, true, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: rock_rock_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.rock_rock_id_seq', 3, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: rock rock_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rock
    ADD CONSTRAINT rock_name_key UNIQUE (name);


--
-- Name: rock rock_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rock
    ADD CONSTRAINT rock_pkey PRIMARY KEY (rock_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

