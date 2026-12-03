USE OlistAnalytics;
GO

-- Overall Business Performance

SELECT
    COUNT(*) AS total_orders,

    SUM(CASE WHEN order_status = 'delivered'
        THEN 1 ELSE 0 END) AS delivered_orders,

    ROUND(
        100.0 * SUM(CASE WHEN order_status = 'delivered'
        THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS delivery_completion_rate,

    SUM(CASE WHEN order_status = 'delivered'
        THEN CAST(total_item_value AS DECIMAL(18,2))
        ELSE 0 END) AS total_merchandise_sales,

    ROUND(AVG(CASE WHEN order_status = 'delivered'
        THEN total_item_value END), 2) AS average_order_value,

    ROUND(
        100.0 * SUM(CASE WHEN delivery_performance
        IN ('Early', 'On Time') THEN 1 ELSE 0 END)
        / NULLIF(SUM(CASE WHEN delivery_performance
        <> 'Not Evaluated' THEN 1 ELSE 0 END), 0), 2
    ) AS on_time_delivery_rate,

    ROUND(AVG(CASE WHEN order_status = 'delivered'
        THEN delivery_days END), 2) AS average_delivery_days,

    (SELECT ROUND(AVG(CAST(review_score AS FLOAT)), 2)
     FROM dbo.Reviews) AS average_review_score,

    COUNT(DISTINCT customer_unique_id) AS unique_customers

FROM dbo.Orders;
