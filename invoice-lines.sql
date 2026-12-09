SELECT customer_id, customer_name, invoice_id, invoice_date,
       line_no, item_desc, line_amount
FROM (
    SELECT 'C100' AS customer_id, 'Oak Supply' AS customer_name,
           'INV-1001' AS invoice_id, DATE '2026-06-05' AS invoice_date,
           1 AS line_no, 'Service' AS item_desc, 120 AS line_amount
    FROM dual
    UNION ALL
    SELECT 'C100', 'Oak Supply', 'INV-1001', DATE '2026-06-05',
           2, 'Materials', 80
    FROM dual
    UNION ALL
    SELECT 'C100', 'Oak Supply', 'INV-1002', DATE '2026-06-14',
           1, 'Support', 70
    FROM dual
    UNION ALL
    SELECT 'C200', 'Pine Works', 'INV-2001', DATE '2026-06-20',
           1, 'Installation', 150
    FROM dual
) demo
WHERE invoice_date >= :P_START_DATE
  AND invoice_date <  :P_END_DATE
ORDER BY customer_id, invoice_id, line_no
