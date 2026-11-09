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
AS inventory_unit_price 
FROM products;


-- 2.10
SELECT products.product_name, products.units_in_stock, products.reorder_level
FROM products 
WHERE reorder_level > units_in_stock;


-- 2.11
SELECT products.product_name, products.units_in_stock, products.units_on_order, products.reorder_level
 FROM products 
 WHERE reorder_level > (units_in_stock + units_on_order);