-- ============================================
-- MIGRATION: 002 ROLLBACK
-- DESCRIPTION: Remove Added Columns
-- ============================================

USE production_db;

ALTER TABLE payments
DROP COLUMN payment_verified;

ALTER TABLE orders
DROP COLUMN order_reference;

ALTER TABLE products
DROP COLUMN product_status;

ALTER TABLE customers
DROP COLUMN customer_status;

-- ============================================
-- END OF ROLLBACK 002
-- ============================================