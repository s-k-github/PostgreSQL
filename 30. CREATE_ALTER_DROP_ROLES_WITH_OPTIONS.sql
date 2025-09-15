--With PostgreSQL role creation, database administrators can define roles that control access to database objects, making it easier to enforce security and manage access across users and groups.
--retrieve roles : To get all roles in the current PostgreSQL database server
SELECT * FROM pg_roles where rolname like 'sup%';

--create basic 	role
CREATE ROLE sup_test_role 
LOGIN 
PASSWORD 'sup_test_role';

--create super user : superuser can override all access restrictions within the database therefore we should create this role only when needed. One must be a superuser in order to create another superuser role.
CREATE ROLE sup_test_role_superuser
SUPERUSER 
LOGIN 
PASSWORD 'sup_test_role_superuser';

--Create roles that can create databases
CREATE ROLE sup_test_role_create_DB 
CREATEDB 
LOGIN 
PASSWORD 'sup_test_role_create_DB';

--Create roles with validity period
CREATE ROLE sup_test_role_validity WITH
LOGIN
PASSWORD 'sup_test_role_validity'
VALID UNTIL '2030-01-01';

--Create roles with connection limit that can make 1000 concurrent connections
CREATE ROLE sup_test_role_connection_limit
LOGIN
PASSWORD 'sup_test_role_connection_limit'
CONNECTION LIMIT 4;

--ALTER
--make user superuser
ALTER ROLE sup_test_role_validity SUPERUSER;

--Setting a Password Expiry Date
ALTER ROLE sup_test_role_validity VALID UNTIL '2024-12-31';

--Granting Database Creation Permissions
ALTER ROLE sup_test_role_validity CREATEDB;

--login as role
psql -U sup_test_role_validity -W sales
CREATE TABLE employee(
    employee_id INT GENERATED ALWAYS AS IDENTITY,
    employee_name VARCHAR(150) NOT NULL,
    PRIMARY KEY(employee_id)
);
\du

--drop role
DROP ROLE sup_test_role_validity;
