-- ============================================
-- PROJECT: Production Database Capstone
-- PROCEDURE 2: ORDER CREATION
-- ============================================

USE production_db;

DELIMITER $$

CREATE PROCEDURE CreateOrder(
    IN p_customer_id INT,
    IN p_total_amount DECIMAL(12,2)
)
BEGIN

    DECLARE v_customer_count INT;

    -- Error handling
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Validate customer
    SELECT COUNT(*)
    INTO v_customer_count
    FROM customers
    WHERE customer_id = p_customer_id;

    IF v_customer_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Customer does not exist';
    END IF;

    -- Validate amount
    IF p_total_amount IS NULL OR p_total_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid order amount';
    END IF;

    -- Insert order
    INSERT INTO orders (
        customer_id,
        total_amount,
        order_status,
        order_reference
    )
    VALUES (
        p_customer_id,
        p_total_amount,
        'PENDING',
        UUID()
    );

    COMMIT;

END $$

DELIMITER ;

-- ============================================
-- END OF ORDER PROCEDURE
-- ============================================