--return single value
CREATE FUNCTION GET_FILM_COUNT (LEN_FROM INT, LEN_TO INT) RETURNS INT LANGUAGE PLPGSQL AS $$
DECLARE
   film_count INTEGER;
BEGIN
   SELECT COUNT(*) 
   INTO film_count
   FROM film
   WHERE length BETWEEN len_from AND len_to;
   
   RETURN film_count;
END;
$$;

--return table
CREATE FUNCTION GET_FILMS_BETWEEN_LENGTH (LEN_FROM INT, LEN_TO INT) RETURNS TABLE (FILM_NAME VARCHAR(100), LEN INT) LANGUAGE PLPGSQL AS $$
BEGIN
   RETURN QUERY
   SELECT title,length
   FROM film
   WHERE length BETWEEN len_from AND len_to;
   
END;
$$;

--return only titles
CREATE FUNCTION GET_FILM_NAMES_BETWEEN_LENGTH (LEN_FROM INT, LEN_TO INT) RETURNS SETOF VARCHAR(100) LANGUAGE PLPGSQL AS $$
BEGIN
   RETURN QUERY
   SELECT title
   FROM film
   WHERE length BETWEEN len_from AND len_to;
   
END;
$$;

SELECT
	GET_FILM_COUNT (0, 190);

SELECT
	GET_FILMS_BETWEEN_LENGTH (0, 190);

SELECT
	GET_FILM_NAMES_BETWEEN_LENGTH (0, 190);

--IN, OUT, INOUT : return single row
CREATE FUNCTION GET_FILM_LIST_BETWEEN_LENGTH (
	IN LEN_FROM INT,
	IN LEN_TO INT,
	OUT FILM_NAME VARCHAR(100),
	OUT LEN INT,
	INOUT RANDOM_DATA VARCHAR(50)
) LANGUAGE PLPGSQL AS $$
BEGIN
   SELECT title,length,random_data
   INTO film_name,len,random_data
   FROM film
   WHERE length BETWEEN len_from AND len_to;
   
END;
$$;

SELECT
	*
FROM
	GET_FILM_LIST_BETWEEN_LENGTH (0, 190, 'random');

--to return table 
CREATE OR REPLACE FUNCTION get_film_list_between_length (
    len_from INT,
    len_to   INT
)
RETURNS TABLE (
    film_name VARCHAR(100),
    len       INT
)
LANGUAGE plpgsql
AS $$
BEGIN
   RETURN QUERY
   SELECT title, length
   FROM film
   WHERE length BETWEEN len_from AND len_to;
END;
$$;

select * from get_film_list_between_length(0,190)