-- ============================================
-- PROJECT: Production Database Capstone
-- MIGRATION: 001
-- DESCRIPTION: Create Initial Database Schema
-- ============================================
-- Create database
CREATE DATABASE production_db;
USE production_db;
-- ============================================
-- TABLE 1: CUSTOMERS
-- ============================================
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
-- ============================================
-- TABLE 2: PRODUCTS
-- ============================================
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CHECK (price >= 0),
    CHECK (stock_quantity >= 0)
) ENGINE=InnoDB;
-- ============================================
-- TABLE 3: ORDERS
-- ============================================
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(12,2) NOT NULL DEFAULT 0,
    order_status VARCHAR(30) DEFAULT 'PENDING',

    CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),

    CHECK (total_amount >= 0)
) ENGINE=InnoDB;
-- ============================================
-- TABLE 4: ORDER ITEMS
-- ============================================
CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_items_order
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),

    CONSTRAINT fk_items_product
    FOREIGN KEY (product_id)
    REFERENCES products(product_id),

    CHECK (quantity > 0),
    CHECK (unit_price >= 0)
) ENGINE=InnoDB;
-- ============================================
-- TABLE 5: PAYMENTS
-- ============================================

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_amount DECIMAL(12,2) NOT NULL,
    payment_method VARCHAR(50),
    payment_status VARCHAR(30) DEFAULT 'PENDING',
    transaction_reference VARCHAR(100) UNIQUE,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_payments_order
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),

    CHECK (payment_amount >= 0)
) ENGINE=InnoDB;
-- ============================================
-- END OF MIGRATION 001
-- ============================================