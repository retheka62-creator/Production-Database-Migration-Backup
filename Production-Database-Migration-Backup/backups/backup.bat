@echo off

REM ============================================
REM PROJECT: Production Database Capstone
REM ============================================

SET DB_NAME=production_db
SET DB_USER=root

REM Backup directory
SET BACKUP_DIR=D:\DatabaseBackups

REM Get current date and time
FOR /F "tokens=1-3 delims=/" %%A IN ("%DATE%") DO (
    SET DATESTAMP=%%C-%%A-%%B
)

FOR /F "tokens=1-2 delims=:" %%A IN ("%TIME%") DO (
    SET TIMESTAMP=%%A%%B
)

SET TIMESTAMP=%TIMESTAMP: =0%

REM Create backup folder if missing
IF NOT EXIST "%BACKUP_DIR%" (
    MKDIR "%BACKUP_DIR%"
)

REM Generate backup filename
SET BACKUP_FILE=%BACKUP_DIR%\%DB_NAME%_%DATESTAMP%_%TIMESTAMP%.sql

ECHO Starting database backup...

REM Execute MySQL backup
mysqldump -u %DB_USER% -p --single-transaction --routines --triggers --events %DB_NAME% > "%BACKUP_FILE%"

IF ERRORLEVEL 1 (
    ECHO Backup failed!
    DEL "%BACKUP_FILE%" 2>NUL
    EXIT /B 1
)

IF NOT EXIST "%BACKUP_FILE%" (
    ECHO Backup file was not created!
    EXIT /B 1
)

ECHO Backup completed successfully.
ECHO Backup location: %BACKUP_FILE%

REM ============================================
REM END OF BACKUP SCRIPT
REM ============================================