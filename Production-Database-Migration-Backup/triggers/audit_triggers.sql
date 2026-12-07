-- ============================================
-- PROJECT: Production Database Capstone
-- DESCRIPTION: Automated Audit Logging
-- ============================================

USE production_db;

DELIMITER $$


-- ============================================
-- CUSTOMER INSERT TRIGGER
-- ============================================

CREATE TRIGGER trg_customer_after_insert
AFTER INSERT ON customers
FOR EACH ROW
BEGIN

    INSERT INTO audit_logs (
        table_name,
        operation_type,
        record_id,
        old_values,
        new_values,
        changed_by
    )
    VALUES (
        'customers',
        'INSERT',
        NEW.customer_id,
        NULL,
        JSON_OBJECT(
            'customer_name', NEW.customer_name,
            'email', NEW.email,
            'phone', NEW.phone
        ),
        CURRENT_USER()
    );

END $$


-- ============================================
-- CUSTOMER UPDATE TRIGGER
-- ============================================

CREATE TRIGGER trg_customer_after_update
AFTER UPDATE ON customers
FOR EACH ROW
BEGIN

    INSERT INTO audit_logs (
        table_name,
        operation_type,
        record_id,
        old_values,
        new_values,
        changed_by
    )
    VALUES (
        'customers',
        'UPDATE',
        NEW.customer_id,

        JSON_OBJECT(
            'customer_name', OLD.customer_name,
            'email', OLD.email,
            'phone', OLD.phone
        ),

        JSON_OBJECT(
            'customer_name', NEW.customer_name,
            'email', NEW.email,
            'phone', NEW.phone
        ),

        CURRENT_USER()
    );

END $$


-- ============================================
-- CUSTOMER DELETE TRIGGER
-- ============================================

CREATE TRIGGER trg_customer_after_delete
AFTER DELETE ON customers
FOR EACH ROW
BEGIN

    INSERT INTO audit_logs (
        table_name,
        operation_type,
        record_id,
        old_values,
        new_values,
        changed_by
    )
    VALUES (
        'customers',
        'DELETE',
        OLD.customer_id,

        JSON_OBJECT(
            'customer_name', OLD.customer_name,
            'email', OLD.email,
            'phone', OLD.phone
        ),

        NULL,

        CURRENT_USER()
    );

END $$


-- ============================================
-- PRODUCT INSERT TRIGGER
-- ============================================

CREATE TRIGGER trg_product_after_insert
AFTER INSERT ON products
FOR EACH ROW
BEGIN

    INSERT INTO audit_logs (
        table_name,
        operation_type,
        record_id,
        new_values,
        changed_by
    )
    VALUES (
        'products',
        'INSERT',
        NEW.product_id,

        JSON_OBJECT(
            'product_name', NEW.product_name,
            'price', NEW.price,
            'stock_quantity', NEW.stock_quantity
        ),

        CURRENT_USER()
    );

END $$


-- ============================================
-- PRODUCT UPDATE TRIGGER
-- ============================================

CREATE TRIGGER trg_product_after_update
AFTER UPDATE ON products
FOR EACH ROW
BEGIN

    INSERT INTO audit_logs (
        table_name,
        operation_type,
        record_id,
        old_values,
        new_values,
        changed_by
    )
    VALUES (
        'products',
        'UPDATE',
        NEW.product_id,

        JSON_OBJECT(
            'price', OLD.price,
            'stock_quantity', OLD.stock_quantity
        ),

        JSON_OBJECT(
            'price', NEW.price,
            'stock_quantity', NEW.stock_quantity
        ),

        CURRENT_USER()
    );

END $$


-- ============================================
-- PRODUCT DELETE TRIGGER
-- ============================================

CREATE TRIGGER trg_product_after_delete
AFTER DELETE ON products
FOR EACH ROW
BEGIN

    INSERT INTO audit_logs (
        table_name,
        operation_type,
        record_id,
        old_values,
        changed_by
    )
    VALUES (
        'products',
        'DELETE',
        OLD.product_id,

        JSON_OBJECT(
            'product_name', OLD.product_name,
            'price', OLD.price
        ),

        CURRENT_USER()
    );

END $$


-- ============================================
-- ORDER INSERT TRIGGER
-- ============================================

CREATE TRIGGER trg_order_after_insert
AFTER INSERT ON orders
FOR EACH ROW
BEGIN

    INSERT INTO audit_logs (
        table_name,
        operation_type,
        record_id,
        new_values,
        changed_by
    )
    VALUES (
        'orders',
        'INSERT',
        NEW.order_id,

        JSON_OBJECT(
            'customer_id', NEW.customer_id,
            'total_amount', NEW.total_amount,
            'order_status', NEW.order_status
        ),

        CURRENT_USER()
    );

END $$


-- ============================================
-- ORDER UPDATE TRIGGER
-- ============================================

CREATE TRIGGER trg_order_after_update
AFTER UPDATE ON orders
FOR EACH ROW
BEGIN

    INSERT INTO audit_logs (
        table_name,
        operation_type,
        record_id,
        old_values,
        new_values,
        changed_by
    )
    VALUES (
        'orders',
        'UPDATE',
        NEW.order_id,

        JSON_OBJECT(
            'total_amount', OLD.total_amount,
            'order_status', OLD.order_status
        ),

        JSON_OBJECT(
            'total_amount', NEW.total_amount,
            'order_status', NEW.order_status
        ),

        CURRENT_USER()
    );

END $$


-- ============================================
-- ORDER DELETE TRIGGER
-- ============================================

CREATE TRIGGER trg_order_after_delete
AFTER DELETE ON orders
FOR EACH ROW
BEGIN

    INSERT INTO audit_logs (
        table_name,
        operation_type,
        record_id,
        old_values,
        changed_by
    )
    VALUES (
        'orders',
        'DELETE',
        OLD.order_id,

        JSON_OBJECT(
            'customer_id', OLD.customer_id,
            'total_amount', OLD.total_amount,
            'order_status', OLD.order_status
        ),

        CURRENT_USER()
    );

END $$


DELIMITER ;

-- ============================================
-- END OF AUDIT TRIGGERS
-- ============================================