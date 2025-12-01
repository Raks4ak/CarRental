@echo off
echo Starting Car Rental System...
echo Ensure MySQL is running and the database 'car_rental_db' is created.
call mvn jetty:run
pause
