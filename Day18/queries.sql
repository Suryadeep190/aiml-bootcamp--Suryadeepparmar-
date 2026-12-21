-- Q1: Show the first 10 rows from the sales table.
SELECT *
FROM sales
LIMIT 10;


-- Q2: Count the total number of orders.
SELECT COUNT(*) AS total_orders
FROM sales;


-- Q3: Show all orders where the quantity is 5.
SELECT *
FROM sales
WHERE quantity = 5;


-- Q4: List all products belonging to the Electronics category.
SELECT *
FROM products
WHERE category = 'Electronics';


-- Q5: Show the 5 most expensive products.
SELECT *
FROM products
ORDER BY unit_price DESC
LIMIT 5;


-- Q6: Count the number of customers in each region.
SELECT
    region,
    COUNT(*) AS total_customers
FROM customers
GROUP BY region;


-- Q7: Calculate the total quantity sold for each product.
SELECT
    product_id,
    SUM(quantity) AS total_quantity
FROM sales
GROUP BY product_id;


-- Q8: Calculate the average unit price for each product category.
SELECT
    category,
    AVG(unit_price) AS average_price
FROM products
GROUP BY category;


-- Q9: Find products that have more than 50 orders.
SELECT
    product_id,
    COUNT(*) AS total_orders
FROM sales
GROUP BY product_id
HAVING COUNT(*) > 50;


-- Q10: Find the highest and lowest unit prices in the products table.
SELECT
    MAX(unit_price) AS highest_price,
    MIN(unit_price) AS lowest_price
FROM products;


-- Q11: Join sales and products to show each order's product name and price.
SELECT
    sales.order_id,
    products.product_name,
    products.unit_price
FROM sales
JOIN products
    ON sales.product_id = products.product_id;


-- Q12: Calculate the total revenue from all sales.
SELECT
    SUM(sales.quantity * products.unit_price) AS total_revenue
FROM sales
JOIN products
    ON sales.product_id = products.product_id;


-- Q13: Calculate total revenue for each region.
SELECT
    customers.region,
    SUM(sales.quantity * products.unit_price) AS total_revenue
FROM sales
JOIN products
    ON sales.product_id = products.product_id
JOIN customers
    ON sales.customer_id = customers.customer_id
GROUP BY customers.region;


-- Q14: Calculate total revenue for each product category.
SELECT
    products.category,
    SUM(sales.quantity * products.unit_price) AS total_revenue
FROM sales
JOIN products
    ON sales.product_id = products.product_id
GROUP BY products.category;


-- Q15: Count sales records whose customer IDs are missing from the customers table.
SELECT
    COUNT(*) AS missing_customer_sales
FROM sales
LEFT JOIN customers
    ON sales.customer_id = customers.customer_id
WHERE customers.customer_id IS NULL;


-- Q16: Rank all products according to their total revenue.
SELECT
    product_id,
    total_revenue,
    RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS product_rank
FROM (
    SELECT
        sales.product_id,
        SUM(sales.quantity * products.unit_price) AS total_revenue
    FROM sales
    JOIN products
        ON sales.product_id = products.product_id
    GROUP BY sales.product_id
) AS product_sales;


-- Q17: Calculate the running total of revenue by month.
SELECT
    month,
    monthly_revenue,
    SUM(monthly_revenue) OVER (
        ORDER BY month
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM (
    SELECT
        strftime('%Y-%m', sales.date) AS month,
        SUM(sales.quantity * products.unit_price) AS monthly_revenue
    FROM sales
    JOIN products
        ON sales.product_id = products.product_id
    GROUP BY strftime('%Y-%m', sales.date)
) AS monthly_sales
ORDER BY month;


-- Q18: Rank products within each category based on total quantity sold.
SELECT
    category,
    product_name,
    total_quantity,
    RANK() OVER (
        PARTITION BY category
        ORDER BY total_quantity DESC
    ) AS product_rank
FROM (
    SELECT
        products.category,
        products.product_name,
        SUM(sales.quantity) AS total_quantity
    FROM sales
    JOIN products
        ON sales.product_id = products.product_id
    GROUP BY
        products.category,
        products.product_name
) AS category_sales;


-- Q19: Find products whose revenue is above the average product revenue using a CTE.
WITH product_revenue AS (
    SELECT
        products.product_id,
        products.product_name,
        SUM(sales.quantity * products.unit_price) AS total_revenue
    FROM sales
    JOIN products
        ON sales.product_id = products.product_id
    GROUP BY
        products.product_id,
        products.product_name
)
SELECT *
FROM product_revenue
WHERE total_revenue > (
    SELECT AVG(total_revenue)
    FROM product_revenue
);


-- Q20: Calculate each region's revenue as a percentage of total revenue.
SELECT
    customers.region,
    SUM(sales.quantity * products.unit_price) AS regional_revenue,
    ROUND(
        SUM(sales.quantity * products.unit_price) * 100.0 /
        (
            SELECT SUM(s.quantity * p.unit_price)
            FROM sales AS s
            JOIN products AS p
                ON s.product_id = p.product_id
        ),
        2
    ) AS revenue_percentage
FROM sales
JOIN products
    ON sales.product_id = products.product_id
JOIN customers
    ON sales.customer_id = customers.customer_id
GROUP BY customers.region;