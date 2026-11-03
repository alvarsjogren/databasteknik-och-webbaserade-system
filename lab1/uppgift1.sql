DROP TABLE IF EXISTS categories, my_games, game_categories, publishers CASCADE;

--
-- Kategori för spelen
--
CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

--
-- Publishers för spelen
--
CREATE TABLE publishers (
    publisher_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    publisher_name VARCHAR(100) NOT NULL
);


--
-- Mina spel
--
CREATE TABLE my_games (
    game_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    game_name VARCHAR(100) NOT NULL,
    time_played INTERVAL NOT NULL DEFAULT '0 hours',
    publisher_id INT REFERENCES publishers(publisher_id)
);


--
-- Kopplings tabell för spel kategorier
--
CREATE TABLE game_categories (
    game_id     INT REFERENCES my_games(game_id),
    category_id INT REFERENCES categories(category_id),
    PRIMARY KEY (game_id, category_id)
);

--
-- Kategori för spelen
--
INSERT INTO categories (category_name) VALUES
    ('RPG'),
    ('Action'),
    ('Sandbox'),
    ('Metroidvania'),
    ('Survival'),
    ('Open World');


INSERT INTO publishers (publisher_name) VALUES
    ('Mojang Studios'),
    ('Bethesda Softworks'),
    ('CD Projekt');


INSERT INTO my_games (game_name, time_played, publisher_id) VALUES ('Minecraft', '1337 hours', 1);
INSERT INTO my_games (game_name, time_played, publisher_id) VALUES ('Fallout 4', '213 hours', 2);

INSERT INTO game_categories (game_id, category_id) VALUES
    (1, 3),
    (1, 5),
    (1, 6),
    (2, 1),
    (2, 2),
    (2, 6);