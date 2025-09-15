--granting permissions
--1. create role
CREATE ROLE sup
LOGIN 
PASSWORD 'sup';

--2. create table
CREATE TABLE players (
    player_id INT GENERATED ALWAYS AS IDENTITY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(25) NOT NULL,
    PRIMARY KEY(player_id)
);

--3. attempting to Select Data
SELECT * FROM players;
ERROR:  permission denied for table players

--4. granting SELECT Privilege
GRANT SELECT 
ON players
TO sup;

GRANT ALL 
ON players
TO sup;

GRANT INSERT, UPDATE, DELETE
ON players
TO sup;