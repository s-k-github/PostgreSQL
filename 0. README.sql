--connect using cmd
--1. make sure both path in environment variable are pointing inside bin
--if so run below query to work on company db. note case sensitive so if types company, will throw error
psql -d Company -U postgres -h localhost


--start sql shell(psql) from windows search
Server [localhost]: localhost
Database [postgres]: postgres
Port [5432]: 5432
Username [postgres]: postgres
Password for user postgres:
psql (17.6)
WARNING: Console code page (437) differs from Windows code page (1252)
         8-bit characters might not work correctly. See psql reference
         page "Notes for Windows users" for details.
Type "help" for help.

postgres=#

--view all created user details 
\du
