
WITH customers AS (

    SELECT *
    FROM {{ ref('stg_customers') }}

)

SELECT

    CUSTOMERID AS CUSTOMER_ID,

    FIRST_NAME,

    LAST_NAME,

    FIRST_NAME || ' ' || LAST_NAME AS FULL_NAME,

    EMAIL,

    CITY,

    STATE,

    SIGNUP_DATE

FROM customers
