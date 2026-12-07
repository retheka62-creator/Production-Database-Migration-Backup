# Database Backup Strategy

## 1. Introduction

This document describes the backup strategy
for the Production Database Capstone project.

The primary objective is to protect database
information against accidental deletion,
system failures and data corruption.

## 2. Backup Method

The project uses MySQL mysqldump to generate
SQL-based database backups.

The backup process includes:

- Database tables
- Database records
- Stored procedures
- Database triggers
- Database events

## 3. Backup Frequency

Recommended production backup schedule:

- Full backup: Daily
- Incremental backup: Periodically using
  binary logs
- Backup verification: After each backup
- Recovery testing: Monthly

Note: The batch script currently implements
a full logical backup, not incremental backups.

## 4. Backup Storage

Backup files are stored separately from
the primary database.

Example location:

D:\DatabaseBackups

Production systems should use encrypted,
access-controlled offsite storage.

## 5. Backup Naming Convention

Example:

production_db_2026-12-02_2030.sql

Each backup should have a unique timestamp.

## 6. Security

- Restrict backup directory permissions.
- Avoid storing database passwords in scripts.
- Protect backup files from unauthorized access.
- Store offsite copies securely.
- Encrypt sensitive backup files.

## 7. Recovery

The restore.bat script imports a selected
SQL backup into the target database.

Before restoration:

1. Verify the backup file.
2. Prepare the recovery database.
3. Confirm the selected backup.
4. Import the backup.
5. Validate restored tables and records.

## 8. Conclusion

A structured backup strategy improves
database reliability and supports disaster
recovery operations.