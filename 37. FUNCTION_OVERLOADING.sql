--drop function get_film_list_between_length
CREATE OR REPLACE FUNCTION GET_FILM_LIST_BETWEEN_LENGTH (
	LEN_FROM INT,
	LEN_TO INT,
	CATEGORY_NAME VARCHAR(50),
	RANDOM INT
) RETURNS TABLE (
	FILM_NAME VARCHAR(100),
	LEN INT,
	CATEGORY VARCHAR(50)
) LANGUAGE PLPGSQL AS $$
BEGIN
   RETURN QUERY
   SELECT f.title, f.length, c.name
   FROM film f
   JOIN film_category fc ON f.film_id = fc.film_id
   JOIN category c ON fc.category_id = c.category_id
   WHERE f.length BETWEEN len_from AND len_to
     AND c.name = category_name;
END;
$$;

SELECT
	*
FROM
	GET_FILM_LIST_BETWEEN_LENGTH (90, 120, 'Drama', 20);