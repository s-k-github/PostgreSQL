CREATE TABLE book_availability (
    book_id INT NOT NULL PRIMARY KEY,
    available BOOLEAN NOT NULL
);

INSERT INTO book_availability (book_id, available)
VALUES
    (100, TRUE),
    (200, FALSE),--false
    (300, 't'),
    (400, '1'),
    (500, 'y'),
    (600, 'yes'),
    (700, 'no'),--false
    (800, '0');--false

--return false records
SELECT
    *
FROM
    book_availability
WHERE NOT AVAILABLE 