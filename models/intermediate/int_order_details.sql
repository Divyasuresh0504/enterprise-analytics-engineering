
WITH orders AS (

    SELECT *
    FROM {{ ref('stg_orders') }}

),

customers AS (

    SELECT *
    FROM {{ ref('stg_customers') }}

),

products AS (

    SELECT *
    FROM {{ ref('stg_products') }}

),

payments AS (

    SELECT *
    FROM {{ ref('stg_payments') }}

)

SELECT

    o.ORDER_ID,
    o.ORDER_DATE,
    o.CUSTOMER_ID,

    c.FIRST_NAME,
    c.LAST_NAME,
    c.EMAIL,

    o.PRODUCT_ID,

    p.PRODUCT_NAME,
    p.CATEGORY,

    o.QUANTITY,
    p.PRICE AS UNIT_PRICE,

    o.QUANTITY * p.PRICE AS ORDER_TOTAL,

    o.ORDER_STATUS,

    pay.PAYMENT_ID,
    pay.PAYMENT_DATE,
    pay.PAYMENT_METHOD,
    pay.AMOUNT AS PAYMENT_AMOUNT,
    pay.PAYMENT_STATUS

FROM orders o

LEFT JOIN customers c
    ON o.CUSTOMER_ID = c.CUSTOMERID

LEFT JOIN products p
    ON o.PRODUCT_ID = p.PRODUCT_ID

LEFT JOIN payments pay
    ON o.ORDER_ID = pay.ORDER_ID
