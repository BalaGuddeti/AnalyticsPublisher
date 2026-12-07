SELECT c.customer_id, c.customer_name, i.invoice_id, i.invoice_date,
       l.line_no, l.item_desc, l.line_amount
FROM pub_lab_customers c
JOIN pub_lab_invoices i ON i.customer_id = c.customer_id
JOIN pub_lab_invoice_lines l ON l.invoice_id = i.invoice_id
WHERE i.invoice_date >= :P_START_DATE
  AND i.invoice_date <  :P_END_DATE
ORDER BY c.customer_id, i.invoice_id, l.line_no

