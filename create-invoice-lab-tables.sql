-- Run once as the owner of an empty lab schema in Oracle SQL Developer or SQLcl.
-- If the JDBC user is different, grant it SELECT on all three tables and use
-- schema-qualified table names in the Publisher dataset and bursting SQL.

CREATE TABLE pub_lab_customers (
    customer_id   VARCHAR2(12 CHAR)  CONSTRAINT pub_lab_customers_pk PRIMARY KEY,
    customer_name VARCHAR2(100 CHAR) NOT NULL
);

CREATE TABLE pub_lab_invoices (
    invoice_id   VARCHAR2(20 CHAR) CONSTRAINT pub_lab_invoices_pk PRIMARY KEY,
    customer_id  VARCHAR2(12 CHAR) NOT NULL,
    invoice_date DATE NOT NULL,
    CONSTRAINT pub_lab_inv_cust_fk
        FOREIGN KEY (customer_id) REFERENCES pub_lab_customers (customer_id)
);

CREATE TABLE pub_lab_invoice_lines (
    invoice_id  VARCHAR2(20 CHAR) NOT NULL,
    line_no     NUMBER(6,0) NOT NULL,
    item_desc   VARCHAR2(200 CHAR) NOT NULL,
    line_amount NUMBER(12,2) NOT NULL,
    CONSTRAINT pub_lab_lines_pk PRIMARY KEY (invoice_id, line_no),
    CONSTRAINT pub_lab_line_inv_fk
        FOREIGN KEY (invoice_id) REFERENCES pub_lab_invoices (invoice_id)
);

INSERT INTO pub_lab_customers (customer_id, customer_name) VALUES ('C100', 'Oak Supply');
INSERT INTO pub_lab_customers (customer_id, customer_name) VALUES ('C200', 'Pine Works');

INSERT INTO pub_lab_invoices (invoice_id, customer_id, invoice_date)
    VALUES ('INV-1001', 'C100', DATE '2026-06-05');
INSERT INTO pub_lab_invoices (invoice_id, customer_id, invoice_date)
    VALUES ('INV-1002', 'C100', DATE '2026-06-14');
INSERT INTO pub_lab_invoices (invoice_id, customer_id, invoice_date)
    VALUES ('INV-2001', 'C200', DATE '2026-06-20');

INSERT INTO pub_lab_invoice_lines (invoice_id, line_no, item_desc, line_amount)
    VALUES ('INV-1001', 1, 'Service', 120.00);
INSERT INTO pub_lab_invoice_lines (invoice_id, line_no, item_desc, line_amount)
    VALUES ('INV-1001', 2, 'Materials', 80.00);
INSERT INTO pub_lab_invoice_lines (invoice_id, line_no, item_desc, line_amount)
    VALUES ('INV-1002', 1, 'Support', 70.00);
INSERT INTO pub_lab_invoice_lines (invoice_id, line_no, item_desc, line_amount)
    VALUES ('INV-2001', 1, 'Installation', 150.00);

COMMIT;

SELECT COUNT(*) AS line_count, SUM(line_amount) AS register_total
FROM pub_lab_invoice_lines;

-- Optional, if Publisher uses a separate reporting account.
-- GRANT SELECT ON pub_lab_customers TO publisher_read_user;
-- GRANT SELECT ON pub_lab_invoices TO publisher_read_user;
-- GRANT SELECT ON pub_lab_invoice_lines TO publisher_read_user;

