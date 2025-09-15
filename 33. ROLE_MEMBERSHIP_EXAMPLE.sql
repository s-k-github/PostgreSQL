CREATE TABLE contacts (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    phone VARCHAR(255) NOT NULL
);
INSERT INTO contacts (name, phone) VALUES ('Raju Kumar', '408-102-3459');

CREATE ROLE sup INHERIT LOGIN PASSWORD 'sup';

--Grant the select on the 'forecasts' table to 'sup':
GRANT SELECT ON contacts TO sup;

CREATE ROLE marketing NOINHERIT;
CREATE ROLE planning NOINHERIT;

GRANT ALL ON contacts TO marketing;
GRANT ALL ON contacts TO marketing;

GRANT marketing TO sup;
GRANT marketing TO planning;

--Now, the role Anil can select data from the forecasts table:
SELECT * FROM contacts;



