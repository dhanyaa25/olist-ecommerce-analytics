WITH MonthlySales AS (
    SELECT
        purchase_year_month,
        SUM(CAST(total_item_value AS DECIMAL(18,2))) AS total_sales,
        COUNT(*) AS total_orders
    FROM dbo.Orders
    WHERE order_status = 'delivered'
        AND purchase_year_month BETWEEN '2017-01' AND '2018-08'
    GROUP BY purchase_year_month
),

SalesComparison AS (
    SELECT *,
        LAG(total_sales) OVER (
            ORDER BY purchase_year_month
        ) AS previous_month_sales,

        SUM(total_sales) OVER (
            ORDER BY purchase_year_month
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS cumulative_sales

    FROM MonthlySales
)

SELECT
    purchase_year_month,
    total_sales,
    total_orders,
    previous_month_sales,

    ROUND(
        100.0 * (total_sales - previous_month_sales)
        / NULLIF(previous_month_sales, 0), 2
    ) AS sales_growth_pct,

    cumulative_sales

FROM SalesComparison
ORDER BY purchase_year_month;
