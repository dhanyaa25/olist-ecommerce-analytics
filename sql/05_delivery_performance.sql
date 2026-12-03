WITH ReviewSummary AS (
    SELECT
        order_id,
        AVG(CAST(review_score AS FLOAT)) AS avg_rating
    FROM dbo.Reviews
    GROUP BY order_id
)

SELECT
    o.customer_state,
    COUNT(*) AS total_deliveries,

    SUM(CASE WHEN o.delivery_performance = 'Late'
        THEN 1 ELSE 0 END) AS late_deliveries,

    ROUND(
        100.0 * SUM(CASE WHEN o.delivery_performance = 'Late'
        THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS late_delivery_rate,

    ROUND(AVG(o.delivery_days), 2) AS avg_delivery_days,

    ROUND(AVG(r.avg_rating), 2) AS avg_review_score

FROM dbo.Orders AS o

LEFT JOIN ReviewSummary AS r
    ON o.order_id = r.order_id

WHERE o.delivery_performance IN ('Early', 'On Time', 'Late')

GROUP BY o.customer_state

HAVING COUNT(*) >= 100

ORDER BY late_delivery_rate DESC;
