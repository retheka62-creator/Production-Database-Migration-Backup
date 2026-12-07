@echo off

REM ============================================
REM PROJECT: Production Database Capstone
REM ============================================

SET DB_NAME=production_db
SET DB_USER=root

ECHO ============================================
ECHO DATABASE RESTORE UTILITY
ECHO ============================================

SET /P BACKUP_FILE=Enter the full backup file path:

IF NOT EXIST "%BACKUP_FILE%" (
    ECHO ERROR: Backup file not found!
    EXIT /B 1
)

ECHO.
ECHO WARNING: This operation imports database data.
ECHO Ensure the target database exists.
ECHO.

SET /P CONFIRM=Continue? (Y/N):

IF /I NOT "%CONFIRM%"=="Y" (
    ECHO Restore cancelled.
    EXIT /B 0
)

ECHO Starting database restoration...

mysql -u %DB_USER% -p %DB_NAME% < "%BACKUP_FILE%"

IF ERRORLEVEL 1 (
    ECHO Database restoration failed!
    EXIT /B 1
)

ECHO Database restoration completed successfully.

REM ============================================
REM END OF RESTORE SCRIPT
REM ============================================