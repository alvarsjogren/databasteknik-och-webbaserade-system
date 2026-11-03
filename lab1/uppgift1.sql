CREATE DATABASE spel;

--
-- Kategori för spelen
--
CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(100)
);