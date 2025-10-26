-- car database

DROP DATABASE IF EXISTS car;
CREATE DATABASE car;

\c car;

DROP TABLE IF EXISTS cars;

CREATE TABLE cars (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    brand VARCHAR(50),
    year INT,
    price NUMERIC(10,2)
);

ALTER TABLE cars ADD COLUMN color VARCHAR(30);

ALTER TABLE cars DROP COLUMN brand;

ALTER TABLE cars RENAME TO vehicles;


INSERT INTO vehicles (name, year, price, color)
VALUES ('Malibu', 2023, 30000, 'black'),
       ('Cobalt', 2022, 17000, 'white');

SELECT * FROM vehicles;

UPDATE vehicles SET price = 31000 WHERE name = 'Malibu';

DELETE FROM vehicles WHERE name = 'Cobalt';

-- fruit database

DROP DATABASE IF EXISTS fruit;
CREATE DATABASE fruit;

\c fruit;

DROP TABLE IF EXISTS fruits;

CREATE TABLE fruits (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    color VARCHAR(30),
    price NUMERIC(6,2)
);

ALTER TABLE fruits ADD COLUMN country VARCHAR(50);

ALTER TABLE fruits DROP COLUMN color;

ALTER TABLE fruits RENAME TO products;


INSERT INTO products (name, price, country)
VALUES ('Apple', 2.50, 'Uzbekistan'),
       ('Banana', 3.00, 'Ecuador');

SELECT * FROM products;

UPDATE products SET price = 2.70 WHERE name = 'Apple';

DELETE FROM products WHERE name = 'Banana';


-- animal database

DROP DATABASE IF EXISTS animal;
CREATE DATABASE animal;

\c animal;

DROP TABLE IF EXISTS animals;

CREATE TABLE animals (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    species VARCHAR(50),
    age INT
);

ALTER TABLE animals ADD COLUMN color VARCHAR(30);

ALTER TABLE animals DROP COLUMN species;

ALTER TABLE animals RENAME TO creatures;

INSERT INTO creatures (name, age, color)
VALUES ('Lion', 5, 'golden'),
       ('Elephant', 10, 'gray');

SELECT * FROM creatures;

UPDATE creatures SET age = 6 WHERE name = 'Lion';

DELETE FROM creatures WHERE name = 'Elephant';
