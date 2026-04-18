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
-- Name: astronomical_phenomena; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.astronomical_phenomena (
    name character varying(255) NOT NULL,
    magnitude numeric(6,3),
    discovered_by character varying(255),
    astronomical_phenomena_id integer NOT NULL,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.astronomical_phenomena OWNER TO freecodecamp;

--
-- Name: astronomical_phenomena_astronomical_phenomena_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.astronomical_phenomena_astronomical_phenomena_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.astronomical_phenomena_astronomical_phenomena_id_seq OWNER TO freecodecamp;

--
-- Name: astronomical_phenomena_astronomical_phenomena_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.astronomical_phenomena_astronomical_phenomena_id_seq OWNED BY public.astronomical_phenomena.astronomical_phenomena_id;


--
-- Name: astronomical_phenomena_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.astronomical_phenomena_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.astronomical_phenomena_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: astronomical_phenomena_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.astronomical_phenomena_galaxy_id_seq OWNED BY public.astronomical_phenomena.galaxy_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(255) NOT NULL,
    galaxy_type character varying(50) NOT NULL,
    distance_from_earth numeric(20,2),
    description text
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
    name character varying(255) NOT NULL,
    surface_composition character varying(100),
    is_tidally_locked boolean,
    discovery_date date,
    planet_id integer NOT NULL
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
-- Name: moon_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_planet_id_seq OWNER TO freecodecamp;

--
-- Name: moon_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_planet_id_seq OWNED BY public.moon.planet_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(255) NOT NULL,
    has_life boolean NOT NULL,
    diameter_km integer,
    orbital_period_days numeric(15,6),
    star_id integer NOT NULL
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
-- Name: planet_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_star_id_seq OWNER TO freecodecamp;

--
-- Name: planet_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_star_id_seq OWNED BY public.planet.star_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(255) NOT NULL,
    spectral_type character varying(20),
    age_in_millions_of_years integer,
    is_spherical boolean,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: star_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_galaxy_id_seq OWNED BY public.star.galaxy_id;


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
-- Name: astronomical_phenomena astronomical_phenomena_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronomical_phenomena ALTER COLUMN astronomical_phenomena_id SET DEFAULT nextval('public.astronomical_phenomena_astronomical_phenomena_id_seq'::regclass);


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
-- Data for Name: astronomical_phenomena; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.astronomical_phenomena VALUES ('Sagittarius A*', 0.000, 'Genzel & Ghez', 1, 1);
INSERT INTO public.astronomical_phenomena VALUES ('Crab Nebula', 8.400, 'John Bevis', 2, 1);
INSERT INTO public.astronomical_phenomena VALUES ('M87* Black Hole', 15.100, 'Event Horizon Telescope', 3, 4);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 0.00, 'Our home galaxy');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 2537000.00, 'Closest large spiral');
INSERT INTO public.galaxy VALUES (3, 'Sombrero', 'Spiral', 29350000.00, 'Famous for its bright core');
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 'Elliptical', 53490000.00, 'Giant elliptical galaxy');
INSERT INTO public.galaxy VALUES (5, 'Triangulum', 'Spiral', 2730000.00, 'Third largest in Local Group');
INSERT INTO public.galaxy VALUES (6, 'Whirlpool', 'Spiral', 23500000.00, 'Interacting grand-design galaxy');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Basalt/Regolith', true, NULL, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Carbon', true, '1877-08-18', 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Carbon', true, '1877-08-12', 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Sulfur', true, '1610-01-08', 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Ice', true, '1610-01-08', 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Silicate/Ice', true, '1610-01-07', 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Ice/Rock', true, '1610-01-07', 5);
INSERT INTO public.moon VALUES (8, 'Titan', 'Nitrogen/Ice', true, '1655-03-25', 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Fresh Ice', true, '1789-08-28', 6);
INSERT INTO public.moon VALUES (10, 'Mimas', 'Ice', true, '1789-09-17', 6);
INSERT INTO public.moon VALUES (11, 'Titania', 'Ice/Rock', true, '1787-01-11', 7);
INSERT INTO public.moon VALUES (12, 'Oberon', 'Ice/Rock', true, '1787-01-11', 7);
INSERT INTO public.moon VALUES (13, 'Triton', 'Nitrogen Ice', true, '1846-10-10', 8);
INSERT INTO public.moon VALUES (14, 'Nereid', 'Ice', false, '1949-05-01', 8);
INSERT INTO public.moon VALUES (15, 'Amalthea', 'Rock', true, '1892-09-09', 5);
INSERT INTO public.moon VALUES (16, 'Dione', 'Ice', true, '1684-03-21', 6);
INSERT INTO public.moon VALUES (17, 'Rhea', 'Ice', true, '1672-12-23', 6);
INSERT INTO public.moon VALUES (18, 'Proxima-m1', 'Dust', true, '2026-02-14', 9);
INSERT INTO public.moon VALUES (19, 'Sirius-m1', 'Metal', true, '2025-05-10', 10);
INSERT INTO public.moon VALUES (20, 'Alph-m1', 'Rock', false, '2026-01-01', 11);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', false, 4879, 88.000000, 1);
INSERT INTO public.planet VALUES (2, 'Venus', false, 12104, 224.700000, 1);
INSERT INTO public.planet VALUES (3, 'Earth', true, 12742, 365.250000, 1);
INSERT INTO public.planet VALUES (4, 'Mars', false, 6779, 687.000000, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', false, 139820, 4333.000000, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', false, 116460, 10759.000000, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', false, 50724, 30687.000000, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', false, 49244, 60190.000000, 1);
INSERT INTO public.planet VALUES (9, 'Proxima b', false, 13700, 11.180000, 5);
INSERT INTO public.planet VALUES (10, 'Sirius Prime', false, 40000, 450.500000, 2);
INSERT INTO public.planet VALUES (11, 'Alpheratz IV', false, 9500, 210.000000, 3);
INSERT INTO public.planet VALUES (12, 'Betelgeuse Giant', false, 250000, 1200.000000, 4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'G-type', 4600, true, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'A-type', 240, true, 1);
INSERT INTO public.star VALUES (3, 'Alpheratz', 'B-type', 60, true, 2);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'M-type', 10, true, 1);
INSERT INTO public.star VALUES (5, 'Proxima Centauri', 'M-type', 4850, true, 1);
INSERT INTO public.star VALUES (6, 'Rigel', 'B-type', 8, true, 1);


--
-- Name: astronomical_phenomena_astronomical_phenomena_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.astronomical_phenomena_astronomical_phenomena_id_seq', 3, true);


--
-- Name: astronomical_phenomena_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.astronomical_phenomena_galaxy_id_seq', 1, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: moon_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_planet_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: planet_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_star_id_seq', 1, false);


--
-- Name: star_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_galaxy_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: astronomical_phenomena astronomical_phenomena_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronomical_phenomena
    ADD CONSTRAINT astronomical_phenomena_name_key UNIQUE (name);


--
-- Name: astronomical_phenomena astronomical_phenomena_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronomical_phenomena
    ADD CONSTRAINT astronomical_phenomena_pkey PRIMARY KEY (astronomical_phenomena_id);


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
-- Name: astronomical_phenomena fk_for_galaxies; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronomical_phenomena
    ADD CONSTRAINT fk_for_galaxies FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: star fk_for_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_for_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon fk_for_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_for_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_for_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_for_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

