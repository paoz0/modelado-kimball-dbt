SELECT
    customer_id,
    country AS pais_principal,
    CASE
        WHEN customer_id = 'ANONIMO' THEN 'Sin Registro'
        ELSE 'Registrado'
    END AS tipo_cliente
FROM {{ ref('stg_ventas') }}
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY customer_id
    ORDER BY invoice_date DESC
) = 1