-- =========================================================
-- BUSINESS QUESTION:
-- Which product categories generate the highest revenue?
-- =========================================================

COPY (
WITH category_sales AS (
    select pt.product_category_name_english AS category_name,
	COUNT(DISTINCT oi.order_id) AS total_orders,
	ROUND(SUM(oi.price), 2) AS total_revenue,
	ROUND( SUM(oi.price)/COUNT(DISTINCT oi.order_id), 2) AS avg_order_value
	FROM order_items AS oi
	JOIN products AS p
    USING(product_id)
	JOIN product_category_translation AS pt
    USING(product_category_name)
	JOIN orders AS o
    USING(order_id)
	WHERE o.order_status = 'delivered'
    GROUP BY pt.product_category_name_english
    )
SELECT *
FROM category_sales
ORDER BY total_revenue DESC
LIMIT 10
) TO 'C:/E-commerce/data/processed/top_10_categories.csv'
WITH (FORMAT CSV, HEADER true);

-- =========================================================
-- BUSINESS QUESTION:
-- Which states experience the longest delivery times
-- and highest late delivery rates?
-- =========================================================

COPY (
WITH delivery_performance AS (
	SELECT c.customer_state,
		ROUND( AVG( EXTRACT( DAY FROM (
						o.order_delivered_customer_date - o.order_purchase_timestamp
                    ))), 2) AS avg_delivery_days,
        ROUND( AVG( CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
                    THEN 1 ELSE 0 END
            ) * 100, 2 ) AS late_delivery_rate,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM orders o
    JOIN customers c
    USING(customer_id)
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_state
    )
SELECT *
FROM delivery_performance
ORDER BY late_delivery_rate DESC
) TO 'C:/E-commerce/data/processed/delivery_performance.csv'
WITH (FORMAT CSV, HEADER true);

-- =========================================================
-- BUSINESS QUESTION:
-- Who are the top sellers by total revenue?
-- =========================================================

COPY (
WITH seller_revenue AS (
	SELECT
        s.seller_id,
        s.seller_city,
        s.seller_state,
        COUNT(DISTINCT o.order_id) AS total_orders,
        ROUND(SUM(oi.price), 2) AS total_revenue,
		ROUND( SUM(oi.price) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
	FROM order_items oi
    JOIN sellers s
    USING(seller_id)
    JOIN orders o
    USING(order_id)
    WHERE o.order_status = 'delivered'
    GROUP BY s.seller_id, s.seller_city, s.seller_state
	)
SELECT *, 
RANK() OVER(ORDER BY total_revenue DESC) AS revenue_rank
FROM seller_revenue
ORDER BY total_revenue DESC
LIMIT 10
) TO 'C:/E-commerce/data/processed/top_sellers.csv'
WITH (FORMAT CSV, HEADER true);

-- =========================================================
-- BUSINESS QUESTION:
-- What percentage of customers are one-time buyers?
-- =========================================================

COPY (
WITH customer_orders AS (
	SELECT
        customer_id,
        COUNT(order_id) AS total_orders
	FROM orders
    WHERE order_status = 'delivered'
    GROUP BY customer_id
)
SELECT COUNT(*) AS one_time_buyers,
	ROUND( COUNT(*) * 100.0 /
        (
            SELECT COUNT(DISTINCT customer_id)
            FROM orders
        ), 2) AS percentage_of_customers
FROM customer_orders
WHERE total_orders = 1
)
TO 'C:/E-commerce/data/processed/one_time_buyers.csv'
WITH (FORMAT CSV, HEADER true);

-- =========================================================
-- BUSINESS QUESTION:
-- How does monthly revenue change over time?
-- =========================================================

COPY (
WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', o.order_purchase_timestamp) AS month,
        COUNT(DISTINCT o.order_id) AS total_orders,
        ROUND(SUM(oi.price), 2) AS revenue,
        ROUND(SUM(oi.price)/COUNT(DISTINCT o.order_id), 2) AS avg_order_value
    FROM orders o
    JOIN order_items oi
    USING(order_id)
    WHERE o.order_status = 'delivered'
    GROUP BY month
)
SELECT *,
       LAG(revenue) OVER(ORDER BY month) AS previous_month_revenue,
       ROUND((revenue - LAG(revenue) OVER(ORDER BY month)) / LAG(revenue) OVER(ORDER BY month)* 100, 2) AS mom_growth_percent
FROM monthly_revenue
ORDER BY month
) TO 'C:/E-commerce/data/processed/monthly_sales.csv'
WITH (FORMAT CSV, HEADER true);

-- =========================================================
-- BUSINESS QUESTION:
-- Which payment methods are most popular?
-- =========================================================

COPY (
SELECT
    payment_type,
    COUNT(*) AS total_transactions,
    ROUND( AVG(payment_value), 2) AS avg_payment_value,
    ROUND( SUM(payment_value), 2) AS total_payment_revenue
FROM order_payments
GROUP BY payment_type
ORDER BY total_transactions DESC
) TO 'C:/E-commerce/data/processed/payment_analysis.csv'
WITH (FORMAT CSV, HEADER true);


-- =========================================================
-- BUSINESS QUESTION:
-- Which customers generate the highest lifetime value?
-- =========================================================

COPY (
WITH customer_ltv AS (
    SELECT
		o.customer_id,
		COUNT(DISTINCT o.order_id) AS total_orders,
        ROUND(SUM(op.payment_value), 2) AS customer_lifetime_value
    FROM orders o
    JOIN order_payments op
    USING(order_id)
    WHERE o.order_status = 'delivered'
    GROUP BY o.customer_id
)
SELECT *
FROM customer_ltv
ORDER BY customer_lifetime_value DESC
LIMIT 100
) TO 'C:/E-commerce/data/processed/customer_ltv.csv'
WITH (FORMAT CSV, HEADER true);

-- =========================================================
-- BUSINESS QUESTION:
-- How does customer retention change over time?
-- =========================================================

COPY (
WITH first_purchase AS (
    SELECT
        customer_id,
        MIN( DATE_TRUNC('month', order_purchase_timestamp)) AS cohort_month
    FROM orders
    WHERE order_status = 'delivered'
    GROUP BY customer_id
),
monthly_orders AS (
    SELECT
        customer_id,
        DATE_TRUNC('month', order_purchase_timestamp) AS order_month
    FROM orders
    WHERE order_status = 'delivered'
)
SELECT
    fp.cohort_month,
    mo.order_month,
    COUNT(DISTINCT mo.customer_id) AS active_customers
FROM first_purchase fp
JOIN monthly_orders mo
USING(customer_id)
GROUP BY fp.cohort_month, mo.order_month
ORDER BY fp.cohort_month, mo.order_month
) TO 'C:/E-commerce/data/processed/cohort_analysis.csv'
WITH (FORMAT CSV, HEADER true);

