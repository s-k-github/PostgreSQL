--limit clause
CREATE TABLE EMPLOYEE (
	EMPID SERIAL PRIMARY KEY,
	USERNAME VARCHAR(50),
	CURRENTSALARY BIGINT
);

INSERT INTO
	EMPLOYEE (USERNAME, CURRENTSALARY)
VALUES
	('supriya', 10000),
	('sejal', 20000),
	('kiran', 50000)

--2nd highest salary
SELECT
	*
FROM
	EMPLOYEE
ORDER BY
	CURRENTSALARY DESC
LIMIT
	1
OFFSET
	1

--using dense rank , 3rd highest salary
SELECT *
FROM (
    SELECT *,
           DENSE_RANK() OVER (ORDER BY CURRENTSALARY DESC) AS rnk
    FROM employee
) AS ranked_salaries
WHERE rnk = 3;

--3rd highest using fetch
select * from employee order by currentsalary desc offset 2 fetch first 2 rows only