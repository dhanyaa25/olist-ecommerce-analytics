WITH SellerSales AS (
    SELECT
        seller_id,
        seller_state,
        SUM(CAST(price AS DECIMAL(18,2))) AS total_sales,
        COUNT(*) AS items_sold
    FROM dbo.OrderItems
    WHERE order_status = 'delivered'
    GROUP BY seller_id, seller_state
),

RankedSellers AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY seller_state
            ORDER BY total_sales DESC, seller_id
        ) AS row_num,

        RANK() OVER (
            PARTITION BY seller_state
            ORDER BY total_sales DESC
        ) AS sales_rank,

        DENSE_RANK() OVER (
            PARTITION BY seller_state
            ORDER BY total_sales DESC
        ) AS dense_sales_rank

    FROM SellerSales
)

SELECT *
FROM RankedSellers
WHERE dense_sales_rank <= 3
ORDER BY seller_state, dense_sales_rank, seller_id;
