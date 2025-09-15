--NULLIF function compares two expressions and returns NULL if they are equal; otherwise, it returns the first expression. This function is particularly useful for handling conditional NULLs and avoiding divide-by-zero errors in SQL queries.
SELECT
	PRODUCT_ID,
	PRODUCT_NAME,
	PRICE * COALESCE(NULLIF(DISCOUNT, ''), 0.4) --if discount is null or empty string then multiply with 0.4
FROM
	PRODUCTS;