-- INSERT
INSERT INTO my_games (game_name, time_played, publisher_id) VALUES ('Zelda: Breath of the Wild', '120 hours', 5);
INSERT INTO game_categories (game_id, category_id) VALUES (7, 2), (7, 6);

-- SELECT: spel med kategorier via kopplingstabellen (M:N)
SELECT game_name, category_name
FROM my_games
JOIN game_categories USING (game_id)
JOIN categories USING (category_id)
ORDER BY game_name;

-- UPDATE
UPDATE my_games SET time_played = time_played + INTERVAL '10 hours' WHERE game_id = 4;
SELECT game_name, time_played FROM my_games WHERE game_id = 4;

-- DELETE med ON DELETE CASCADE: kopplingarna till RPG försvinner
DELETE FROM categories WHERE category_id = 1;
SELECT * FROM game_categories;

-- DELETE med ON DELETE SET NULL: spelen blir kvar utan publisher
DELETE FROM publishers WHERE publisher_id = 2;
SELECT game_name, publisher_id FROM my_games;

-- Nekas: publisher_id 420 existerar inte
INSERT INTO my_games (game_name, time_played, publisher_id) VALUES ('Stardew Valley', '60 hours', 420);

-- Nekas: game_categories pekar på game_id 1
DELETE FROM my_games WHERE game_id = 1;
