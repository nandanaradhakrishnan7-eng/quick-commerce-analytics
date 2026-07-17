USE quick_commerce_db;
SELECT
COUNT(*) AS Total_Orders,
ROUND(SUM(order_value),2) AS Total_Revenue,
ROUND(AVG(order_value),2) AS Avg_Order_Value,
ROUND(AVG(delivery_time_min),2) AS Avg_Delivery_Time
FROM orders;

SELECT
c.company_name,
ROUND(SUM(o.order_value),2) AS Revenue
FROM orders o
JOIN companies c
ON o.company_id=c.company_id
GROUP BY c.company_name
ORDER BY Revenue DESC;

SELECT
ct.city_name,
ROUND(SUM(o.order_value),2) AS Revenue
FROM orders o
JOIN cities ct
ON o.city_id=ct.city_id
GROUP BY ct.city_name
ORDER BY Revenue DESC;

SELECT
ca.category_name,
ROUND(SUM(o.order_value),2) AS Revenue
FROM orders o
JOIN categories ca
ON o.category_id=ca.category_id
GROUP BY ca.category_name
ORDER BY Revenue DESC;

SELECT
p.payment_method,
ROUND(SUM(o.order_value),2) AS Revenue
FROM orders o
JOIN payment_methods p
ON o.payment_id=p.payment_id
GROUP BY p.payment_method
ORDER BY Revenue DESC;

SELECT
c.company_name,
ROUND(AVG(customer_rating),2) AS Avg_Rating
FROM orders o
JOIN companies c
ON o.company_id=c.company_id
GROUP BY c.company_name
ORDER BY Avg_Rating DESC;

SELECT
c.company_name,
ROUND(AVG(delivery_time_min),2) AS Avg_Delivery
FROM orders o
JOIN companies c
ON o.company_id=c.company_id
GROUP BY c.company_name
ORDER BY Avg_Delivery;

SELECT
ct.city_name,
ROUND(AVG(delivery_time_min),2) AS Avg_Time
FROM orders o
JOIN cities ct
ON o.city_id=ct.city_id
GROUP BY ct.city_name
ORDER BY Avg_Time;

SELECT *
FROM orders
ORDER BY order_value DESC
LIMIT 10;

SELECT
    c.company_name,
    COUNT(*) AS total_orders
FROM orders o
JOIN companies c
ON o.company_id = c.company_id
GROUP BY c.company_name
ORDER BY total_orders DESC;

SELECT
    ca.category_name,
    ROUND(AVG(o.order_value),2) AS avg_order_value
FROM orders o
JOIN categories ca
ON o.category_id = ca.category_id
GROUP BY ca.category_name
ORDER BY avg_order_value DESC;

SELECT
    ct.city_name,
    ROUND(SUM(o.order_value),2) AS revenue
FROM orders o
JOIN cities ct
ON o.city_id = ct.city_id
GROUP BY ct.city_name
HAVING SUM(o.order_value) > 40000000
ORDER BY revenue DESC;

SELECT
    ca.category_name,
    COUNT(*) AS total_orders
FROM orders o
JOIN categories ca
ON o.category_id = ca.category_id
GROUP BY ca.category_name
HAVING COUNT(*) > 100000
ORDER BY total_orders DESC;

SELECT
    p.payment_method,
    COUNT(*) AS usage_count
FROM orders o
JOIN payment_methods p
ON o.payment_id = p.payment_id
GROUP BY p.payment_method
HAVING COUNT(*) > 150000
ORDER BY usage_count DESC;

SELECT
    ca.category_name,
    ROUND(AVG(o.delivery_time_min),2) AS avg_delivery_time
FROM orders o
JOIN categories ca
ON o.category_id = ca.category_id
GROUP BY ca.category_name
ORDER BY avg_delivery_time;

SELECT
    order_id,
    order_value,
    CASE
        WHEN order_value >= 1000 THEN 'High Value'
        WHEN order_value >= 500 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Order_Category
FROM orders;

SELECT
    order_id,
    delivery_time_min,
    CASE
        WHEN delivery_time_min <= 15 THEN 'Fast'
        WHEN delivery_time_min <= 25 THEN 'Average'
        ELSE 'Delayed'
    END AS Delivery_Status
FROM orders;

SELECT
    order_id,
    delivery_time_min,
    CASE
        WHEN delivery_time_min <= 15 THEN 'Fast'
        WHEN delivery_time_min <= 25 THEN 'Average'
        ELSE 'Delayed'
    END AS Delivery_Status
FROM orders;

SELECT
    c.company_name,
    SUM(order_value) AS revenue,

    RANK() OVER(
        ORDER BY SUM(order_value) DESC
    ) AS company_rank

FROM orders o

JOIN companies c
ON o.company_id=c.company_id

GROUP BY c.company_name;

SELECT
    c.company_name,
    o.order_id,
    o.order_value,
    ROUND(
        AVG(o.order_value) OVER (
            PARTITION BY o.company_id
        ),
        2
    ) AS company_avg
FROM orders o
JOIN companies c
ON o.company_id = c.company_id;

CREATE VIEW vw_company_revenue AS
SELECT
    c.company_name,
    SUM(o.order_value) AS revenue
FROM orders o
JOIN companies c
ON o.company_id = c.company_id
GROUP BY c.company_name;

SHOW FULL TABLES
WHERE Table_type = 'VIEW';

DELIMITER $$

CREATE PROCEDURE GetRevenueByCompany()
BEGIN
    SELECT
        c.company_name,
        SUM(order_value) AS revenue
    FROM orders o
    JOIN companies c
    ON o.company_id = c.company_id
    GROUP BY c.company_name;
END $$

DELIMITER ;

CALL GetRevenueByCompany();

CREATE INDEX idx_company
ON orders(company_id);

CREATE INDEX idx_city
ON orders(city_id);

CREATE INDEX idx_category
ON orders(category_id);