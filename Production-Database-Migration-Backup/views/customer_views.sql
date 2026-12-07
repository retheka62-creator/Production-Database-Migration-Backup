-- ============================================
-- PROJECT: Production Database Capstone
-- VIEW 1: CUSTOMER ORDER REPORT
-- ============================================

USE production_db;

CREATE OR REPLACE VIEW vw_customer_orders AS

SELECT
    c.customer_id,
    c.customer_name,
    c.email,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(o.total_amount), 0) AS total_spent,
    MAX(o.order_date) AS last_order_date

FROM customers c

LEFT JOIN orders o
    ON c.customer_id = o.customer_id

GROUP BY
    c.customer_id,
    c.customer_name,
    c.email;

-- ============================================
-- END OF CUSTOMER VIEW
-- ============================================