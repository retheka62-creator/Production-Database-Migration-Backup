-- ============================================
-- PROJECT: Production Database Capstone
-- PROCEDURE 3: PAYMENT PROCESSING
-- ============================================

USE production_db;

DELIMITER $$

CREATE PROCEDURE ProcessPayment(
    IN p_order_id INT,
    IN p_payment_amount DECIMAL(12,2),
    IN p_payment_method VARCHAR(50)
)
BEGIN

    DECLARE v_order_count INT;

    -- Error handling
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Check order existence
    SELECT COUNT(*)
    INTO v_order_count
    FROM orders
    WHERE order_id = p_order_id;

    IF v_order_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Order does not exist';
    END IF;

    -- Validate payment amount
    IF p_payment_amount IS NULL OR p_payment_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid payment amount';
    END IF;

    -- Validate payment method
    IF p_payment_method IS NULL OR p_payment_method = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment method is required';
    END IF;

    -- Insert payment
    INSERT INTO payments (
        order_id,
        payment_amount,
        payment_method,
        payment_status,
        transaction_reference,
        payment_verified
    )
    VALUES (
        p_order_id,
        p_payment_amount,
        p_payment_method,
        'PENDING',
        UUID(),
        FALSE
    );

    COMMIT;

END $$

DELIMITER ;

-- ============================================
-- END OF PAYMENT PROCEDURE
-- ============================================