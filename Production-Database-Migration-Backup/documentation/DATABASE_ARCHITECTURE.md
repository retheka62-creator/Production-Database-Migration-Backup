# Database Architecture Documentation

## 1. Introduction

The Production Database Capstone uses a relational database architecture designed around an Online Order Management System.

The architecture separates operational data, audit information, and analytical reporting.

## 2. Database Components

### Operational Database

Contains five primary tables:

- customers
- products
- orders
- order_items
- payments

### Audit Management

The audit_logs table stores information about database modifications.

Triggers are designed to capture INSERT, UPDATE, and DELETE operations.

### Analytical Reporting

Database views provide customer, sales, and product performance information.

Summary tables store precomputed analytical information.

### Backup Management

Windows Batch scripts automate logical backup and restoration operations using MySQL command-line utilities.

## 3. Database Relationships

CUSTOMERS
    |
    | One-to-Many
    |
ORDERS
    |
    | One-to-Many
    |
ORDER_ITEMS
    |
    | Many-to-One
    |
PRODUCTS

ORDERS
    |
    | One-to-Many
    |
PAYMENTS

## 4. Migration Architecture

Migration files are numbered and organized using UP and DOWN scripts.

This approach provides an organized method for tracking database schema modifications.

## 5. Stored Procedure Architecture

Stored procedures separate reusable database operations from individual SQL statements.

They support customer registration, order creation, payment recording, and analytical summary refresh operations.

## 6. Audit Architecture

Database triggers automatically create audit records when supported database operations occur.

Audit records contain old values, new values, operation type, record identifier, and timestamp.

## 7. Analytical Architecture

The project uses normal database views for reporting and summary tables for precomputed analytical information.

Refresh procedures update the summary tables from operational database records.

## 8. Backup Architecture

The backup process exports database information into SQL files.

The restoration process imports a selected backup into a prepared recovery database.

## 9. Conclusion

The architecture combines database schema management, reusable SQL operations, audit logging, analytical reporting, and backup planning into one structured database project.