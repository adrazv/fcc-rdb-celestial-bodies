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
    name character varying(50) NOT NULL,
    number_of_stars double precision,
    rotation_speed numeric,
    galaxy_type text,
    is_active boolean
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
    name character varying(50) NOT NULL,
    diameter integer,
    surface_area numeric,
    composition text,
    has_water_ice boolean,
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
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    mass double precision,
    density numeric,
    planet_type text,
    has_rings boolean,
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
-- Name: satellite; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.satellite (
    satellite_id integer NOT NULL,
    name character varying(50) NOT NULL,
    planet_id integer,
    moon_id integer,
    launch_date date,
    purpose text
);


ALTER TABLE public.satellite OWNER TO freecodecamp;

--
-- Name: satellite_satellite_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.satellite_satellite_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.satellite_satellite_id_seq OWNER TO freecodecamp;

--
-- Name: satellite_satellite_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.satellite_satellite_id_seq OWNED BY public.satellite.satellite_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    temperature integer,
    spectral_type text,
    is_binary_system boolean,
    galaxy_id integer NOT NULL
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
-- Name: satellite satellite_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite ALTER COLUMN satellite_id SET DEFAULT nextval('public.satellite_satellite_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 250000000000, 220.0, 'Spiral', true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 1000000000000, 225.0, 'Spiral', true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 40000000000, 100.0, 'Spiral', true);
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 1200000000000, 300.0, 'Elliptical', true);
INSERT INTO public.galaxy VALUES (5, 'Large Magellanic Cloud', 10000000000, 60.0, 'Irregular', true);
INSERT INTO public.galaxy VALUES (8, 'NGC 1300', 100000000000, 200.0, 'Barred Spiral', true);
INSERT INTO public.galaxy VALUES (6, 'Small Magellanic Cloud', 3000000000, 50.0, 'Irregular', true);
INSERT INTO public.galaxy VALUES (7, 'Cartwheel', 10000000000, 275.0, 'Ring', true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 3474, 37930000, 'Silicate rock and dust', true, 1);
INSERT INTO public.moon VALUES (5, 'Thebe', 100, 30000, 'Rocky material', false, 2);
INSERT INTO public.moon VALUES (6, 'Adrastea', 20, 50000, 'Rock and dust', false, 2);
INSERT INTO public.moon VALUES (7, 'Himalia', 170, 90000, 'Dark rock', false, 2);
INSERT INTO public.moon VALUES (9, 'Ganymede', 5268, 87000000, 'Water ice and silicate', true, 4);
INSERT INTO public.moon VALUES (2, 'Europa', 3121, 31000000, 'Water ice and silicate', true, 2);
INSERT INTO public.moon VALUES (4, 'Amalthea', 250, 65000, 'Porous rock and ice', false, 2);
INSERT INTO public.moon VALUES (12, 'Oberon', 1522, 7300000, 'Ice and rock', true, 4);
INSERT INTO public.moon VALUES (8, 'Phobos', 22, 1540, 'Carbonaceous rock', false, 5);
INSERT INTO public.moon VALUES (3, 'Titan', 5150, 83000000, 'Nitrogen ice and hydrocarbons', true, 4);
INSERT INTO public.moon VALUES (13, 'Callisto', 4820, 73000000, 'Ice and rock', true, 2);
INSERT INTO public.moon VALUES (14, 'Enceladus', 504, 8000000, 'Water ice and silicate', true, 4);
INSERT INTO public.moon VALUES (15, 'Tethys', 1062, 17000000, 'Water ice', true, 4);
INSERT INTO public.moon VALUES (16, 'Dione', 1123, 18000000, 'Ice and rock', true, 4);
INSERT INTO public.moon VALUES (17, 'Io', 3643, 42000000, 'Sulfur and silicate', false, 2);
INSERT INTO public.moon VALUES (10, 'Ariel', 1158, 13000000, 'Ice and rock', true, 7);
INSERT INTO public.moon VALUES (11, 'Titania', 1578, 7800000, 'Ice and rock', true, 7);
INSERT INTO public.moon VALUES (18, 'Triton', 2706, 23000000, 'Nitrogen ice and rock', true, 10);
INSERT INTO public.moon VALUES (20, 'Hyperion', 270, 229000, 'Water ice and rock', true, 4);
INSERT INTO public.moon VALUES (19, 'Proteus', 420, 2217000, 'Ice and rock', false, 10);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 5.97e+24, 5.51, 'Terrestrial', false, 1);
INSERT INTO public.planet VALUES (2, 'Jupiter', 1.898e+27, 1.33, 'Gas Giant', true, 1);
INSERT INTO public.planet VALUES (4, 'Saturn', 5.68e+26, 0.69, 'Gas Giant', true, 1);
INSERT INTO public.planet VALUES (5, 'Mars', 6.39e+23, 3.93, 'Terrestrial', false, 1);
INSERT INTO public.planet VALUES (6, 'Venus', 4.87e+24, 5.24, 'Terrestrial', false, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 8.68e+25, 1.27, 'Ice Giant', true, 1);
INSERT INTO public.planet VALUES (9, 'Mercury', 3.3e+23, 5.43, 'Terrestrial', false, 1);
INSERT INTO public.planet VALUES (10, 'Neptune', 1.02e+26, 1.64, 'Ice Giant', true, 1);
INSERT INTO public.planet VALUES (3, 'Proxima b', 1.27e+25, 5.0, 'Terrestrial', false, 5);
INSERT INTO public.planet VALUES (8, 'Kepler-22b', 2.38e+25, 5.6, 'Super-Earth', false, 7);
INSERT INTO public.planet VALUES (11, 'Gliese 581d', 1.5e+25, 4.3, 'Super-Earth', false, 7);
INSERT INTO public.planet VALUES (12, 'HD 209458 b', 1.31e+27, 0.35, 'Gas Giant', true, 8);


