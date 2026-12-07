-- ============================================
-- MIGRATION: 004 ROLLBACK
-- DESCRIPTION: Remove Audit Log Table
-- ============================================

USE production_db;
DROP TABLE IF EXISTS audit_logs;

-- ============================================
-- END OF ROLLBACK 004
-- ============================================