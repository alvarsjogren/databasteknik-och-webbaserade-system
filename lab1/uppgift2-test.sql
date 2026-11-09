SELECT employees.first_name, employees.last_name
FROM employees;


SELECT employees.home_phone
FROM employees
WHERE employees.title = 'Vice President, Sales';


SELECT suppliers.company_name, suppliers.contact_name, suppliers.contact_title
FROM suppliers
WHERE suppliers.company_name = 'Svensk Sjöföda AB';


SELECT employees.first_name, employees.last_name, employees.birth_date
FROM employees
ORDER BY birth_date DESC;


SELECT customers.company_name, customers.country, customers.city
FROM customers
ORDER BY country, city ASC;


SELECT employees.first_name, employees.last_name
FROM employees
WHERE last_name LIKE '%an%';


SELECT employees.first_name, employees.last_name, employees.title
FROM employees
WHERE title LIKE '%Vice%'
   OR title LIKE '%President%'
   OR title LIKE '%Manager%';
