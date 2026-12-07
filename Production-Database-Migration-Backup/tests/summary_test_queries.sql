-- ============================================
-- SUMMARY TABLE TESTING
-- ============================================

-- Refresh all summary tables

CALL RefreshAllSummaries();


-- Check customer summary

SELECT *
FROM customer_sales_summary;


-- Check product summary

SELECT *
FROM product_sales_summary;


-- Check daily sales summary

SELECT *
FROM daily_sales_summary;


-- Check top customers

SELECT *
FROM customer_sales_summary
ORDER BY total_spent DESC
LIMIT 5;


-- Check top products

SELECT *
FROM product_sales_summary
ORDER BY total_revenue DESC
LIMIT 5;


-- ============================================
-- END OF SUMMARY TESTING
-- ============================================