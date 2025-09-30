Sales Trend Analysis Using SQL
📝 Objective
Analyze monthly revenue and order volume from the orders table to identify sales trends and business insights.

🛠️ Tools & Technologies
Database: MySQL
Language: SQL

📂 Dataset
Table: orders

Column	Type	Description
order_id	INT	Unique identifier for each order
product_id	INT	ID of the purchased product
order_date	DATE	Date when the order was placed
amount	DECIMAL(10,2)	Revenue generated from the order

📌 Steps & Queries
1. Create Table
CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  product_id INT,
  order_date DATE,
  amount DECIMAL(10,2)
);

2. Insert Sample Data
INSERT INTO orders (order_id, product_id, order_date, amount) VALUES
(1, 101, '2023-01-15', 250.00),
(2, 102, '2023-01-20', 400.00),
(3, 103, '2023-02-05', 300.00),

3. Monthly Revenue & Order Volume
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY year, month
ORDER BY year, month;

4. Filter by Time Period (e.g., 2023 only)
SELECT 
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
WHERE EXTRACT(YEAR FROM order_date) = 2023
GROUP BY month
ORDER BY month;

5. Optimization with Index
CREATE INDEX idx_order_date ON orders(order_date);

📈 Expected Output (Example)
Year	Month	Total Revenue	Total Orders
2023	1	650.00	2
2023	2	750.00	2
2023	3	850.00	2
2023	4	800.00	2
2023	5	850.00	2
📑 Deliverables

SQL Script (task6.sql) with table creation, inserts, and queries

Results Table (screenshot) showing monthly revenue & order volume
