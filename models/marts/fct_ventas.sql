SELECT
    invoice_no,
    stock_code,
    customer_id,
    fecha,
    invoice_date,
    quantity,
    unit_price,
    total_amount
FROM {{ ref('stg_ventas') }}