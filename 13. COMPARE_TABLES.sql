--The EXCEPT operator returns the rows from the first table that are not in the second table.
--Return inactive projects that exist in project table
SELECT
	PID,
	PNAME
FROM
	PROJECT
EXCEPT
SELECT
	PID,
	PNAME
FROM
	ACTIVE_PROJECT;

--Using full outer join
--The FULL OUTER JOIN approach is another powerful technique for comparing tables. 
--It returns all rows when there is a match in either table, and fills with NULL where there is no match.
SELECT
	PID,
	PNAME,
	JOINING_DATE
FROM
	PROJECT
	FULL OUTER JOIN ACTIVE_PROJECTS USING (PID, PNAME)
WHERE
	PROJECT.PIS IS NULL
	OR ACTIVE_PROJECTS.PID IS NULL;