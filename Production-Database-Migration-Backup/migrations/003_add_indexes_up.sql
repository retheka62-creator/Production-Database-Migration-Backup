-- ============================================
-- MIGRATION: 003
-- DESCRIPTION: Create Database Indexes
-- ============================================

USE production_db;

-- Customer email lookup
CREATE INDEX idx_customer_email
ON customers(email);

-- Customer status lookup
CREATE INDEX idx_customer_status
ON customers(customer_status);

-- Product category lookup
CREATE INDEX idx_product_category
ON products(category);

-- Order customer lookup
CREATE INDEX idx_orders_customer
ON orders(customer_id);

-- Order date lookup
CREATE INDEX idx_orders_date
ON orders(order_date);

-- Payment order lookup
CREATE INDEX idx_payment_order
ON payments(order_id);

-- ============================================
-- END OF MIGRATION 003
-- ============================================