SELECT game_name, time_played FROM my_games WHERE time_played >= '100 hours';

UPDATE my_games SET time_played = time_played + INTERVAL '10 hours' WHERE game_id = 4;

SELECT game_name, time_played FROM my_games WHERE time_played >= '100 hours';

SELECT publisher_name FROM publishers;

DELETE FROM publishers WHERE publisher_id = 5;

SELECT publisher_name FROM publishers;

SELECT * FROM game_categories;

DELETE FROM categories WHERE category_id = 1;

SELECT * FROM game_categories;

INSERT INTO my_games (game_name, time_played, publisher_id) VALUES ('Stardew Valley', '60 hours', 420);
-- Nekas: publisher_id 420 existerar inte

DELETE FROM my_games WHERE game_id = 1;
-- Nekas: game_categories har främmande nycklar som pekar på game_id 1

DELETE FROM publishers WHERE publisher_id = 2;
-- Nekas: spel i my_games har främmande nycklar som pekar på publisher_id 2