SELECT DISTINCT

    sale_date AS date,
    year,
    month,
    quarter

FROM {{ ref('int_sales') }}

WHERE sale_date IS NOT NULL