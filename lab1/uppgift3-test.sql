
-- 3.1
CREATE PROCEDURE increase_product_price()
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE products SET unit_price = unit_price * 1.05;
END;
$$;

SELECT products.product_name, products.unit_price
FROM products
ORDER BY product_id;

CALL increase_product_price();

SELECT products.product_name, products.unit_price
FROM products
ORDER BY product_id;


-- 3.2
-- Maybe later
;


-- 3.3
CREATE VIEW show_product_info AS
SELECT products.product_name, categories.category_name, products.unit_price
FROM products
JOIN categories ON (categories.category_id = products.category_id);

SELECT * FROM show_product_info;


-- 3.4
-- Maybe do later
;


-- 3.5 part 1
BEGIN;

SELECT products.product_name, products.unit_price
FROM products
WHERE product_id < 3;

UPDATE products 
SET unit_price = unit_price * 2 
WHERE product_id = 1;

UPDATE products 
SET unit_price = unit_price * 2 
WHERE product_id = 2;

SELECT products.product_name, products.unit_price
FROM products
WHERE product_id < 3;

ROLLBACK;

SELECT products.product_name, products.unit_price
FROM products
WHERE product_id < 3;

-- 3.5 part 2
BEGIN;

UPDATE products 
SET unit_price = unit_price * 2 
WHERE product_id = 1;

-- Wrong spelling
UPDATE products 
SET unit_prize = unit_prize * 2 
WHERE product_id = 2;

ROLLBACK;

SELECT products.product_name, products.unit_price 
FROM products WHERE product_id = 1;
