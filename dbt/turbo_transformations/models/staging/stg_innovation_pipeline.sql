SELECT
    "Project Name"                     AS project_name,
    "Short Description"                AS short_description,

    "Category"                         AS category,
    "Brand"                            AS brand,
    "Company"                          AS company,
    "BU"                               AS business_unit,

    "Product code"                     AS product_code,

    "Project leader"                   AS project_leader,
    "BU project sponsor"               AS project_sponsor,

    TO_DATE("Start Date", 'MM/DD/YYYY') AS start_date,

    TO_DATE("Launch Date", 'MM/DD/YYYY') AS launch_date,

    "Pipeline"                         AS pipeline,
    "Innovation_Segmentation"          AS innovation_segmentation,
    "Typology"                         AS typology,

    CAST("Exp.Rev. 24 months (M AED)" AS NUMERIC) AS expected_revenue_24m,
    CAST("Exp Rev 2025 (M AED)" AS NUMERIC)       AS expected_revenue_2025,
    CAST("Exp Rev 2026 (M AED)" AS NUMERIC)       AS expected_revenue_2026,
    CAST("Exp Rev 2027 (M AED)" AS NUMERIC)       AS expected_revenue_2027,
    CAST("Exp Rev 2028 (M AED)" AS NUMERIC)       AS expected_revenue_2028,

    CAST("Total Risk Score" AS NUMERIC)   AS total_risk_score,
    CAST("Total Impact Score" AS NUMERIC) AS total_impact_score,

    "Overall Project Status"           AS overall_project_status,
    "Schedule Status"                  AS schedule_status,
    "RAG Status"                       AS rag_status,

    CAST("Created" AS TIMESTAMP)       AS created_at,
    CAST("Modified" AS TIMESTAMP)      AS modified_at,

    "Modified By"                      AS modified_by

FROM {{ source('turbo_db', 'innovation_pipeline') }}