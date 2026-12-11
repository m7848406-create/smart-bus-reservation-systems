CREATE DATABASE IF NOT EXISTS smart_bus_db;
USE smart_bus_db;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('PASSENGER', 'ADMIN') DEFAULT 'PASSENGER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE buses (
    bus_id INT AUTO_INCREMENT PRIMARY KEY,
    bus_number VARCHAR(30) NOT NULL UNIQUE,
    bus_name VARCHAR(100) NOT NULL,
    source_city VARCHAR(80) NOT NULL,
    destination_city VARCHAR(80) NOT NULL,
    departure_time TIME NOT NULL,
    arrival_time TIME NOT NULL,
    route_stops TEXT NOT NULL,
    total_seats INT NOT NULL,
    fare DECIMAL(8, 2) NOT NULL
);

CREATE TABLE bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    pnr VARCHAR(20) NOT NULL UNIQUE,
    user_id INT NOT NULL,
    bus_id INT NOT NULL,
    seat_number INT NOT NULL,
    travel_date DATE NOT NULL,
    status ENUM('BOOKED', 'CANCELLED') DEFAULT 'BOOKED',
    booked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (bus_id) REFERENCES buses(bus_id)
);

INSERT INTO users (full_name, email, password_hash, role) VALUES
('Swati', 'swati@cse.edu', 'pass123', 'PASSENGER'),
('Manjunath', 'manjunath@cse.edu', 'admin123', 'ADMIN'),
('Riyana', 'riyana@cse.edu', 'pass123', 'PASSENGER'),
('Trisha', 'trisha@cse.edu', 'pass123', 'PASSENGER');

INSERT INTO buses (bus_number, bus_name, source_city, destination_city, departure_time, arrival_time, route_stops, total_seats, fare)
VALUES
('KA-14-F-1021', 'Malnad Express', 'Shivamogga', 'Bengaluru', '06:30:00', '12:30:00', 'Shivamogga -> Tarikere -> Kadur -> Tumakuru -> Bengaluru', 32, 550.00),
('KA-14-F-2048', 'Sharavathi Sleeper', 'Shivamogga', 'Mysuru', '08:00:00', '13:45:00', 'Shivamogga -> Bhadravathi -> Arsikere -> Hassan -> Mysuru', 28, 480.00),
('KA-19-G-4410', 'Coastal Airavat', 'Bengaluru', 'Mangaluru', '22:00:00', '06:15:00', 'Bengaluru -> Kunigal -> Hassan -> Sakleshpur -> Mangaluru', 32, 750.00);
