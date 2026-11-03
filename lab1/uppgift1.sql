DROP TABLE IF EXISTS categories, my_games CASCADE;


CREATE TABLE my_games (
    game_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    game_name VARCHAR(100)
);

--
-- Kategori för spelen
--
CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(100)
);