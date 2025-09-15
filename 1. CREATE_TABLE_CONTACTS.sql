CREATE TABLE CONTACTS (
	ID SERIAL PRIMARY KEY,
	NAME VARCHAR(100),
	PHONES TEXT[]
);

INSERT INTO
	CONTACTS (NAME, PHONES)
VALUES
	('Raju Kumar', '{"(408)-589-5841"}'),
	('Nikhil Aggarwal', '{"(408)-589-5841"}'),
	('Anshul Aggarwal', '{"(408)-589-5841"}'),
	(
		'Puja Singh',
		'{"(408)-589-5842", "(408)-589-58423"}'
	);

SELECT
	NAME,
	PHONES
FROM
	CONTACTS
WHERE
	'(408)-589-5842' = ANY (PHONES);



	