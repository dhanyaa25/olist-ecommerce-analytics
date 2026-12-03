WITH CustomerOrders AS (
    SELECT
        customer_unique_id,
        COUNT(*) AS total_orders,
        SUM(CAST(total_item_value AS DECIMAL(18,2))) AS total_spending
    FROM dbo.Orders
    WHERE order_status = 'delivered'
    GROUP BY customer_unique_id
),

CustomerSegments AS (
    SELECT *,
        CASE
            WHEN total_orders > 1 THEN 'Repeat Customer'
            ELSE 'One-Time Customer'
        END AS customer_type
    FROM CustomerOrders
)

SELECT
    customer_type,
    COUNT(*) AS total_customers,
    SUM(total_spending) AS total_sales,
    ROUND(AVG(total_spending), 2) AS avg_customer_spending,

    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER(), 2
    ) AS customer_pct

FROM CustomerSegments
GROUP BY customer_type;
