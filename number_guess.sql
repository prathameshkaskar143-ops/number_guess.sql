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
    user_id integer,
    guesses integer NOT NULL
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
    username character varying(22) NOT NULL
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

INSERT INTO public.games VALUES (1, 1, 883);
INSERT INTO public.games VALUES (2, 1, 897);
INSERT INTO public.games VALUES (3, 2, 665);
INSERT INTO public.games VALUES (4, 2, 858);
INSERT INTO public.games VALUES (5, 1, 198);
INSERT INTO public.games VALUES (6, 1, 745);
INSERT INTO public.games VALUES (7, 1, 224);
INSERT INTO public.games VALUES (8, 3, 9);
INSERT INTO public.games VALUES (9, 4, 857);
INSERT INTO public.games VALUES (10, 4, 657);
INSERT INTO public.games VALUES (11, 5, 363);
INSERT INTO public.games VALUES (12, 5, 963);
INSERT INTO public.games VALUES (13, 4, 778);
INSERT INTO public.games VALUES (14, 4, 389);
INSERT INTO public.games VALUES (15, 4, 532);
INSERT INTO public.games VALUES (16, 6, 945);
INSERT INTO public.games VALUES (17, 6, 895);
INSERT INTO public.games VALUES (18, 7, 606);
INSERT INTO public.games VALUES (19, 7, 46);
INSERT INTO public.games VALUES (20, 6, 337);
INSERT INTO public.games VALUES (21, 6, 776);
INSERT INTO public.games VALUES (22, 6, 543);
INSERT INTO public.games VALUES (23, 8, 23);
INSERT INTO public.games VALUES (24, 8, 871);
INSERT INTO public.games VALUES (25, 9, 109);
INSERT INTO public.games VALUES (26, 9, 105);
INSERT INTO public.games VALUES (27, 8, 427);
INSERT INTO public.games VALUES (28, 8, 274);
INSERT INTO public.games VALUES (29, 8, 464);
INSERT INTO public.games VALUES (30, 10, 226);
INSERT INTO public.games VALUES (31, 10, 821);
INSERT INTO public.games VALUES (32, 11, 35);
INSERT INTO public.games VALUES (33, 11, 429);
INSERT INTO public.games VALUES (34, 10, 636);
INSERT INTO public.games VALUES (35, 10, 735);
INSERT INTO public.games VALUES (36, 10, 664);
INSERT INTO public.games VALUES (37, 12, 137);
INSERT INTO public.games VALUES (38, 12, 941);
INSERT INTO public.games VALUES (39, 13, 511);
INSERT INTO public.games VALUES (40, 13, 954);
INSERT INTO public.games VALUES (41, 12, 306);
INSERT INTO public.games VALUES (42, 12, 592);
INSERT INTO public.games VALUES (43, 12, 50);
INSERT INTO public.games VALUES (44, 14, 519);
INSERT INTO public.games VALUES (45, 14, 965);
INSERT INTO public.games VALUES (46, 15, 476);
INSERT INTO public.games VALUES (47, 15, 656);
INSERT INTO public.games VALUES (48, 14, 127);
INSERT INTO public.games VALUES (49, 14, 785);
INSERT INTO public.games VALUES (50, 14, 868);
INSERT INTO public.games VALUES (51, 16, 207);
INSERT INTO public.games VALUES (52, 16, 950);
INSERT INTO public.games VALUES (53, 17, 489);
INSERT INTO public.games VALUES (54, 17, 652);
INSERT INTO public.games VALUES (55, 16, 64);
INSERT INTO public.games VALUES (56, 16, 877);
INSERT INTO public.games VALUES (57, 16, 803);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1775225866422');
INSERT INTO public.users VALUES (2, 'user_1775225866421');
INSERT INTO public.users VALUES (3, 'pk');
INSERT INTO public.users VALUES (4, 'user_1775225949856');
INSERT INTO public.users VALUES (5, 'user_1775225949855');
INSERT INTO public.users VALUES (6, 'user_1775226002955');
INSERT INTO public.users VALUES (7, 'user_1775226002954');
INSERT INTO public.users VALUES (8, 'user_1775226042289');
INSERT INTO public.users VALUES (9, 'user_1775226042288');
INSERT INTO public.users VALUES (10, 'user_1775226138634');
INSERT INTO public.users VALUES (11, 'user_1775226138633');
INSERT INTO public.users VALUES (12, 'user_1775226333836');
INSERT INTO public.users VALUES (13, 'user_1775226333835');
INSERT INTO public.users VALUES (14, 'user_1775226343451');
INSERT INTO public.users VALUES (15, 'user_1775226343450');
INSERT INTO public.users VALUES (16, 'user_1775226493517');
INSERT INTO public.users VALUES (17, 'user_1775226493516');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 57, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 17, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

#!/bin/bash
# database setup
# game logic added
# input validation
# improved queries
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read USERNAME

USER_INFO=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")

if [[ -z $USER_INFO ]]
then
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  INSERT_USER=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")
  USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")
else
  USER_ID=$USER_INFO

  GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM games WHERE user_id=$USER_ID")
  BEST_GAME=$($PSQL "SELECT MIN(guesses) FROM games WHERE user_id=$USER_ID")

  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))
GUESS_COUNT=0

echo "Guess the secret number between 1 and 1000:"

while true
do
  read GUESS

  if ! [[ $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    continue
  fi

  ((GUESS_COUNT++))

  if [[ $GUESS -gt $SECRET_NUMBER ]]
  then
    echo "It's lower than that, guess again:"
  elif [[ $GUESS -lt $SECRET_NUMBER ]]
  then
    echo "It's higher than that, guess again:"
  else
    echo "You guessed it in $GUESS_COUNT tries. The secret number was $SECRET_NUMBER. Nice job!"
    INSERT_GAME=$($PSQL "INSERT INTO games(user_id, guesses) VALUES($USER_ID, $GUESS_COUNT)")
    break
  fi
done
