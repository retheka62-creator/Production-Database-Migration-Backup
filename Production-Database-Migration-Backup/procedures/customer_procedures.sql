-- ============================================
-- PROJECT: Production Database Capstone
-- PROCEDURE 1: CUSTOMER REGISTRATION
-- ============================================

USE production_db;

DELIMITER $$

CREATE PROCEDURE RegisterCustomer(
    IN p_customer_name VARCHAR(100),
    IN p_email VARCHAR(150),
    IN p_phone VARCHAR(20),
    IN p_address TEXT
)
BEGIN

    -- Validate customer name
    IF p_customer_name IS NULL OR p_customer_name = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Customer name is required';
    END IF;

    -- Validate email
    IF p_email IS NULL OR p_email = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Customer email is required';
    END IF;

    -- Insert customer details
    INSERT INTO customers (
        customer_name,
        email,
        phone,
        address
    )
    VALUES (
        p_customer_name,
        p_email,
        p_phone,
        p_address
    );

END $$

DELIMITER ;

-- ============================================
-- END OF CUSTOMER PROCEDURE
-- ============================================