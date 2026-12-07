-- ============================================
-- PROJECT: Production Database Capstone
-- SUMMARY TABLE 1: CUSTOMER SALES
-- ============================================

USE production_db;

CREATE TABLE customer_sales_summary (

    customer_id INT PRIMARY KEY,

    customer_name VARCHAR(100),

    total_orders INT DEFAULT 0,

    total_spent DECIMAL(14,2) DEFAULT 0,

    last_order_date DATETIME,

    refreshed_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP

) ENGINE=InnoDB;


-- ============================================
-- SUMMARY TABLE 2: PRODUCT SALES
-- ============================================

CREATE TABLE product_sales_summary (

    product_id INT PRIMARY KEY,

    product_name VARCHAR(150),

    total_units_sold BIGINT DEFAULT 0,

    total_revenue DECIMAL(14,2) DEFAULT 0,

    refreshed_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP

) ENGINE=InnoDB;


-- ============================================
-- SUMMARY TABLE 3: DAILY SALES
-- ============================================

CREATE TABLE daily_sales_summary (

    sales_date DATE PRIMARY KEY,

    total_orders INT DEFAULT 0,

    total_sales DECIMAL(14,2) DEFAULT 0,

    average_order_value DECIMAL(14,2) DEFAULT 0,

    refreshed_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP

) ENGINE=InnoDB;


-- ============================================
-- END OF SUMMARY TABLES
-- ============================================