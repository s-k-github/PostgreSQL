CREATE TABLE EMPLOYEE (
	ID SERIAL PRIMARY KEY,
	NAME VARCHAR(50),
	DEPARTMENT VARCHAR(50),
	SALARY NUMERIC(10, 2),
	JOINING_DATE DATE,
	LAST_LOGIN TIMESTAMP,
	ACTIVE BOOLEAN,
	SKILLS TEXT[],
	EXTRA JSONB
);

INSERT INTO
	EMPLOYEE (
		NAME,
		DEPARTMENT,
		SALARY,
		JOINING_DATE,
		LAST_LOGIN,
		ACTIVE,
		SKILLS,
		EXTRA
	)
VALUES
	(
		'Alice',
		'HR',
		50000.00,
		'2020-01-15',
		'2024-12-20 09:30:00',
		TRUE,
		ARRAY['Excel', 'Recruitment'],
		'{"level": "senior", "location": "Mumbai"}'
	),
	(
		'Bob',
		'IT',
		75000.50,
		'2019-07-10',
		'2025-02-05 14:15:00',
		FALSE,
		ARRAY['Java', 'Postgres', 'Docker'],
		'{"level": "mid", "location": "Pune"}'
	),
	(
		'Charlie',
		'Finance',
		60000.75,
		'2021-03-22',
		'2025-01-12 11:45:00',
		TRUE,
		ARRAY['Excel', 'Accounting'],
		'{"level": "junior", "location": "Delhi"}'
	),
	(
		'Diana',
		'IT',
		90000.00,
		'2018-11-30',
		'2025-03-01 18:00:00',
		TRUE,
		ARRAY['Python', 'AI', 'ML'],
		'{"level": "senior", "location": "Mumbai"}'
	);

SELECT
	DEPARTMENT,
	MAX(SALARY) AS MAX_SALARY,
	MIN(SALARY) AS MIN_SALARY,
	SUM(SALARY) AS TOTAL_SALARY,
	TO_CHAR(AVG(SALARY), '99999999999999999D99') AS AVERAGE_SALARY_OF_DEPT,
	COUNT(DEPARTMENT) AS TOTAL_DEPT
FROM
	EMPLOYEE
GROUP BY
	DEPARTMENT

--get the first salary in each department (by joining date)
--get the last salary in each department (by joining date)
--get the 2nd employee’s salary in each department
--UNBOUNDED PRECEDING : Start at the first row in the partition
--UNBOUNDED FOLLOWING : Go all the way to the last row in the partition
--default is RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW, where CURRENT ROW returns end at the current row only

SELECT 
    department,
    name,
    salary,
    FIRST_VALUE(salary) OVER (PARTITION BY department ORDER BY joining_date ASC) AS first_salary,
	LAST_VALUE(salary) OVER  (PARTITION BY department ORDER BY joining_date ASC
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS last_salary,
	NTH_VALUE(salary, 2) OVER (PARTITION BY department ORDER BY joining_date ASC
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS second_salary
FROM EMPLOYEE;

--The ROW_NUMBER() function is particularly useful in the following scenarios:
--Pagination: When displaying large datasets, ROW_NUMBER() can help in retrieving a specific range of records.
--Ranking: It can be used to assign ranks to rows based on specific criteria.
--Removing Duplicates: It can help identify duplicates by numbering rows within groups.
SELECT 
    id, 
    name, 
    department, 
    salary,
    ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM employee;
SELECT 
    id, 
    name, 
    department, 
    salary,
    ROW_NUMBER() OVER (PARTITION BY department ORDER BY salary DESC) AS row_num--assign row numbers within each department.
FROM employee;
WITH RankedEmployees AS (
    SELECT 
        id, 
        name, 
        department, 
        salary,
        ROW_NUMBER() OVER (PARTITION BY department ORDER BY salary DESC) AS --find the highest-paid employee in each department.
    FROM employee
)
SELECT * 
FROM RankedEmployees 
WHERE row_num = 1;

--current_date(),current_time()
select current_date,current_time;

--EXTRACT()
SELECT EXTRACT(YEAR FROM TIMESTAMP '2020-12-31 13:30:15'),
	   EXTRACT(QUARTER FROM TIMESTAMP '2020-12-31 13:30:15'),
	   EXTRACT(MONTH FROM TIMESTAMP '2020-12-31 13:30:15'),
       EXTRACT(DAY FROM TIMESTAMP '2020-12-31 13:30:15');


DO $$
DECLARE
    my_date TIMESTAMP := '2020-12-31 13:30:15';
BEGIN
    RAISE NOTICE 'Year: %, Quarter: %, Month: %, Day: %',
        EXTRACT(YEAR FROM my_date),
        EXTRACT(QUARTER FROM my_date),
        EXTRACT(MONTH FROM my_date),
        EXTRACT(DAY FROM my_date);
END $$;

--CONCAT()
select concat('supriya',' K.',' Jadhav ' );

--FORMAT()
SELECT FORMAT('Hello, %s', 'Geeks!!');

select upper('supriya')
select lower('jadhav')

SELECT REPLACE('Hello World', 'World', 'PostgreSQL') AS replaced_string;

--get strings with @
select   REGEXP_MATCHES('Learning@supriyakolhe#supriyajadhav', '@([A-Za-z0-9_]+)', 'g');

