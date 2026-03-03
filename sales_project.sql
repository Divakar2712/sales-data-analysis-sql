-- Sales Data Analysis Project
-- Created by Nataraj Divakar

USE sales_analysis;

SELECT SUM(quantity * price) AS total_revenue
FROM sales;

SELECT region,
       SUM(quantity * price) AS revenue
FROM sales
GROUP BY region
ORDER BY revenue DESC;

SELECT product,
       SUM(quantity) AS total_sold
FROM sales
GROUP BY product
ORDER BY total_sold DESC
LIMIT 1;

SELECT category,
       SUM(quantity * price) AS revenue
FROM sales
GROUP BY category;

SELECT AVG(quantity * price) AS average_order_value
FROM sales;
