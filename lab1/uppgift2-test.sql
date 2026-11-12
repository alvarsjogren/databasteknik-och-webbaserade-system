-- 2.1
SELECT employees.first_name, employees.last_name
FROM employees;


-- 2.2
SELECT employees.home_phone
FROM employees
WHERE employees.title = 'Vice President, Sales';


-- 2.3
SELECT suppliers.company_name, suppliers.contact_name, suppliers.contact_title
FROM suppliers
WHERE suppliers.company_name = 'Svensk Sjöföda AB';


-- 2.4
SELECT employees.first_name, employees.last_name, employees.birth_date
FROM employees
ORDER BY birth_date DESC;


-- 2.5
SELECT customers.company_name, customers.country, customers.city
FROM customers
ORDER BY country, city ASC;


-- 2.6
SELECT employees.first_name, employees.last_name
FROM employees
WHERE last_name LIKE '%an%';


-- 2.7
SELECT employees.first_name, employees.last_name, employees.title
FROM employees
WHERE title LIKE '%Vice%'
   OR title LIKE '%President%'
   OR title LIKE '%Manager%';


--2.8
SELECT products.product_name, products.unit_price, products.unit_price * 1.07 
AS new_unit_price 
FROM products;


--2.9
SELECT products.product_name, products.unit_price * products.units_in_stock 
AS inventory_value
FROM products;


-- 2.10
SELECT products.product_name, products.units_in_stock, products.reorder_level
FROM products 
WHERE reorder_level > units_in_stock;


-- 2.11
SELECT products.product_name, products.units_in_stock, products.units_on_order, products.reorder_level
FROM products 
WHERE reorder_level > (units_in_stock + units_on_order);


-- 2.12
SELECT categories.category_name 
FROM products 
JOIN categories ON (categories.category_id = products.category_id) 
WHERE product_name = 'Lakkalikööri';


-- 2.13
SELECT suppliers.company_name, suppliers.company_name
FROM products 
JOIN suppliers ON (suppliers.supplier_id = products.supplier_id) 
WHERE product_name = 'Gravad lax';


-- 2.14
-- Maybe later
;

-- 2.15
SELECT COUNT(employees.title) 
FROM employees 
WHERE title = 'Sales Representative';


-- 2.16
-- I chose not to include the discount since the task asks for total value, not earnings
SELECT SUM(order_details.unit_price * order_details.quantity) 
FROM order_details 
JOIN orders ON (orders.order_id = order_details.order_id)
WHERE order_date = '1996-12-12';


-- 2.17
-- 2.18
-- Maybe later
;


-- 2.19
SELECT products.product_name, products.unit_price
FROM products 
WHERE category_id = 4;

UPDATE products 
SET unit_price = unit_price * 1.20
WHERE category_id = 4;

SELECT products.product_name, products.unit_price
FROM products 
WHERE category_id = 4;


-- 2.20
SELECT products.product_name, products.unit_price
FROM products
JOIN suppliers ON (suppliers.supplier_id = products.supplier_id)
WHERE suppliers.company_name = 'Tokyo Traders';

UPDATE products 
SET unit_price = unit_price * 1.10
WHERE products.supplier_id = (
   SELECT suppliers.supplier_id 
   FROM suppliers 
   WHERE company_name = 'Tokyo Traders');

SELECT products.product_name, products.unit_price
FROM products
JOIN suppliers ON (suppliers.supplier_id = products.supplier_id)
WHERE suppliers.company_name = 'Tokyo Traders';