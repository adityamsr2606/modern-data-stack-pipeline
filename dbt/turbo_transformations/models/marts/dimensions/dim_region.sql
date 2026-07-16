SELECT DISTINCT

    region,
    channel,
    channel_group

FROM {{ ref('int_sales') }}

WHERE region IS NOT NULL