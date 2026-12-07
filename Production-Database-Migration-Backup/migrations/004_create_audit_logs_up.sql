-- ============================================
-- PROJECT: Production Database Capstone
-- DESCRIPTION: Create Audit Log Table
-- ============================================

USE production_db;

CREATE TABLE audit_logs (

    audit_id BIGINT AUTO_INCREMENT PRIMARY KEY,

    table_name VARCHAR(100) NOT NULL,

    operation_type VARCHAR(20) NOT NULL,

    record_id INT NOT NULL,

    old_values JSON,

    new_values JSON,

    changed_by VARCHAR(255),

    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

) ENGINE=InnoDB;

-- ============================================
-- END OF MIGRATION 004
-- ============================================