--revoke permissions
--1. login as user
psql -U postgres -d dvdrental

--revoke select permission
REVOKE SELECT
ON players
FROM sup;

--revoke all permissions
REVOKE ALL
ON players
FROM sup;