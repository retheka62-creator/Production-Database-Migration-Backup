-- ============================================
-- PROJECT: Production Database Capstone
-- ============================================

USE production_db;

DELIMITER $$

CREATE PROCEDURE RefreshAllSummaries()

BEGIN

    CALL RefreshCustomerSalesSummary();

    CALL RefreshProductSalesSummary();

    CALL RefreshDailySalesSummary();

END $$

DELIMITER ;

-- ============================================
-- END OF MASTER REFRESH PROCEDURE
-- ============================================