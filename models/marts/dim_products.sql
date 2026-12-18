
WITH products AS (

    SELECT *
    FROM {{ ref('stg_products') }}

)

SELECT

    PRODUCT_ID,

    PRODUCT_NAME,

    CATEGORY,

    PRICE,

    CASE
        WHEN PRICE >= 50000 THEN 'Premium'
        WHEN PRICE >= 10000 THEN 'Mid-Range'
        ELSE 'Budget'
    END AS PRODUCT_PRICE_CATEGORY

FROM products
