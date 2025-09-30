USE elevate_labs;

-- 1️⃣ Drop tables if they exist
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;

-- 2️⃣ Create products table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);

-- 3️⃣ Insert sample products
INSERT INTO products (product_id, product_name, category) VALUES
(101, 'Laptop', 'Electronics'),
(102, 'Mobile Phone', 'Electronics'),
(103, 'Desk Chair', 'Furniture'),
(104, 'Office Desk', 'Furniture'),
(105, 'Headphones', 'Accessories');

-- 4️⃣ Create orders table
CREATE TABLE orders (
    order_id INT,
    order_date DATE,
    amount DECIMAL(10,2),
    product_id INT,
    PRIMARY KEY(order_id),
    FOREIGN KEY(product_id) REFERENCES products(product_id)
);

-- 5️⃣ Insert sample orders
INSERT INTO orders (order_id, order_date, amount, product_id) VALUES
(1, '2023-01-05', 250.00, 101),
(2, '2023-01-15', 150.00, 102),
(3, '2023-01-20', 400.00, 103),
(4, '2023-02-02', 300.00, 101),
(5, '2023-02-10', 500.00, 104),
(6, '2023-02-22', 200.00, 102),
(7, '2023-03-01', 700.00, 105),
(8, '2023-03-15', 350.00, 101),
(9, '2023-03-25', 450.00, 103),
(10, '2023-04-05', 600.00, 104),
(11, '2023-04-18', 800.00, 105),
(12, '2023-04-28', 300.00, 101),
(13, '2023-05-06', 900.00, 103),
(14, '2023-05-12', 400.00, 102),
(15, '2023-05-30', 750.00, 104);

-- Total revenue & order count
SELECT 
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders;

-- Orders in March 2023 (WHERE + ORDER BY)
SELECT * 
FROM orders
WHERE YEAR(order_date) = 2023 AND MONTH(order_date) = 3
ORDER BY amount DESC;

-- Monthly sales trend
SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY year, month
ORDER BY year, month;

-- Join orders with products to get category-level sales
SELECT 
    p.category,
    YEAR(o.order_date) AS year,
    MONTH(o.order_date) AS month,
    SUM(o.amount) AS category_revenue
FROM orders o
INNER JOIN products p ON o.product_id = p.product_id
GROUP BY p.category, year, month
ORDER BY year, month;

-- Find the month with the highest revenue
SELECT year, month, total_revenue
FROM (
    SELECT 
        YEAR(order_date) AS year,
        MONTH(order_date) AS month,
        SUM(amount) AS total_revenue
    FROM orders
    GROUP BY year, month
) AS monthly_sales
ORDER BY total_revenue DESC
LIMIT 1;

-- Average order value per month
SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    AVG(amount) AS avg_order_value
FROM orders
GROUP BY year, month;

-- Create a view for reusable monthly sales trend
CREATE OR REPLACE VIEW monthly_sales_view AS
SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY year, month;

-- Use the view
SELECT * FROM monthly_sales_view;

-- optimization using indexes

-- Create index on order_date for faster time-based queries
CREATE INDEX idx_order_date ON orders(order_date);

-- Create index on product_id for joins
CREATE INDEX idx_product_id ON orders(product_id);

