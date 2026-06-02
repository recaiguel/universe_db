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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(255) NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years numeric,
    has_life boolean,
    is_spherical boolean,
    description text
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.galaxy ALTER COLUMN galaxy_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.galaxy_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(255) NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years numeric,
    decription text,
    has_life boolean,
    is_spherical boolean,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.moon ALTER COLUMN moon_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.moon_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(255) NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years numeric,
    decription text,
    has_life boolean,
    is_spherical boolean,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.planet ALTER COLUMN planet_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.planet_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: space_mission; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.space_mission (
    name character varying(255) NOT NULL,
    launch_date date,
    planet_id integer,
    space_mission_id integer NOT NULL
);


ALTER TABLE public.space_mission OWNER TO freecodecamp;

--
-- Name: space_mission_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.space_mission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.space_mission_id_seq OWNER TO freecodecamp;

--
-- Name: space_mission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.space_mission_id_seq OWNED BY public.space_mission.space_mission_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(255) NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years numeric,
    decription text,
    has_life boolean,
    is_spherical boolean,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.star ALTER COLUMN star_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.star_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: space_mission space_mission_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_mission ALTER COLUMN space_mission_id SET DEFAULT nextval('public.space_mission_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.galaxy (galaxy_id, name, distance_from_earth, age_in_millions_of_years, has_life, is_spherical, description) FROM stdin;
1	Milchstraße	0	13600	t	f	Unsere Heimatgalaxie, eine Balkengalaxie.
2	Andromeda	2500	10000	f	t	Unsere größte Nachbargalaxie, die sich auf Kollisionskurs mit der Milchstraße befindet.
3	Messier 87	53000	13200	f	t	Eine gigantische elliptische Galaxie, in deren Zentrum das erste jemals fotografierte Schwarze Loch sitzt.
4	Dreiecksgalaxie	2700	12000	f	f	Die drittgrößte Galaxie der Lokalen Gruppe, bekannt für ihre extrem hohe Sternentstehungsrate.
5	Sombrero-Galaxie	28000	13000	f	f	Besitzt einen ungewöhnlich großen Zentralbereich und ein markantes, dunkles Staubband, das ihr das Aussehen eines Sombreros verleiht.
6	Wagenradgalaxie	500000	13100	f	f	Eine seltene Ringgalaxie, deren einzigartige Form durch die heftige Kollision mit einer kleineren Galaxie entstanden ist.
\.


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.moon (moon_id, name, distance_from_earth, age_in_millions_of_years, decription, has_life, is_spherical, planet_id) FROM stdin;
1	Phobos	225	4500	Der größere und nähere der beiden Marsmonde.	f	f	2
2	Deimos	225	4500	Der kleinere, äußere Marsmond mit einer unregelmäßigen Form.	f	f	2
3	Io	628	4500	Der vulkanisch aktivste Körper im gesamten Sonnensystem.	f	t	7
4	Europa	628	4500	Besitzt einen globalen Ozean unter einer dicken Eiskruste; Hoffnung auf außerirdisches Leben.	t	t	7
5	Ganymed	628	4500	Der größte Mond im Sonnensystem, sogar größer als der Planet Merkur.	f	t	7
6	Kallisto	628	4500	Ein extrem stark von Kratern geprägter, alter Eismond.	f	t	7
7	Amalthea	628	4500	Ein unregelmäßig geformter, tiefroter Innenmond des Jupiters.	f	f	7
8	Himalia	628	4500	Der größte der irregulären, äußeren Jupitermonde.	f	f	7
9	Titan	1277	4500	Der einzige Mond mit einer dichten Atmosphäre und flüssigen Methanseen.	t	t	8
10	Enceladus	1277	4500	Spuckt gewaltige Eisfontänen aus einem unterirdischen Ozean ins All.	t	t	8
11	Mimas	1277	4500	Bekannt für seinen riesigen Krater, der ihn wie den Todesstern aussehen lässt.	f	t	8
12	Iapetus	1277	4500	Ein zweifarbiger Mond mit einer hellen und einer extrem dunklen Hemisphäre.	f	t	8
13	Rhea	1277	4500	Der zweitgrößte Saturnmond, besteht hauptsächlich aus Wassereis.	f	t	8
14	Dione	1277	4500	Ein eisiger Mond mit hellen, Klippen-artigen Strukturen auf der Oberfläche.	f	t	8
15	Tethys	1277	4500	Besitzt den riesigen Graben Odysseus, der ein Viertel des Mondes umspannt.	f	t	8
16	Aegis	4	4000	Ein wunderschöner, grünlich leuchtender Mond über Centauri Prime.	f	t	9
17	Vanguard	4	3900	Ein kleiner, felsiger Außenpostenmond mit einer Forschungsstation.	f	f	9
18	Hermes	91	4100	Ein fiktiver, winziger Begleiter des Merkur aus dunklem Basalt.	f	f	5
19	Cupido	41	4200	Ein hypothetischer Asteroid, der von der Venus-Schwerkraft eingefangen wurde.	f	f	6
20	Adonis	41	4200	Ein stark deformierter Brocken, der die Venus auf einer weiten Bahn umkreist.	f	f	6
\.


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.planet (planet_id, name, distance_from_earth, age_in_millions_of_years, decription, has_life, is_spherical, star_id) FROM stdin;
1	Merkur	91	4500	Der kleinste und sonnennächste Planet in unserem System.	f	t	1
2	Venus	41	4500	Ein extrem heißer Planet mit einer dichten, giftigen Atmosphäre.	f	t	1
3	Jupiter	628	4500	Der größte Gasriese in unserem Sonnensystem mit dem Großen Roten Fleck.	f	t	1
4	Saturn	1277	4500	Bekannt für sein spektakuläres und weit reichendes Ringsystem.	f	t	1
5	Centauri Prime	4	4000	Ein erdähnlicher Planet in der habitablen Zone mit flüssigem Wasser.	t	t	2
6	Chiron	4	3800	Ein eisiger Planet am Rande des Alpha-Centauri-Systems.	f	t	2
7	Ragnarok	4	2000	Ein vulkanischer, tektonisch extrem aktiver Himmelskörper.	f	t	2
8	Dog Star Minor	8	200	Ein junger Gasriese, der ein starkes blaues Leuchten reflektiert.	f	t	3
9	Anubis	8	240	Ein Wüstenplanet mit extremen Sandstürmen und hoher Dichte.	f	t	3
10	Inferno	640	8	Ein dem Untergang geweihter Riesenplanet, der extrem nah an seiner sterbenden Sonne kreist.	f	t	4
11	Cinder	640	10	Ein verkohlter Felsplanet, dessen Oberfläche komplett geschmolzen ist.	f	t	4
12	Obsidian	640	9	Ein Planet aus dunklem Gestein, reich an schweren Metallen.	f	t	4
\.


--
-- Data for Name: space_mission; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.space_mission (name, launch_date, planet_id, space_mission_id) FROM stdin;
BepiColombo	2018-10-20	3	1
Juno	2011-08-05	5	2
Hubble	1990-04-24	1	3
\.


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.star (star_id, name, distance_from_earth, age_in_millions_of_years, decription, has_life, is_spherical, galaxy_id) FROM stdin;
1	Alpha Centauri A	4	4850	Der uns am nächsten gelegene Stern im Alpha-Centauri-System (Milchstraße).	f	t	1
2	Sirius A	8	240	Der hellste Stern am irdischen Nachthimmel, auch bekannt als Hundsstern (Milchstraße).	f	t	1
3	Beteigeuze	640	10	Ein massiver roter Überriese am Ende seines Lebenszyklus, der bald zur Supernova wird (Milchstraße).	f	t	1
4	PA-99-N2	2500000	4000	Ein Riesenstern, bei dem das erste Mal ein möglicher Exoplanet außerhalb der Milchstraße entdeckt wurde (Andromeda).	f	t	2
5	M87-Hypergiant	53000000	8000	Ein extrem massereicher, blauer Überriese in der Nähe des galaktischen Zentrums von M87.	f	t	3
6	Polaris	433	70	Der Polarstern, der uns auf der Erde aufgrund seiner stabilen Position die Nordrichtung anzeigt (Milchstraße).	f	t	1
\.


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 6, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 20, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 12, true);


--
-- Name: space_mission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.space_mission_id_seq', 3, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 6, true);


--
-- Name: galaxy galaxy_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_id_key UNIQUE (moon_id);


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
-- Name: planet planet_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_id_key UNIQUE (planet_id);


--
-- Name: space_mission space_mission_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_mission
    ADD CONSTRAINT space_mission_pkey PRIMARY KEY (space_mission_id);


--
-- Name: space_mission space_mission_space_mission_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_mission
    ADD CONSTRAINT space_mission_space_mission_id_key UNIQUE (space_mission_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_id_key UNIQUE (star_id);


--
-- Name: moon fk_moon_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_moon_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_planet_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star fk_star_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

