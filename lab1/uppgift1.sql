DROP TABLE IF EXISTS categories, my_games, game_categories CASCADE;

--
-- Mina spel
--
CREATE TABLE my_games (
    game_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    game_name VARCHAR(100),
    game_time_played INTERVAL
);

--
-- Kategori för spelen
--
CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(100)
);

--
-- Kopplings tabell för spel kategorier
--
CREATE TABLE game_categories (
    game_id     INT REFERENCES my_games(game_id),
    category_id INT REFERENCES categories(category_id),
    PRIMARY KEY (game_id, category_id)
);