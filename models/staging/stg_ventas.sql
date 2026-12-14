WITH fuente AS (
    SELECT * FROM read_csv_auto(
        'data/online_retail_clean.csv',
        types={'invoice_no': 'VARCHAR', 'stock_code': 'VARCHAR', 'customer_id': 'VARCHAR'}
    )
)

SELECT
    CAST(invoice_no AS VARCHAR) AS invoice_no,
    UPPER(TRIM(CAST(stock_code AS VARCHAR))) AS stock_code,
    TRIM(CAST(description AS VARCHAR)) AS description,
    CAST(quantity AS INTEGER) AS quantity,
    CAST(invoice_date AS TIMESTAMP) AS invoice_date,
    CAST(invoice_date AS DATE) AS fecha,
    CAST(unit_price AS DECIMAL(10, 2)) AS unit_price,
    CAST(customer_id AS VARCHAR) AS customer_id,
    TRIM(CAST(country AS VARCHAR)) AS country,
    CAST(total_amount AS DECIMAL(12, 2)) AS total_amount
FROM fuente