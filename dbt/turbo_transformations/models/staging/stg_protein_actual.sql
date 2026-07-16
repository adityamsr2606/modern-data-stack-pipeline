SELECT
    "Project Name" AS project_name,
    "Product code" AS product_code,

    "Company" AS company,
    "BU" AS business_unit,
    "Brand" AS brand,
    "Category" AS category,

    TO_DATE("Launch Date", 'MM/DD/YYYY') AS launch_date,

    "Pipeline" AS pipeline,

    CAST("Exp.Rev. 24 months (M AED)" AS NUMERIC) AS expected_revenue_24m,
    CAST("Exp Rev 2026 (M AED)" AS NUMERIC) AS expected_revenue_2026,

    CAST("Target Project Monthly Net Sales (NR) (M AED)" AS NUMERIC) AS target_monthly_sales,

    CAST("Actuals Monthly Net Sales (NR) (M AED)" AS NUMERIC) AS actual_monthly_sales,

    CAST("Target Project Monthly Net Sales (Volume)" AS NUMERIC) AS target_monthly_volume,

    CAST("Actuals Monthly Net Sales (Volume)" AS NUMERIC) AS actual_monthly_volume,

    CAST("Project Month Target GP (M AED)" AS NUMERIC) AS target_gp,

    CAST("Actuals Month GP (M AED)" AS NUMERIC) AS actual_gp,

    CAST("Project Month Target NP (M AED)" AS NUMERIC) AS target_np,

    CAST("Actuals Month NP (M AED)" AS NUMERIC) AS actual_np,

    CAST("YTD Target Project Net Sales (NR) (M AED)" AS NUMERIC) AS ytd_target_sales,

    CAST("YTD Actuals Net Sales (NR) (M AED)" AS NUMERIC) AS ytd_actual_sales,

    CAST("YTD Project Target GP (M AED)" AS NUMERIC) AS ytd_target_gp,

    CAST("YTD Actuals GP (M AED)" AS NUMERIC) AS ytd_actual_gp,

    CAST("YTD Project Target NP (M AED)" AS NUMERIC) AS ytd_target_np,

    CAST("YTD Actuals NP (M AED)" AS NUMERIC) AS ytd_actual_np,

    "Modified By" AS modified_by,
    CAST("Modified" AS TIMESTAMP) AS modified_at

FROM {{ source('turbo_db', 'protein_actual') }}