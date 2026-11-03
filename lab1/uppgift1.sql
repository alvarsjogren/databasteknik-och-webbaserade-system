DROP TABLE IF EXISTS categories CASCADE;

--
-- Kategori för spelen
--
CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(100)
);