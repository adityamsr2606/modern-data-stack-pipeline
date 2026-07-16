WITH source_data AS (

    SELECT *
    FROM {{ source('turbo_db', 'data') }}

),

cleaned AS (

    SELECT *
    FROM source_data
    WHERE
        "Date" IS NOT NULL
        AND TRIM("Date") <> ''
        AND "Date" <> 'Date'

        AND "Year" IS NOT NULL
        AND TRIM("Year") <> ''
        AND "Year" <> 'Year'

        AND "Code" IS NOT NULL
        AND TRIM("Code") <> ''

)

SELECT

    CASE
    WHEN "Date" ~ '^[0-9]+$'
        THEN DATE '1899-12-30' + CAST("Date" AS INTEGER)

    ELSE CAST("Date" AS TIMESTAMP)::DATE
END AS sale_date,
    "Month"                            AS month,
    'Q' || EXTRACT(
    QUARTER FROM
    CASE
        WHEN "Date" ~ '^\d+$'
            THEN DATE '1899-12-30' + ("Date")::INTEGER
        ELSE ("Date")::DATE
    END
) AS quarter,
    CAST("Year" AS INTEGER)            AS year,

    "Code"                             AS product_code,
    "Description"                      AS product_description,

    "Brand"                            AS brand,
    "Category"                         AS category,
    "Sub Category"                     AS sub_category,

    "Channel"                          AS channel,
    "Channel Group"                    AS channel_group,
    "Region"                           AS region,
    "Factory"                          AS factory,

    CAST("Sales Qty" AS NUMERIC)       AS sales_qty,
    CAST("Qty Ton" AS NUMERIC)         AS qty_ton,

    CAST("Gross Sales" AS NUMERIC)     AS gross_sales,
    CAST("Normal Discount" AS NUMERIC) AS normal_discount,
    CAST("Total Discount" AS NUMERIC)  AS total_discount,
    CAST("NSV" AS NUMERIC)             AS nsv,

    CAST("GP" AS NUMERIC)              AS gp,
    CAST("GP%" AS NUMERIC)             AS gp_percent,

    source_file

FROM cleaned