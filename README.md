# Car Rental System

A complete Car Rental System web application built using Java, JSP, Servlets, JDBC, and MySQL.

## Features
- **User**: Browse cars, search/filter, view details, book cars, view booking history, cancel bookings.
- **Admin**: Dashboard, add/edit/delete cars, manage bookings (view/cancel/update status).
- **Authentication**: Secure login/registration for users and admins.

## Prerequisites
- Java JDK 8+
- Apache Maven
- MySQL Server
- Apache Tomcat 9+ (or any Servlet 4.0+ container)

## Setup Instructions

### 1. Database Setup
1. Open your MySQL client (e.g., MySQL Workbench, phpMyAdmin).
2. Create the database and tables by running the script located at:
   `database/schema.sql`
   
   This will create the `car_rental_db` database, tables, and insert a default admin account (`admin`/`admin123`) and some sample cars.

### 2. Configuration
1. Open `src/main/java/com/carrental/config/DBConnection.java`.
2. Update the `URL`, `USER`, and `PASSWORD` constants if your MySQL configuration differs from the defaults (localhost:3306, root, empty password).

### 3. Build the Project
Open a terminal in the project root directory and run:
```bash
mvn clean package
```
This will generate a `CarRentalSystem.war` file in the `target/` directory.

### 4. Deployment
1. Copy the `CarRentalSystem.war` file to the `webapps` directory of your Tomcat installation.
2. Start Tomcat.
3. Access the application at: `http://localhost:8080/CarRentalSystem/`

## Usage
- **User Portal**: `http://localhost:8080/CarRentalSystem/`
- **Admin Portal**: `http://localhost:8080/CarRentalSystem/admin/login.jsp`
  - Default Admin Credentials:
    - Username: `admin`
    - Password: `admin123`

## Project Structure
- `src/main/java`: Backend source code (Models, DAOs, Servlets).
- `src/main/webapp`: Frontend files (JSP, CSS, Images).
- `database`: SQL scripts.
