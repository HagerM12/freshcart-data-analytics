SELECT COUNT(*) AS total_orders
FROM freshcart.orders;
-- Q1: Total Orders by Delivery Status

SELECT delivery_status,
       COUNT(*) AS total_orders
FROM freshcart.orders
GROUP BY delivery_status;

SELECT o.order_id,
       o.product_name,
       o.quantity,
       o.unit_price,
       p.cost_price
FROM freshcart.orders AS o
LEFT JOIN freshcart.products AS p
ON o.product_name = p.product_name
LIMIT 10;

SELECT COUNT(*) AS unmatched_orders
FROM freshcart.orders AS o
LEFT JOIN freshcart.products AS p
ON o.product_name = p.product_name
WHERE p.product_id IS NULL;

-- Q2: Monthly Revenue and Profit

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    ROUND(SUM(o.quantity * o.unit_price *
        (1 - o.discount_pct / 100)), 2) AS revenue,
    ROUND(SUM(o.quantity * o.unit_price *
        (1 - o.discount_pct / 100) -
        o.quantity * p.cost_price), 2) AS profit
FROM freshcart.orders AS o
LEFT JOIN freshcart.products AS p
ON o.product_name = p.product_name
WHERE o.delivery_status = 'Delivered'
GROUP BY month
ORDER BY month;

-- Q3: Revenue and Profit by Category

SELECT
    o.category,
    ROUND(SUM(o.quantity * o.unit_price *
        (1 - o.discount_pct / 100)), 2) AS revenue,
    ROUND(SUM(o.quantity * o.unit_price *
        (1 - o.discount_pct / 100) -
        o.quantity * p.cost_price), 2) AS profit
FROM freshcart.orders AS o
LEFT JOIN freshcart.products AS p
ON o.product_name = p.product_name
WHERE o.delivery_status = 'Delivered'
GROUP BY o.category
ORDER BY revenue DESC;

-- Q4: Cancellation Rate by City

SELECT
    city,
    COUNT(*) AS total_orders,
    SUM(CASE
        WHEN delivery_status = 'Cancelled'
        THEN 1 ELSE 0
    END) AS cancelled_orders,
    ROUND(
        100.0 * SUM(CASE
            WHEN delivery_status = 'Cancelled'
            THEN 1 ELSE 0
        END) / COUNT(*), 2
    ) AS cancellation_rate
FROM freshcart.orders
GROUP BY city
ORDER BY cancellation_rate DESC;

-- Q5: Top 10 Products by Revenue

SELECT
    product_name,
    ROUND(SUM(quantity * unit_price *
        (1 - discount_pct / 100.0)), 2) AS revenue
FROM freshcart.orders
WHERE delivery_status = 'Delivered'
GROUP BY product_name
ORDER BY revenue DESC
LIMIT 10;

-- Q6: Payment Mode Distribution

SELECT
    payment_mode,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM freshcart.orders),
        2
    ) AS percentage
FROM freshcart.orders
GROUP BY payment_mode
ORDER BY total_orders DESC;