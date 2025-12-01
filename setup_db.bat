@echo off
echo ==========================================
echo Car Rental System - Database Setup
echo ==========================================
echo.
echo This script will create the 'car_rental_db' database and tables.
echo You will be prompted for your MySQL 'root' user password.
echo.
mysql -u root -p < database/schema.sql
echo.
if %errorlevel% equ 0 (
    echo Database setup completed successfully!
) else (
    echo Error: Database setup failed. Please check your password and try again.
)
pause
