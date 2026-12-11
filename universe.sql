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
    age_in_millions_of_years numeric,
    description text NOT NULL,
    galaxy_types character varying(50),
    is_spherical boolean,
    has_life boolean,
    number_of_stars bigint,
    number_of_planets bigint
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
    planet_id integer,
    description text NOT NULL,
    age_in_million_of_years numeric,
    radius integer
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
    star_id integer,
    description text NOT NULL,
    age_in_million_of_years numeric,
    number_of_stars integer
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
-- Name: planet_types; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_types (
    planet_types_id integer NOT NULL,
    name character varying(50),
    description text NOT NULL,
    planet_id integer
);


ALTER TABLE public.planet_types OWNER TO freecodecamp;

--
-- Name: planet_types_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_types_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_types_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_types_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_types_planet_id_seq OWNED BY public.planet_types.planet_types_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_id integer,
    description text NOT NULL,
    age_in_million_of_years numeric,
    number_of_planets integer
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
-- Name: planet_types planet_types_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types ALTER COLUMN planet_types_id SET DEFAULT nextval('public.planet_types_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13600, 'A barred spiral galaxy contain ing our Solar System.', 'Barred Spiral', false, true, 200000000000, 8);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10000, 'A large spiral galaxy and the nearest major galaxy to the Milky Way.', 'spiral', false, false, 1000000000000, 1000000000000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 12000, 'A spiral galaxy located in the constellation Triangulum and part of the Local Group.', 'spiral', false, false, 40000000000, 0);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 12000, 'A grand-design spiral galaxy known for its beautiful spiral arms and interacting companion galaxy.', 'Spiral', false, false, 100000000000, 0);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 10000, 'A galaxy famous for its bright central bulge and prominent dark dust lane.', 'Lenticular', false, false, 100000000000, 0);
INSERT INTO public.galaxy VALUES (6, 'Pinwheel', 10000, 'A large face-on spiral galaxy with prominent spiral arms and numerous star-forming regions.', 'Spiral', false, false, 100000000000, 0);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 'Earth natural satellite.', 4530, 1737);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 'The larger and inner moon of Mars.', 4500, 11);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 'The smaller outer moon of Mars.', 4500, 6);
INSERT INTO public.moon VALUES (4, 'Io', 5, 'A volcanic moon of Jupiter.', 4500, 1821);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 'An icy moon of Jupiter.', 4500, 1561);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 'The largest moon in the Solar System.', 4500, 2634);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 'A heavily cratered moon of Jupiter.', 4500, 2410);
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 'A small irregular moon of Jupiter.', 4500, 84);
INSERT INTO public.moon VALUES (9, 'Titan', 6, 'A large moon of Saturn with a thick atmosphere.', 4500, 2575);
INSERT INTO public.moon VALUES (10, 'Enceladus', 6, 'An icy moon of Saturn.', 4500, 252);
INSERT INTO public.moon VALUES (11, 'Rhea', 6, 'The second largest moon of Saturn.', 4500, 764);
INSERT INTO public.moon VALUES (12, 'Iapetus', 6, 'A moon of Saturn with contrasting surface colors.', 4500, 735);
INSERT INTO public.moon VALUES (13, 'Dione', 6, 'An icy moon of Saturn.', 4500, 561);
INSERT INTO public.moon VALUES (14, 'Tethys', 6, 'A medium-sized icy moon of Saturn.', 4500, 531);
INSERT INTO public.moon VALUES (15, 'Mimas', 6, 'A small moon of Saturn with a large crater.', 4500, 198);
INSERT INTO public.moon VALUES (16, 'Titania', 7, 'The largest moon of Uranus.', 4500, 789);
INSERT INTO public.moon VALUES (17, 'Oberon', 7, 'An outer moon of Uranus.', 4500, 761);
INSERT INTO public.moon VALUES (18, 'Ariel', 7, 'A bright icy moon of Uranus.', 4500, 579);
INSERT INTO public.moon VALUES (19, 'Umbriel', 7, 'A dark moon of Uranus.', 4500, 585);
INSERT INTO public.moon VALUES (20, 'Triton', 8, 'The largest moon of Neptune.', 4500, 1353);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'The smallest planet and closest to the Sun.', 4540, 0);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'The hottest planet in the Solar System.', 4540, 0);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'The only known planet with life.', 4540, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'A rocky planet known as the Red Planet.', 4540, 2);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'The largest planet in the Solar System.', 4540, 101);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'A gas giant famous for its rings.', 4540, 285);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'An ice giant that rotates on its side.', 4540, 29);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'A distant ice giant with strong winds.', 4540, 16);
INSERT INTO public.planet VALUES (9, 'Proxima b', 3, 'An exoplanet orbiting Proxima Centauri.', 5000, NULL);
INSERT INTO public.planet VALUES (10, 'Proxima d', 3, 'A small exoplanet orbiting Proxima Centauri.', 5000, NULL);
INSERT INTO public.planet VALUES (11, 'TRAPPIST-1e', 4, 'An exoplanet orbiting the star TRAPPIST-1.', 7600, NULL);
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1f', 4, 'An exoplanet orbiting the star TRAPPIST-1.', 7600, NULL);


--
-- Data for Name: planet_types; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_types VALUES (1, 'Terrestrial', 'Rocky planets with solid surfaces.', NULL);
INSERT INTO public.planet_types VALUES (2, 'Gas Giant', 'Large planets mainly composed of gases.', NULL);
INSERT INTO public.planet_types VALUES (3, 'Ice Giant', 'Planets containing icy materials.', NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'The star at the center of our Solar System.', 4600, 8);
INSERT INTO public.star VALUES (2, 'M31-V1', 2, 'A famous variable star in the Andromeda Galaxy.', 100, 0);
INSERT INTO public.star VALUES (3, 'M33-Var C', 3, 'A variable star in the Triangulum Galaxy.', 100, 0);
INSERT INTO public.star VALUES (4, 'SN 2011dh Progenitor', 4, 'The progenitor star of a supernova in the Whirlpool Galaxy.', 10, 0);
INSERT INTO public.star VALUES (5, 'M104-1', 5, 'A sample star entry representing a star in the Sombrero Galaxy.', 5000, 0);
INSERT INTO public.star VALUES (6, 'M101-1', 6, 'A sample star entry representing a star in the Pinwheel Galaxy.', 5000, 0);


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
-- Name: planet_types_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_types_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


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
-- Name: planet_types planet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types
    ADD CONSTRAINT planet_name_unique UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet_types planet_types_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types
    ADD CONSTRAINT planet_types_pkey PRIMARY KEY (planet_types_id);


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
-- Name: planet_types planet_types_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types
    ADD CONSTRAINT planet_types_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

