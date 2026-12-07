-- ============================================
-- PROJECT: Production Database Capstone
-- ============================================

USE production_db;

DELIMITER $$

CREATE PROCEDURE RefreshCustomerSalesSummary()

BEGIN

    DELETE FROM customer_sales_summary;

    INSERT INTO customer_sales_summary (
        customer_id,
        customer_name,
        total_orders,
        total_spent,
        last_order_date
    )

    SELECT
        c.customer_id,
        c.customer_name,
        COUNT(o.order_id),
        COALESCE(SUM(o.total_amount), 0),
        MAX(o.order_date)

    FROM customers c

    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
        AND o.order_status IN ('CONFIRMED', 'COMPLETED')

    GROUP BY
        c.customer_id,
        c.customer_name;

END $$


CREATE PROCEDURE RefreshProductSalesSummary()

BEGIN

    DELETE FROM product_sales_summary;

    INSERT INTO product_sales_summary (
        product_id,
        product_name,
        total_units_sold,
        total_revenue
    )

    SELECT
        p.product_id,
        p.product_name,
        COALESCE(SUM(oi.quantity), 0),
        COALESCE(
            SUM(oi.quantity * oi.unit_price), 0
        )

    FROM products p

    LEFT JOIN order_items oi
        ON p.product_id = oi.product_id

    LEFT JOIN orders o
        ON oi.order_id = o.order_id
        AND o.order_status IN ('CONFIRMED', 'COMPLETED')

    GROUP BY
        p.product_id,
        p.product_name;

END $$


CREATE PROCEDURE RefreshDailySalesSummary()

BEGIN

    DELETE FROM daily_sales_summary;

    INSERT INTO daily_sales_summary (
        sales_date,
        total_orders,
        total_sales,
        average_order_value
    )

    SELECT
        DATE(order_date),
        COUNT(*),
        SUM(total_amount),
        AVG(total_amount)

    FROM orders

    WHERE order_status IN ('CONFIRMED', 'COMPLETED')

    GROUP BY DATE(order_date);

END $$


DELIMITER ;

-- ============================================
-- END OF REFRESH PROCEDURES
-- ============================================