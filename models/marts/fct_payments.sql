
SELECT

    PAYMENT_ID,
    ORDER_ID,
    PAYMENT_DATE,
    PAYMENT_METHOD,
    AMOUNT AS PAYMENT_AMOUNT,
    PAYMENT_STATUS

FROM {{ ref('stg_payments') }}
