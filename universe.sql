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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(50),
    description text,
    has_life boolean NOT NULL,
    age_in_billions_of_years numeric(3,1),
    distance_from_earth_in_km bigint
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50),
    description text,
    has_life boolean NOT NULL,
    age_in_billions_of_years numeric(3,1)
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
    name character varying(50),
    planet_id integer,
    description text,
    has_life boolean NOT NULL,
    age_in_billions_of_years numeric(3,1),
    is_spherical boolean,
    distance_from_earth_in_km bigint,
    times_visited_by_earth integer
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
    name character varying(50),
    star_id integer,
    description text,
    has_life boolean NOT NULL,
    planet_type character varying(30),
    age_in_billions_of_years numeric(3,1),
    is_spherical boolean,
    distance_from_earth_in_km bigint,
    number_of_moons integer NOT NULL,
    times_visited_by_earth integer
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
    name character varying(50),
    galaxy_id integer,
    description text,
    has_life boolean NOT NULL,
    age_in_billions_of_years numeric(3,1),
    is_spherical boolean,
    lightyears_from_earth integer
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 'Dwarf planet in the asteroid belt, often studied for water ice.', false, 4.5, 413000000);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 'One of the largest asteroids in the inner solar system.', false, 4.5, 350000000);
INSERT INTO public.asteroid VALUES (3, 'Psyche', 'A unique M-type asteroid rich in metallic iron and nickel.', false, 4.5, 370000000);
INSERT INTO public.asteroid VALUES (4, 'Bennu', 'A carbonaceous near-Earth asteroid.', false, 4.5, 32000000);
INSERT INTO public.asteroid VALUES (5, 'Eros', 'A large S-type asteroid that crosses the orbit of Mars.', false, 4.5, 23000000);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda', 'This is a description of the Andromeda galaxy.', false, 5.0);
INSERT INTO public.galaxy VALUES (2, 'Cigar', 'Appears similar in shape to a cigar.', false, 13.3);
INSERT INTO public.galaxy VALUES (3, 'Milky Way', 'The galaxy containing the Sun and its Solar System, and therefore Earth.', true, 13.6);
INSERT INTO public.galaxy VALUES (4, 'Pinwheel', 'Similar in appearance to a pinwheel (toy).', false, 13.5);
INSERT INTO public.galaxy VALUES (5, 'Topsy Turvy', 'The disorganized and chaotic appearance makes it look topsy turvy.', false, 14.1);
INSERT INTO public.galaxy VALUES (6, 'UFO', 'Named after its resemblance to a UFO.', false, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 1, 'The only natural satellite of Earth.', false, 4.5, true, 384400, 15);
INSERT INTO public.moon VALUES (2, 'Phobos', 2, 'The innermost and larger of the two natural satellites of Mars.', false, 4.6, false, 225000000, 0);
INSERT INTO public.moon VALUES (3, 'Deimos', 2, 'The smaller and outermost of the two natural satellites of Mars.', false, 4.6, false, 226000000, 0);
INSERT INTO public.moon VALUES (4, 'Europa', 3, 'One of the Galilean moons of Jupiter, known for its icy crust.', false, 4.5, true, 778000000, 0);
INSERT INTO public.moon VALUES (5, 'Ganymede', 3, 'The largest moon in the Solar System, even larger than Mercury.', false, 4.5, true, 778000000, 0);
INSERT INTO public.moon VALUES (6, 'Titan', 4, 'The largest moon of Saturn, famous for its dense atmosphere.', false, 4.5, true, 1400000000, 1);
INSERT INTO public.moon VALUES (7, 'Io', 3, 'Volcanically active world orbiting Jupiter.', false, 4.5, true, 628000000, 0);
INSERT INTO public.moon VALUES (8, 'Callisto', 3, 'Heavily cratered, ancient surface.', false, 4.5, true, 628000000, 0);
INSERT INTO public.moon VALUES (9, 'Rhea', 4, 'Second largest moon of Saturn.', false, 4.5, true, 1400000000, 0);
INSERT INTO public.moon VALUES (10, 'Iapetus', 4, 'Two-toned moon with a unique equatorial ridge.', false, 4.5, true, 1400000000, 0);
INSERT INTO public.moon VALUES (11, 'Dione', 4, 'Icy moon with wispy terrain.', false, 4.5, true, 1400000000, 0);
INSERT INTO public.moon VALUES (12, 'Tethys', 4, 'Small icy moon with a massive canyon system.', false, 4.5, true, 1400000000, 0);
INSERT INTO public.moon VALUES (13, 'Enceladus', 4, 'Icy moon with active geysers.', false, 4.5, true, 1400000000, 0);
INSERT INTO public.moon VALUES (14, 'Mimas', 4, 'Famous for its giant Herschel crater.', false, 4.5, true, 1400000000, 0);
INSERT INTO public.moon VALUES (15, 'Miranda', 8, 'Highly geologically diverse moon of Uranus.', false, 4.0, true, 2900000000, 0);
INSERT INTO public.moon VALUES (16, 'Triton', 8, 'Large, captured moon of Neptune with nitrogen geysers.', false, 4.0, true, 4300000000, 0);
INSERT INTO public.moon VALUES (17, 'Charon', 8, 'The large moon of Pluto (or similar dwarf planet).', false, 4.0, true, 5900000000, 0);
INSERT INTO public.moon VALUES (18, 'Oberon', 8, 'Outer major moon of Uranus.', false, 4.0, true, 2900000000, 0);
INSERT INTO public.moon VALUES (19, 'Titania', 8, 'Largest moon of Uranus.', false, 4.0, true, 2900000000, 0);
INSERT INTO public.moon VALUES (20, 'Ariel', 8, 'Bright, geologically young surface moon of Uranus.', false, 4.0, true, 2900000000, 0);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Venus', 2, 'Earths evil twin with a runaway greenhouse effect.', false, 'Terrestrial', 4.5, true, 4100000, 0, 28);
INSERT INTO public.planet VALUES (2, 'Mars', 1, 'The Red Planet, home to Olympus Mons.', false, 'Terrestrial', 4.5, true, 225000000, 2, 56);
INSERT INTO public.planet VALUES (3, 'Jupiter', 4, 'The king of planets, a massive gas giant.', false, 'Gas Giant', 4.6, true, 7780000, 95, 9);
INSERT INTO public.planet VALUES (4, 'Saturn', 3, 'Famous for its extensive and bright ring system.', false, 'Gas Giant', 4.5, true, 140000000, 146, 4);
INSERT INTO public.planet VALUES (5, 'Proxima Centauri b', 6, 'The closest known exoplanet to our solar system.', false, 'Terrestrial', 4.8, true, 4014000000, 0, 0);
INSERT INTO public.planet VALUES (6, 'Earth', 5, 'The only known planet to support life... so far.', true, 'Terrestrial', 4.5, true, 0, 1, 80000000);
INSERT INTO public.planet VALUES (7, 'Mercury', 1, 'Small, cratered world closest to the Sun.', false, 'Terrestrial', 4.5, true, 77000000, 0, 2);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'The windy, icy giant in the outer solar system.', false, 'Ice Giant', 4.5, true, 4300000000, 16, 1);
INSERT INTO public.planet VALUES (9, 'Kepler-186f', 3, 'First validated Earth-size planet in the habitable zone.', false, 'Terrestrial', 4.0, true, 47000000, 0, 0);
INSERT INTO public.planet VALUES (10, 'HD 209458 b', 4, 'A "hot Jupiter" evaporating in its close orbit.', false, 'Gas Giant', 3.0, true, 1500000000, 0, 0);
INSERT INTO public.planet VALUES (11, 'TRAPPIST-1e', 2, 'An Earth-sized rocky world in a compact system.', false, 'Terrestrial', 7.6, true, 3780000000, 0, 0);
INSERT INTO public.planet VALUES (12, 'TOI-700 d', 5, 'One of the few Earth-sized habitable zone planets.', false, 'Terrestrial', 1.5, true, 10000000000, 0, 0);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Betelgeuse', 3, 'Massive red supergiant.', false, 0.8, true, 650);
INSERT INTO public.star VALUES (2, 'Alpheratz', 1, 'Brightest star in the Andromeda galaxy.', false, 0.6, true, 97);
INSERT INTO public.star VALUES (3, 'SN 2023ixf', 4, 'A red supergiant that underwent a core-collapse explosion.', false, NULL, NULL, NULL);
INSERT INTO public.star VALUES (4, 'M82 X-1', 2, 'This is actually a black hole which is surrounded by numerous young, massive star clusters.', false, 0.7, true, NULL);
INSERT INTO public.star VALUES (5, 'unknown', 6, 'The UFO galaxy houses clusters of blueish and yellowish star clusters.', false, NULL, NULL, NULL);
INSERT INTO public.star VALUES (6, '[HC2007] 31', 5, 'This is a very rare WO-type star (very hot, evolved type of Wolf-Rayet star).', false, NULL, true, NULL);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 1, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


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
-- Name: star star_galaxy_id_fkey1; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey1 FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

