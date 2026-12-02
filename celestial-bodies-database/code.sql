--
-- PostgreSQL database dump
--

-- Dumped from database version 12.17 (Ubuntu 12.17-1.pgdg22.04+1)
-- Dumped by pg_dump version 12.17 (Ubuntu 12.17-1.pgdg22.04+1)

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
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_years integer,
    distance integer,
    name character varying(10) NOT NULL,
    area numeric(3,1)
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
-- Name: last; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.last (
    last_id integer NOT NULL,
    random integer NOT NULL,
    random2 integer,
    name character varying(10) NOT NULL
);


ALTER TABLE public.last OWNER TO freecodecamp;

--
-- Name: last_last_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.last_last_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.last_last_id_seq OWNER TO freecodecamp;

--
-- Name: last_last_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.last_last_id_seq OWNED BY public.last.last_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_years integer,
    distance integer,
    name character varying(10) NOT NULL,
    area numeric(3,1),
    planet_id integer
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
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_years integer,
    distance integer,
    name character varying(10) NOT NULL,
    area numeric(3,1),
    star_id integer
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
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_years integer,
    distance integer,
    name character varying(10) NOT NULL,
    area numeric(3,1),
    galaxy_id integer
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
-- Name: last last_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.last ALTER COLUMN last_id SET DEFAULT nextval('public.last_last_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'A spiral galaxy with known life', true, true, 72, 25, 'MilkyWay', 99.9);
INSERT INTO public.galaxy VALUES (2, 'An elliptical galaxy with no known life', false, true, 89, 54, 'Andromeda', 75.3);
INSERT INTO public.galaxy VALUES (3, 'A barred spiral galaxy', false, true, 64, 33, 'Triangulum', 48.7);
INSERT INTO public.galaxy VALUES (4, 'A peculiar irregular galaxy', false, false, 53, 75, 'LargeMag', 33.1);
INSERT INTO public.galaxy VALUES (5, 'A dwarf elliptical galaxy', false, true, 14, 29, 'SagDEG', 22.5);
INSERT INTO public.galaxy VALUES (6, 'A compact galaxy with no known life', false, true, 20, 62, 'NGC205', 10.5);


--
-- Data for Name: last; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.last VALUES (1, 2, 3, 'A');
INSERT INTO public.last VALUES (2, 3, 4, 'B');
INSERT INTO public.last VALUES (3, 4, 5, 'C');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (63, 'A moon with a thick icy crust and potential subsurface ocean', false, true, 4600000, 50, 'Io', 22.5, 7);
INSERT INTO public.moon VALUES (64, 'A volcanic moon with geysers and active lava flows', false, true, 32000000, 180, 'Europa', 15.3, 8);
INSERT INTO public.moon VALUES (65, 'A rocky moon with deep craters', false, true, 4800000, 220, 'Titan', 33.1, 9);
INSERT INTO public.moon VALUES (66, 'A moon with a frozen surface and possible life', false, true, 50000000, 100, 'Enceladus', 14.7, 10);
INSERT INTO public.moon VALUES (67, 'A large moon with a high concentration of water ice', false, true, 45000000, 300, 'Rhea', 22.0, 11);
INSERT INTO public.moon VALUES (68, 'A moon with a thick atmosphere, mostly nitrogen', false, true, 250000000, 700, 'Triton', 18.4, 12);
INSERT INTO public.moon VALUES (69, 'A small moon with unusual geological features', false, true, 46000000, 900, 'Ganymede', 19.2, 13);
INSERT INTO public.moon VALUES (70, 'A moon with ancient volcanic activity', false, true, 70000000, 110, 'Callisto', 21.1, 14);
INSERT INTO public.moon VALUES (71, 'A moon with a high concentration of methane lakes', false, true, 54000000, 75, 'Titan-2', 20.5, 15);
INSERT INTO public.moon VALUES (72, 'A rocky moon with strong tectonic activity', false, true, 350000000, 600, 'Mimas', 16.7, 16);
INSERT INTO public.moon VALUES (73, 'A moon with numerous craters and active geysers', false, true, 46000000, 50, 'Titan-3', 24.2, 17);
INSERT INTO public.moon VALUES (74, 'A frozen moon with water and organic compounds', false, true, 42000000, 200, 'Charon', 18.8, 18);
INSERT INTO public.moon VALUES (75, 'A small moon with bright white ice deposits', false, true, 30000000, 170, 'Phoebe', 21.4, 7);
INSERT INTO public.moon VALUES (76, 'A large moon with a highly reflective surface', false, true, 41000000, 250, 'Miranda', 22.6, 8);
INSERT INTO public.moon VALUES (77, 'A moon with extremely low temperatures', false, true, 380000000, 350, 'Iapetus', 23.2, 9);
INSERT INTO public.moon VALUES (78, 'A moon with the potential for microbial life', false, true, 30000000, 550, 'Titan-4', 20.1, 10);
INSERT INTO public.moon VALUES (79, 'A rocky moon with a heavily cratered surface', false, true, 25000000, 400, 'Umbriel', 19.8, 11);
INSERT INTO public.moon VALUES (80, 'A moon with large lava plains', false, true, 20000000, 450, 'Oberon', 17.6, 12);
INSERT INTO public.moon VALUES (81, 'A moon with a diverse surface, including ice and rock', false, true, 33000000, 650, 'Ariel', 16.2, 13);
INSERT INTO public.moon VALUES (82, 'A moon with a partially frozen surface and signs of water vapor', false, true, 32000000, 200, 'Titan-5', 19.5, 14);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (7, 'The closest planet to its star, rocky and dry', false, true, 4600000, 4, 'Mercury', 99.9, 1);
INSERT INTO public.planet VALUES (8, 'A gas giant with a strong magnetic field', false, true, 460000000, 640, 'Jupiter', 75.3, 2);
INSERT INTO public.planet VALUES (9, 'Known for its red surface and dust storms', false, true, 4500000, 9, 'Mars', 48.7, 3);
INSERT INTO public.planet VALUES (10, 'A rocky planet with a large moon', false, true, 460000000, 430, 'Earth', 33.1, 4);
INSERT INTO public.planet VALUES (11, 'A small rocky planet with a thick atmosphere', false, true, 45500000, 25, 'Venus', 22.5, 5);
INSERT INTO public.planet VALUES (12, 'The hottest planet, with extreme surface temperatures', false, true, 8000000, 860, 'Mercuria', 10.5, 6);
INSERT INTO public.planet VALUES (13, 'A giant planet with intense storms and rings', false, true, 1200000000, 550, 'Saturn', 66.7, 2);
INSERT INTO public.planet VALUES (14, 'An ice giant with a blue hue due to methane', false, true, 1400000000, 290, 'Uranus', 44.5, 3);
INSERT INTO public.planet VALUES (15, 'The farthest planet from the Sun, a gas giant', false, true, 1600000000, 4000, 'Neptune', 55.4, 2);
INSERT INTO public.planet VALUES (16, 'A small and rocky planet with no atmosphere', false, true, 46000000, 30, 'Mercury-2', 22.8, 1);
INSERT INTO public.planet VALUES (17, 'A volcanic planet with active lava flows', false, true, 50000000, 70, 'Volcanus', 40.9, 4);
INSERT INTO public.planet VALUES (18, 'A planet with extreme weather patterns, known for its storms', false, true, 47000000, 920, 'Tempestus', 60.3, 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Alpha Centauri system, closest to Earth', false, true, 460000000, 4, 'Alpha', 99.9, 1);
INSERT INTO public.star VALUES (2, 'A red supergiant, one of the brightest stars', false, true, 100000000, 640, 'Betelgeuse', 75.3, 2);
INSERT INTO public.star VALUES (3, 'Main sequence star, part of the Dog Star', false, true, 20000000, 9, 'Sirius', 48.7, 3);
INSERT INTO public.star VALUES (4, 'Supergiant star, the North Star', false, true, 1000000, 430, 'Polaris', 33.1, 4);
INSERT INTO public.star VALUES (5, 'Main sequence star, known for its brightness', false, true, 45500000, 25, 'Vega', 22.5, 5);
INSERT INTO public.star VALUES (6, 'A blue supergiant star', false, true, 8000000, 860, 'Rigel', 10.5, 6);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: last_last_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.last_last_id_seq', 3, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 82, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 18, true);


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
-- Name: last last_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.last
    ADD CONSTRAINT last_pkey PRIMARY KEY (last_id);


--
-- Name: last last_random2_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.last
    ADD CONSTRAINT last_random2_key UNIQUE (random2);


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

