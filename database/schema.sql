CREATE DATABASE IF NOT EXISTS car_rental_db;
USE car_rental_db;

-- Users Table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Admins Table
CREATE TABLE IF NOT EXISTS admins (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL
);

-- Cars Table
CREATE TABLE IF NOT EXISTS cars (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    model VARCHAR(100) NOT NULL,
    brand VARCHAR(100) NOT NULL,
    price_per_day DECIMAL(10, 2) NOT NULL,
    fuel_type ENUM('Petrol', 'Diesel', 'Electric', 'Hybrid') NOT NULL,
    transmission ENUM('Automatic', 'Manual') NOT NULL,
    type ENUM('SUV', 'Sedan', 'Hatchback', 'Luxury') NOT NULL,
    image_path VARCHAR(255),
    status ENUM('Available', 'Booked', 'Maintenance') DEFAULT 'Available',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Bookings Table
CREATE TABLE IF NOT EXISTS bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    car_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    total_price DECIMAL(10, 2) NOT NULL,
    status ENUM('Pending', 'Confirmed', 'Cancelled', 'Completed') DEFAULT 'Pending',
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (car_id) REFERENCES cars(id) ON DELETE CASCADE
);

-- Sample Data
INSERT INTO admins (username, password) VALUES ('admin', 'admin123');

INSERT INTO cars (name, model, brand, price_per_day, fuel_type, transmission, type, image_path, status) VALUES 
('Civic', '2023', 'Honda', 4000.00, 'Petrol', 'Automatic', 'Sedan', 'civic.jpg', 'Available'),
('Model S', '2024', 'Tesla', 10000.00, 'Electric', 'Automatic', 'Luxury', 'models.jpg', 'Available'),
('Swift', '2023', 'Suzuki', 2500.00, 'Petrol', 'Manual', 'Hatchback', 'swift.jpg', 'Available'),
('Fortuner', '2023', 'Toyota', 7500.00, 'Diesel', 'Automatic', 'SUV', 'fortuner.jpg', 'Available'),
('Grand i10', '2023', 'Hyundai', 2200.00, 'Petrol', 'Manual', 'Hatchback', 'grandi10.jpg', 'Available'),
('City', '2023', 'Honda', 3500.00, 'Petrol', 'Automatic', 'Sedan', 'city.jpg', 'Available'),
('Innova Crysta', '2023', 'Toyota', 6000.00, 'Diesel', 'Manual', 'SUV', 'innova.jpg', 'Available'),
('Thar', '2023', 'Mahindra', 5500.00, 'Diesel', 'Manual', 'SUV', 'thar.jpg', 'Available'),
('Nexon', '2023', 'Tata', 3000.00, 'Electric', 'Automatic', 'SUV', 'nexon.jpg', 'Available'),
('Creta', '2023', 'Hyundai', 4500.00, 'Diesel', 'Automatic', 'SUV', 'creta.jpg', 'Available'),
('Baleno', '2023', 'Suzuki', 2600.00, 'Petrol', 'Automatic', 'Hatchback', 'baleno.jpg', 'Available'),
('Seltos', '2023', 'Kia', 4500.00, 'Diesel', 'Automatic', 'SUV', 'seltos.jpg', 'Available'),
('Scorpio N', '2023', 'Mahindra', 6500.00, 'Diesel', 'Manual', 'SUV', 'scorpio.jpg', 'Available'),
('XUV700', '2023', 'Mahindra', 7000.00, 'Diesel', 'Automatic', 'SUV', 'xuv700.jpg', 'Available'),
('Harrier', '2023', 'Tata', 6000.00, 'Diesel', 'Manual', 'SUV', 'harrier.jpg', 'Available'),
('Alto K10', '2023', 'Suzuki', 1500.00, 'Petrol', 'Manual', 'Hatchback', 'alto.jpg', 'Available'),
('Wagon R', '2023', 'Suzuki', 1800.00, 'CNG', 'Manual', 'Hatchback', 'wagonr.jpg', 'Available'),
('Dzire', '2023', 'Suzuki', 2800.00, 'Petrol', 'Automatic', 'Sedan', 'dzire.jpg', 'Available'),
('Verna', '2023', 'Hyundai', 3800.00, 'Petrol', 'Automatic', 'Sedan', 'verna.jpg', 'Available'),
('Venue', '2023', 'Hyundai', 3200.00, 'Petrol', 'Manual', 'SUV', 'venue.jpg', 'Available'),
('Brezza', '2023', 'Suzuki', 3500.00, 'Petrol', 'Automatic', 'SUV', 'brezza.jpg', 'Available'),
('Ertiga', '2023', 'Suzuki', 4000.00, 'CNG', 'Manual', 'SUV', 'ertiga.jpg', 'Available'),
('Eeco', '2023', 'Suzuki', 1500.00, 'Petrol', 'Manual', 'Hatchback', 'eeco.jpg', 'Available'),
('Tiago', '2023', 'Tata', 2000.00, 'Petrol', 'Manual', 'Hatchback', 'tiago.jpg', 'Available'),
('Altroz', '2023', 'Tata', 2500.00, 'Diesel', 'Manual', 'Hatchback', 'altroz.jpg', 'Available'),
('Safari', '2023', 'Tata', 7500.00, 'Diesel', 'Automatic', 'SUV', 'safari.jpg', 'Available'),
('Compass', '2023', 'Jeep', 6500.00, 'Diesel', 'Automatic', 'SUV', 'compass.jpg', 'Available'),
('Hector', '2023', 'MG', 5500.00, 'Petrol', 'Automatic', 'SUV', 'hector.jpg', 'Available'),
('Virtus', '2023', 'Volkswagen', 4200.00, 'Petrol', 'Automatic', 'Sedan', 'virtus.jpg', 'Available'),
('Slavia', '2023', 'Skoda', 4000.00, 'Petrol', 'Manual', 'Sedan', 'slavia.jpg', 'Available');
