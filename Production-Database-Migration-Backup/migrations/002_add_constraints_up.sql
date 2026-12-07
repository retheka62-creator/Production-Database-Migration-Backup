-- ============================================
-- PROJECT: Production Database Capstone
-- MIGRATION: 002
-- DESCRIPTION: Add Database Constraints
-- ============================================

USE production_db;

-- Add additional customer validation
ALTER TABLE customers
ADD COLUMN customer_status
VARCHAR(20) DEFAULT 'ACTIVE';

-- Add product availability status
ALTER TABLE products
ADD COLUMN product_status
VARCHAR(20) DEFAULT 'AVAILABLE';

-- Add order reference number
ALTER TABLE orders
ADD COLUMN order_reference
VARCHAR(50) UNIQUE;

-- Add payment validation status
ALTER TABLE payments
ADD COLUMN payment_verified
BOOLEAN DEFAULT FALSE;

-- ============================================
-- END OF MIGRATION 002
-- ============================================