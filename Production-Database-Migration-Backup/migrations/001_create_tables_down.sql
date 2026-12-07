-- ============================================
-- PROJECT: Production Database Capstone
-- MIGRATION: 001 ROLLBACK
-- DESCRIPTION: Remove Initial Database Schema
-- ============================================

USE production_db;

-- Drop dependent tables first

DROP TABLE IF EXISTS payments;

DROP TABLE IF EXISTS order_items;

DROP TABLE IF EXISTS orders;

DROP TABLE IF EXISTS products;

DROP TABLE IF EXISTS customers;


-- ============================================
-- END OF ROLLBACK MIGRATION 001
-- ============================================