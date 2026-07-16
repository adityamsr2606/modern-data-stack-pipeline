SELECT

    sale_date,
    product_code,
    factory,
    region,

    sales_qty,
    qty_ton,

    gross_sales,
    normal_discount,
    total_discount,

    net_sales,
    gp,
    gp_percent

FROM {{ ref('int_sales') }}