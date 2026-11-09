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
