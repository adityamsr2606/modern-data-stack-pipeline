WITH source_data AS (

    SELECT *
    FROM {{ source('turbo_db', 'gearbox') }}

),

cleaned AS (

    SELECT *
    FROM source_data
    WHERE
        "Date" IS NOT NULL
        AND TRIM("Date") <> ''
        AND "Date" <> 'Date'

        AND "Year" IS NOT NULL

        AND "Account" IS NOT NULL
        AND TRIM("Account") <> ''

)

SELECT

    CAST("Date" AS DATE)                   AS transaction_date,
    "Account"                              AS account,
    "Description"                          AS description,

    CAST("Beginning Balance" AS NUMERIC)   AS beginning_balance,
    CAST("Activity" AS NUMERIC)            AS activity,
    CAST("Ending Balance" AS NUMERIC)      AS ending_balance,

    "Month"                                AS month,
    "Qtr"                                  AS quarter,
    CAST("Year" AS INTEGER)                AS year,

    "Factory"                              AS factory,
    "BU"                                   AS business_unit,

    source_file

FROM cleaned