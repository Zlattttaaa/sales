CREATE DATABASE sales_database;
USE sales_database;

CREATE TABLE sales (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product VARCHAR(100),
    price DECIMAL(10,2),
    quantity INT
);

INSERT INTO sales (product, price, quantity) VALUES
('Laptop', 1000, 5),
('Phone', 700, 3),
('Tablet', 500, 2),
('Printer', 300, 4);

-- 1. всі дані
SELECT * FROM sales;

-- 2. перші 2 записи
SELECT * FROM sales LIMIT 2;

-- 3. загальна сума
SELECT SUM(price * quantity) AS total_cost FROM sales;

-- 4. групування
SELECT product,
       SUM(quantity) AS total_quantity,
       AVG(price) AS avg_price
FROM sales
GROUP BY product;

