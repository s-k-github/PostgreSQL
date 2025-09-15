--SETS
CREATE DATABASE SALES2020;

CREATE TABLE SALES2020Q1 (
	ID SERIAL,
	NAME VARCHAR(50) NOT NULL,
	AMOUNT VARCHAR(50),
	PRIMARY KEY (ID)
);

CREATE TABLE SALES2020Q2 (
	ID SERIAL,
	NAME VARCHAR(50) NOT NULL,
	AMOUNT VARCHAR(50),
	PRIMARY KEY (ID)
);

INSERT INTO
	SALES2020Q1 (NAME, AMOUNT)
VALUES
	('Raju ', '121233'),
	('Raju Kumar', '121232'),
	('Nikhil Aggarwal', '254789'),
	('Abhishek Kelenia', '365487');

INSERT INTO
	SALES2020Q2 (NAME, AMOUNT)
VALUES
	('Raju Kumar', '457264'),
	('Nikhil Aggarwal', '365241'),
	('Abhishek Kelenia', '759864');

--1. UNION : used to combine result sets from multiple queries into a single result set. 
SELECT
	*
FROM
	SALES2020Q1
UNION
SELECT
	*
FROM
	SALES2020Q2
ORDER BY
	NAME ASC,
	AMOUNT DESC;

--2. INTERSECT :  used to combine two or more result sets returned by SELECT statements and return the common data among the tables into a single result set.
SELECT
	NAME
FROM
	SALES2020Q1
INTERSECT
SELECT
	NAME
FROM
	SALES2020Q2
	--3. EXCEPT : used to return distinct rows from the first query that are not present in the output of the second query.
SELECT
	NAME
FROM
	SALES2020Q1
EXCEPT
SELECT
	NAME
FROM
	SALES2020Q2