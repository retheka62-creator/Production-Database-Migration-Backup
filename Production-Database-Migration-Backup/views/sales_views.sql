-- ============================================
-- PROJECT: Production Database Capstone
-- VIEW 2: SALES PERFORMANCE REPORT
-- ============================================

USE production_db;

CREATE OR REPLACE VIEW vw_sales_performance AS

SELECT
    DATE(order_date) AS sales_date,

    COUNT(order_id) AS total_orders,

    SUM(total_amount) AS total_sales,

    AVG(total_amount) AS average_order_value

FROM orders

WHERE order_status IN ('CONFIRMED', 'COMPLETED')

GROUP BY DATE(order_date);

-- ============================================
-- END OF SALES VIEW
-- ============================================