--
-- Data for Name: satellite; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.satellite VALUES (5, 'Lunar Reconnaissance Orbiter', NULL, 1, '2009-06-18', 'Mapping the Moon');
INSERT INTO public.satellite VALUES (6, 'Orion (Artemis I)', NULL, 1, '2022-11-16', 'Uncrewed lunar test flight');
INSERT INTO public.satellite VALUES (7, 'Jupiter Icy Moons Explorer', NULL, 9, '2023-04-14', 'Study of Ganymede');
INSERT INTO public.satellite VALUES (1, 'Hubble Space Telescope', 1, NULL, '1990-04-24', 'Astronomical observations');
INSERT INTO public.satellite VALUES (2, 'Voyager 1', 1, NULL, '1977-09-05', 'Interstellar exploration');
INSERT INTO public.satellite VALUES (3, 'Mars Reconnaissance Orbiter', 5, NULL, '2005-08-12', 'Mars surface imaging');
INSERT INTO public.satellite VALUES (4, 'Juno', 2, NULL, '2011-08-05', 'Study of Jupiter''s atmosphere');
INSERT INTO public.satellite VALUES (8, 'Europa Clipper', NULL, 2, '2024-10-10', 'Exploration of Europa');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 5778, 'G2V', false, 1);
INSERT INTO public.star VALUES (2, 'Sirius A', 9940, 'A1V', true, 1);
INSERT INTO public.star VALUES (4, 'Rigel', 12100, 'B8Ia', false, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 3500, 'M2Iab', false, 1);
INSERT INTO public.star VALUES (5, 'Alpha Centauri A', 5790, 'G2V', true, 1);
INSERT INTO public.star VALUES (7, 'Vega', 9682, 'A0V', false, 1);
INSERT INTO public.star VALUES (8, 'Polaris', 6015, 'F7Ib', true, 1);
INSERT INTO public.star VALUES (6, 'Alpha Centauri B', 5260, 'K1V', true, 1);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 10, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 8, true);


--
-- Name: satellite_satellite_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.satellite_satellite_id_seq', 8, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: satellite satellite_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite
    ADD CONSTRAINT satellite_name_key UNIQUE (name);


--
-- Name: satellite satellite_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite
    ADD CONSTRAINT satellite_pkey PRIMARY KEY (satellite_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy unique_galaxy_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_galaxy_name UNIQUE (name);


--
-- Name: moon unique_moon_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT unique_moon_name UNIQUE (name);


--
-- Name: planet unique_planet_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT unique_planet_name UNIQUE (name);


--
-- Name: star unique_star_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_star_name UNIQUE (name);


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
-- Name: satellite satellite_moon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite
    ADD CONSTRAINT satellite_moon_id_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


--
-- Name: satellite satellite_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite
    ADD CONSTRAINT satellite_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

