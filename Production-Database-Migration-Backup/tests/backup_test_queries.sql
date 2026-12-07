-- ============================================
-- BACKUP VERIFICATION QUERIES
-- ============================================

-- Check database tables

SHOW TABLES;


-- Check customer records

SELECT COUNT(*) AS total_customers
FROM customers;


-- Check product records

SELECT COUNT(*) AS total_products
FROM products;


-- Check order records

SELECT COUNT(*) AS total_orders
FROM orders;


-- Check payment records

SELECT COUNT(*) AS total_payments
FROM payments;


-- Check audit records

SELECT COUNT(*) AS total_audit_records
FROM audit_logs;


-- ============================================
-- END OF BACKUP VERIFICATION
-- ============================================