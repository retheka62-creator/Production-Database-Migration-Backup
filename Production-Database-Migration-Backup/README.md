# Production Database Migration & Backup Strategy Capstone

## 1. Project Overview

The Production Database Migration & Backup Strategy Capstone is a database management project designed to demonstrate database schema version control, migration management, automated audit logging, analytical reporting, and database backup and recovery strategies.

The project uses MySQL to design and manage an Online Order Management Database.

The primary objective is to create a structured database architecture that supports database modifications, data integrity, analytical reporting, and disaster recovery planning.

## 2. Project Objectives

- Implement version-controlled database migration scripts.
- Create UP and DOWN migration files.
- Develop reusable stored procedures.
- Implement automated audit logging using database triggers.
- Create database views for analytical reporting.
- Implement materialized-view-like summary tables.
- Develop automated database backup scripts.
- Create database restoration scripts.
- Document disaster recovery procedures.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Database management |
| SQL | Database implementation |
| VS Code | SQL file development |
| Git | Version control |
| GitHub | Source code repository |
| Windows Batch | Backup and restore automation |

## 4. Project Architecture

The project contains the following components:

1. Database Schema: Manages customers, products, orders, order items, and payments.
2. Migration Management: Maintains database schema changes using UP and DOWN scripts.
3. Stored Procedures: Provides reusable database operations.
4. Audit Logging: Records INSERT, UPDATE, and DELETE activities.
5. Database Views: Generates analytical reports.
6. Summary Tables: Stores precomputed analytical information.
7. Backup Management: Provides database backup and restoration scripts.
8. Disaster Recovery: Documents database recovery procedures.

## 5. Database Tables

The database contains the following tables:

| Table | Description |
|---|---|
| customers | Stores customer information |
| products | Stores product information |
| orders | Stores customer orders |
| order_items | Stores ordered products |
| payments | Stores payment information |
| audit_logs | Maintains database activity records |

## 6. Database Migration Management

Database migration scripts are maintained in the migrations directory.

The project uses two migration types:

- UP Migration: Applies database schema changes.
- DOWN Migration: Reverses corresponding schema changes.

Migration files are numbered to maintain their intended execution order.

## 7. Stored Procedures

The procedures directory contains reusable database operations.

Implemented procedures include:

- RegisterCustomer
- CreateOrder
- ProcessPayment
- RefreshCustomerSalesSummary
- RefreshProductSalesSummary
- RefreshDailySalesSummary
- RefreshAllSummaries

## 8. Automated Audit Logging

Database triggers are designed to record database activities.

The audit system tracks:

- INSERT operations
- UPDATE operations
- DELETE operations

Audit information includes table name, operation type, record ID, old values, new values, database account, and timestamp.

## 9. Database Views

The project includes analytical views:

- vw_customer_orders
- vw_sales_performance
- vw_product_performance

These views provide customer, sales, and product performance information.

## 10. Materialized View Alternative

MySQL does not provide native materialized views.

Therefore, this project uses summary tables and stored procedures to implement similar functionality.

Summary tables include:

- customer_sales_summary
- product_sales_summary
- daily_sales_summary

The refresh procedures recalculate and store analytical results.

## 11. Backup and Restore Strategy

The backups directory contains:

- backup.bat
- restore.bat

The backup script uses mysqldump to export database information.

The restoration script imports a selected SQL backup into the target database.

## 12. Disaster Recovery

The disaster recovery strategy describes how to recover database information following accidental deletion, database corruption, or system failure.

The recovery process includes:

1. Identify the database failure.
2. Locate the latest valid backup.
3. Prepare a recovery database.
4. Restore the selected backup.
5. Verify database tables and records.
6. Resume database operations after validation.

Refer to documentation/DISASTER_RECOVERY.md for detailed procedures.

## 13. Project Directory Structure
Production-Database-Capstone/
│
├── migrations/
├── procedures/
├── triggers/
├── views/
├── backups/
├── documentation/
├── tests/
│
├── README.md
└── .gitignore

## 14. Project Usage

1. Install MySQL 8.x.
2. Create the production_db database.
3. Apply migration scripts in numerical order.
4. Create stored procedures.
5. Create database triggers.
6. Create