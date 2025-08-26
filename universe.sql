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
-- Name: empty; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.empty (
    empty_id integer NOT NULL,
    name character varying(32) NOT NULL,
    number integer
);


ALTER TABLE public.empty OWNER TO freecodecamp;

--
-- Name: empty_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.empty_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.empty_id_seq OWNER TO freecodecamp;

--
-- Name: empty_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.empty_id_seq OWNED BY public.empty.empty_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(32) NOT NULL,
    distance_in_ly integer,
    shape character varying(16),
    magnitude numeric(3,1)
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
    name character varying(32) NOT NULL,
    planet_id integer,
    has_water boolean,
    mass integer,
    orbital_period_days numeric(4,1)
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
    name character varying(32) NOT NULL,
    no_of_moons integer,
    has_life boolean,
    has_moons boolean,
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
    name character varying(32) NOT NULL,
    magnitude numeric(3,1),
    description text,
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
-- Name: empty empty_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.empty ALTER COLUMN empty_id SET DEFAULT nextval('public.empty_id_seq'::regclass);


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
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: empty; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.empty VALUES (1, 'a', NULL);
INSERT INTO public.empty VALUES (2, 'b', NULL);
INSERT INTO public.empty VALUES (3, 'c', NULL);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 150000, NULL, NULL);
INSERT INTO public.galaxy VALUES (3, 'NGC1275', 225000000, NULL, NULL);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool Galaxy', 2350000, NULL, NULL);
INSERT INTO public.galaxy VALUES (5, 'NGC1300', 61300000, NULL, NULL);
INSERT INTO public.galaxy VALUES (6, 'Pinwheel Galaxy', 21600000, NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Mimas', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (2, 'Enceladus', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (3, 'Tethys', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (4, 'Dione', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (5, 'Rhea', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (6, 'Titan', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (7, 'Iapetus', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (8, 'Phoebe', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (9, 'Hyperion', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (10, 'Janus', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (11, 'Epimetheus', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (12, 'Prometheus', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (13, 'Pandora', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (14, 'Helene', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (15, 'Atlas', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (16, 'Pan', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (17, 'Daphnis', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (18, 'Methone', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (19, 'Aegaeon', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (20, 'Siarnaq', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (21, 'Paaliaq', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (22, 'Albiorix', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (23, 'Ymir', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (24, 'Telesto', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (25, 'Tarvos', 6, NULL, NULL, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', NULL, false, false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', NULL, false, false, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 1, true, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 2, false, true, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 95, false, true, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 274, false, true, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 28, false, true, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 16, false, true, 1);
INSERT INTO public.planet VALUES (9, 'Pluto', 5, false, true, 1);
INSERT INTO public.planet VALUES (10, 'Barnard''s a', NULL, NULL, NULL, 7);
INSERT INTO public.planet VALUES (11, 'Barnard''s b', NULL, NULL, NULL, 7);
INSERT INTO public.planet VALUES (12, 'Barnard''s c', NULL, NULL, NULL, 7);
INSERT INTO public.planet VALUES (13, 'Barnard''s d', NULL, NULL, NULL, 7);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'The Sun', -2.7, 'The Sun is the centre of our solar system', 1);
INSERT INTO public.star VALUES (2, 'Polaris', 2.0, 'Also known as the Northern Star', 1);
INSERT INTO public.star VALUES (3, 'Alioth', 1.8, 'Part of the constellation Ursa Major', 1);
INSERT INTO public.star VALUES (4, 'Vega', 0.0, 'Part of the Lyra constellation, brightest star in the sky', 1);
INSERT INTO public.star VALUES (5, 'Alpha Cassiopeiae', 2.2, 'Also called Schedar', 1);
INSERT INTO public.star VALUES (6, 'Black Widow Pulsar', 23.0, 'an eclipsing binary millisecond pulsar', 1);
INSERT INTO public.star VALUES (7, 'Barnard''s Star', 9.5, 'small red dwarf star in the constellation of Ophiuchus', 1);


--
-- Name: empty_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.empty_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 25, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


--
-- Name: empty empty_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.empty
    ADD CONSTRAINT empty_pkey PRIMARY KEY (empty_id);


--
-- Name: galaxy galaxy_id; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_id UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: empty id; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.empty
    ADD CONSTRAINT id UNIQUE (empty_id);


--
-- Name: moon moon_id; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_id UNIQUE (moon_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_id; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_id UNIQUE (planet_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_id; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_id UNIQUE (star_id);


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
