-- ============================================
-- PROJECT: Production Database Capstone
-- VIEW 3: PRODUCT PERFORMANCE REPORT
-- ============================================

USE production_db;

CREATE OR REPLACE VIEW vw_product_performance AS

SELECT
    p.product_id,

    p.product_name,

    p.category,

    p.price,

    p.stock_quantity,

    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,

    COALESCE(
        SUM(oi.quantity * oi.unit_price), 0
    ) AS total_revenue

FROM products p

LEFT JOIN order_items oi
    ON p.product_id = oi.product_id

LEFT JOIN orders o
    ON oi.order_id = o.order_id
    AND o.order_status IN ('CONFIRMED', 'COMPLETED')

GROUP BY
    p.product_id,
    p.product_name,
    p.category,
    p.price,
    p.stock_quantity;

-- ============================================
-- END OF PRODUCT VIEW
-- ============================================