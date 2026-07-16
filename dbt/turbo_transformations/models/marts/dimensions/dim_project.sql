SELECT DISTINCT

    project_name,
    product_code,
    company,
    business_unit,
    brand,
    category,
    pipeline,
    project_source

FROM {{ ref('int_projects') }}

WHERE project_name IS NOT NULL