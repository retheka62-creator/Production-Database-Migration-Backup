-- ============================================
-- VIEW TESTING QUERIES
-- ============================================

-- Test 1: Customer Order Report

SELECT *
FROM vw_customer_orders;


-- Test 2: Sales Performance Report

SELECT *
FROM vw_sales_performance;

-- Test 3: Product Performance Report

SELECT *
FROM vw_product_performance;


-- Test 4: Top 5 Customers

SELECT *
FROM vw_customer_orders
ORDER BY total_spent DESC
LIMIT 5;


-- Test 5: Top 5 Products

SELECT *
FROM vw_product_performance
ORDER BY total_revenue DESC
LIMIT 5;


-- ============================================
-- END OF VIEW TESTING
-- ============================================