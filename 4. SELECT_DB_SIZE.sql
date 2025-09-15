--size of SavingRecord database in bytes
SELECT pg_database_size('SavingRecord');

--size of SavingRecord database
SELECT pg_size_pretty (
        pg_database_size ('SavingRecord')
    );

--size of all database in server
SELECT
    pg_database.datname,
    pg_size_pretty(pg_database_size(pg_database.datname)) AS size
FROM pg_database;

--list all database
SELECT datname FROM pg_database;

--list all tables in current database
SELECT *
FROM pg_catalog.pg_tables
WHERE schemaname != 'pg_catalog' AND
    schemaname != 'information_schema';
