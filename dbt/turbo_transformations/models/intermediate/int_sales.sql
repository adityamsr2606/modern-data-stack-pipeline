SELECT

    sale_date,
    year,
    month,
    quarter,

    product_code,
    product_description,

    brand,
    category,
    sub_category,

    channel,
    channel_group,
    region,
    factory,

    sales_qty,
    qty_ton,

    gross_sales,
    normal_discount,
    total_discount,

    nsv,
    gp,
    gp_percent,

    (gross_sales - total_discount) AS net_sales

FROM {{ ref('stg_data') }}