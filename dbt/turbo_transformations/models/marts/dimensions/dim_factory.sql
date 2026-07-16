SELECT DISTINCT

    factory

FROM {{ ref('int_sales') }}

WHERE factory IS NOT NULL