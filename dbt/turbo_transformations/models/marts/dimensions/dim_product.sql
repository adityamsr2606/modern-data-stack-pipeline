WITH ranked_products AS (

    SELECT
        product_code,
        product_description,
        brand,
        category,
        sub_category,

        ROW_NUMBER() OVER (
            PARTITION BY product_code
            ORDER BY product_description
        ) AS rn

    FROM {{ ref('int_sales') }}

    WHERE product_code IS NOT NULL

)

SELECT

    product_code,
    product_description,
    brand,
    category,
    sub_category

FROM ranked_products

WHERE rn = 1