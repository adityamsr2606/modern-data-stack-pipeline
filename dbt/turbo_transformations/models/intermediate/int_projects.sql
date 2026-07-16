SELECT

    project_name,
    product_code,

    company,
    business_unit,
    brand,
    category,

    launch_date,
    pipeline,

    expected_revenue_24m,
    expected_revenue_2026,

    NULL::NUMERIC AS actual_monthly_sales,
    NULL::NUMERIC AS actual_gp,
    NULL::NUMERIC AS actual_np,

    'Innovation Pipeline' AS project_source

FROM {{ ref('stg_innovation_pipeline') }}

UNION ALL

SELECT

    project_name,
    product_code,

    company,
    business_unit,
    brand,
    category,

    launch_date,
    pipeline,

    expected_revenue_24m,
    expected_revenue_2026,

    actual_monthly_sales,
    actual_gp,
    actual_np,

    'Protein Actual' AS project_source

FROM {{ ref('stg_protein_actual') }}