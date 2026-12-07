SELECT c.customer_id AS "KEY",
       'Invoice Register' AS TEMPLATE,
       'en-US' AS LOCALE,
       'pdf' AS OUTPUT_FORMAT,
       'EMAIL' AS DEL_CHANNEL,
       'June_Invoice_Register_' || c.customer_id AS OUTPUT_NAME,
       'true' AS SAVE_OUTPUT,
       'lab-inbox@example.invalid' AS PARAMETER1,
       'publisher@example.invalid' AS PARAMETER3,
       'June invoice register for ' || c.customer_id AS PARAMETER4,
       'Your June invoice register is attached.' AS PARAMETER5,
       'true' AS PARAMETER6
FROM pub_lab_customers c
WHERE c.customer_id IN ('C100', 'C200')

