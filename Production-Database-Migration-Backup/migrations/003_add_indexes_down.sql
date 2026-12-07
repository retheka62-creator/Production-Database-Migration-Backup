-- ============================================
-- MIGRATION: 003 ROLLBACK
-- DESCRIPTION: Remove Database Indexes
-- ============================================

USE production_db;

DROP INDEX idx_customer_email ON customers;

DROP INDEX idx_customer_status ON customers;

DROP INDEX idx_product_category ON products;

DROP INDEX idx_orders_customer ON orders;

DROP INDEX idx_orders_date ON orders;

DROP INDEX idx_payment_order ON payments;

-- ============================================
-- END OF ROLLBACK 003
-- ============================================