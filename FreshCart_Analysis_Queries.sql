SELECT * FROM freshcart_db.orders;
-- Total orders by delivery status
SELECT
    delivery_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY delivery_status
ORDER BY total_orders DESC;

-- Monthly Delivered Revenue and Profit
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    SUM(o.quantity * o.unit_price *
        (1 - o.discount_pct / 100)) AS total_revenue,
    SUM((o.quantity * o.unit_price *
        (1 - o.discount_pct / 100)) -
        (o.quantity * p.cost_price)) AS total_profit
FROM orders o
JOIN products p
    ON o.product_name = p.product_name
WHERE o.delivery_status = 'Delivered'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY month;

-- Revenue and Profit by Category
SELECT
    o.category,
    SUM(o.quantity * o.unit_price *
        (1 - o.discount_pct / 100)) AS total_revenue,
    SUM((o.quantity * o.unit_price *
        (1 - o.discount_pct / 100)) -
        (o.quantity * p.cost_price)) AS total_profit
FROM orders o
JOIN products p
    ON o.product_name = p.product_name
WHERE o.delivery_status = 'Delivered'
GROUP BY o.category
ORDER BY total_revenue DESC;

-- Cancellation Rate by City
SELECT
    city,
    COUNT(*) AS total_orders,
    SUM(CASE
        WHEN delivery_status = 'Cancelled' THEN 1
        ELSE 0
    END) AS cancelled_orders,
    ROUND(
        SUM(CASE
            WHEN delivery_status = 'Cancelled' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS cancellation_rate_pct
FROM orders
GROUP BY city
ORDER BY cancellation_rate_pct DESC;

-- Top 10 Products by Delivered Revenue
SELECT
    product_name,
    SUM(quantity * unit_price *
        (1 - discount_pct / 100)) AS total_revenue
FROM orders
WHERE delivery_status = 'Delivered'
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 10;

-- Payment Mode Distribution
SELECT
    payment_mode,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders),
        2
    ) AS percentage
FROM orders
GROUP BY payment_mode
ORDER BY total_orders DESC;