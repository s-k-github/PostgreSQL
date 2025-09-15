--CAST function is a flexible operator that allows us to change the data type of an expression to a target data type.
SELECT
	CAST('2020-01-01' AS DATE),
	CAST('01-OCT-2020' AS DATE),
	CAST('true' AS BOOLEAN),
	CAST('false' AS BOOLEAN),
	CAST('T' AS BOOLEAN),
	CAST('F' AS BOOLEAN);
SELECT
	'100'::INTEGER;