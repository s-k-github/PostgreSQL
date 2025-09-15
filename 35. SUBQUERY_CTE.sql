--Subquery and CTE
-- Film table
CREATE TABLE film (
    film_id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    length INT NOT NULL
);

-- Category table
CREATE TABLE category (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

-- Junction table
CREATE TABLE film_category (
    film_id INT REFERENCES film(film_id),
    category_id INT REFERENCES category(category_id),
    PRIMARY KEY (film_id, category_id)
);

-- Categories
INSERT INTO category (name) VALUES
('Action'),
('Drama'),
('Comedy'),
('Sci-Fi'),
('Thriller'),
('Action'); -- duplicate name for testing

-- Films
INSERT INTO film (title, length) VALUES
('Fast & Furious', 120),      -- Action
('The Godfather', 175),       -- Drama
('Avengers', 150),            -- Action
('Titanic', 195),             -- Drama
('Superbad', 110),            -- Comedy
('Inception', 148),           -- Sci-Fi + Action
('Joker', 122),               -- Drama
('Duplicate Film', 100),      -- duplicate name
('Duplicate Film', 100),      -- duplicate name
('Short Movie', 50),          -- very short
('Epic Movie', 220);          -- very long (for ANY/ALL testing)

-- Film ↔ Category mapping
INSERT INTO film_category (film_id, category_id) VALUES
(1, 1), -- Fast & Furious → Action
(2, 2), -- The Godfather → Drama
(3, 1), -- Avengers → Action
(4, 2), -- Titanic → Drama
(5, 3), -- Superbad → Comedy
(6, 4), -- Inception → Sci-Fi
(6, 1), -- Inception → Action
(7, 2), -- Joker → Drama
(8, 5), -- Duplicate Film → Thriller
(9, 5), -- Duplicate Film (again) → Thriller
(10, 3), -- Short Movie → Comedy
(11, 1), -- Epic Movie → Action
(11, 4); -- Epic Movie → Sci-Fi

--1. ANY Operator : comparing a scalar value against a set of values returned by a subquery. 
SELECT title
FROM film
WHERE length >= ANY (SELECT length FROM film WHERE length > 180);

--2. ALL : max is considered here in equation
SELECT title
FROM film
WHERE length >= ALL (SELECT length FROM film WHERE length > 180);

--3. EXISTS: all films that belong to the Action category
SELECT f.title
FROM film f
WHERE EXISTS (
    SELECT 1 FROM film_category fc WHERE fc.film_id = f.film_id AND category_id = 1
);
--same ad above using join
SELECT DISTINCT f.title
FROM film f
JOIN film_category fc
  ON f.film_id = fc.film_id
WHERE fc.category_id = 1;

--4. CTE: duplicate film
WITH RankedFilms AS (
  SELECT film_id, title, length,
         ROW_NUMBER() OVER (PARTITION BY title, length ORDER BY film_id) AS rn
  FROM film
)
SELECT * FROM film
WHERE film_id IN (SELECT film_id FROM RankedFilms WHERE rn > 1);
