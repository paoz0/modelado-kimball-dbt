SELECT
    stock_code,
    description
FROM {{ ref('stg_ventas') }}
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY stock_code
    ORDER BY invoice_date DESC
) = 1