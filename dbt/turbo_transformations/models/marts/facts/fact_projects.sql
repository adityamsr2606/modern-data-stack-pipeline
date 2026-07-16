SELECT

    project_name,
    product_code,

    company,
    business_unit,

    brand,
    category,

    pipeline,

    launch_date,

    expected_revenue_24m,
    expected_revenue_2026,

    actual_monthly_sales,
    actual_gp,
    actual_np,

    project_source

FROM {{ ref('int_projects') }}