SELECT game_name, time_played FROM my_games WHERE time_played >= '100 hours';

UPDATE my_games SET time_played = time_played + INTERVAL '10 hours' WHERE game_id = 4;

SELECT game_name, time_played FROM my_games WHERE time_played >= '100 hours';

SELECT publisher_name FROM publishers;

DELETE FROM publishers WHERE publisher_id = 5;

SELECT publisher_name FROM publishers;

SELECT game_name FROM my_games;

DELETE FROM my_games WHERE game_id = 1; -- Kommer inte fungera

DELETE FROM publishers WHERE publisher_id = 2; -- Kommer inte fungera 