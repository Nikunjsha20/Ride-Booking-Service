-- Ride Booking Service Database Setup
-- Run this script in your MySQL database to create the required tables

-- Create database (uncomment if you need to create a new database)
-- CREATE DATABASE ride_booking_service;
-- USE ride_booking_service;

-- Users table
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Riders table
CREATE TABLE riders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    vehicle_number VARCHAR(20) NOT NULL,
    vehicle_type ENUM('MOTORCYCLE', 'CAR', 'AUTO', 'BIKE') NOT NULL,
    license_number VARCHAR(50) NOT NULL,
    status ENUM('ACTIVE', 'INACTIVE', 'SUSPENDED') DEFAULT 'ACTIVE',
    rating DECIMAL(3,2) DEFAULT 0.00,
    total_rides INT DEFAULT 0,
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Rides table
CREATE TABLE rides (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    rider_id INT,
    pickup VARCHAR(255) NOT NULL,
    `drop` VARCHAR(255) NOT NULL,
    ride_type ENUM('STANDARD', 'PREMIUM', 'LUXURY', 'SHARED') DEFAULT 'STANDARD',
    status ENUM('PENDING', 'CONFIRMED', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED') DEFAULT 'PENDING',
    ride_date DATETIME NOT NULL,
    fare DECIMAL(10,2) DEFAULT 0.00,
    driver_name VARCHAR(100),
    vehicle_number VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (rider_id) REFERENCES riders(id) ON DELETE SET NULL
);

-- Reviews table
CREATE TABLE reviews (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ride_id INT NOT NULL,
    user_id INT NOT NULL,
    rating INT NOT NULL CHECK (rating >= 1 AND rating <= 5),
    comment TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (ride_id) REFERENCES rides(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_ride_review (user_id, ride_id)
);

-- Create indexes for better performance
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_riders_email ON riders(email);
CREATE INDEX idx_riders_status ON riders(status);
CREATE INDEX idx_riders_available ON riders(is_available);
CREATE INDEX idx_rides_user_id ON rides(user_id);
CREATE INDEX idx_rides_rider_id ON rides(rider_id);
CREATE INDEX idx_rides_status ON rides(status);
CREATE INDEX idx_rides_ride_date ON rides(ride_date);
CREATE INDEX idx_reviews_ride_id ON reviews(ride_id);
CREATE INDEX idx_reviews_user_id ON reviews(user_id);

-- Insert sample data (optional - for testing)
INSERT INTO users (name, email, password) VALUES 
('John Doe', 'john@example.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa'), -- password: password123
('Jane Smith', 'jane@example.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa'); -- password: password123

-- Sample riders
INSERT INTO riders (name, email, password, phone_number, vehicle_number, vehicle_type, license_number, status, rating, total_rides, is_available) VALUES
('Mike Johnson', 'mike@rider.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', '+1-555-0101', 'NYC-1234', 'CAR', 'DL-123456789', 'ACTIVE', 4.8, 45, TRUE),
('Sarah Wilson', 'sarah@rider.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', '+1-555-0102', 'NYC-5678', 'MOTORCYCLE', 'DL-987654321', 'ACTIVE', 4.9, 67, TRUE),
('Alex Chen', 'alex@rider.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', '+1-555-0103', 'NYC-9999', 'AUTO', 'DL-456789123', 'ACTIVE', 4.7, 23, FALSE);

-- Sample rides
INSERT INTO rides (user_id, rider_id, pickup, `drop`, ride_type, status, ride_date, fare, driver_name, vehicle_number) VALUES
(1, 1, 'Central Park, New York', 'Times Square, New York', 'STANDARD', 'COMPLETED', '2024-01-15 10:00:00', 25.50, 'Mike Johnson', 'NYC-1234'),
(1, 2, 'Brooklyn Bridge, New York', 'Empire State Building, New York', 'PREMIUM', 'COMPLETED', '2024-01-16 14:30:00', 35.00, 'Sarah Wilson', 'NYC-5678'),
(2, NULL, 'Central Station, Chicago', 'Millennium Park, Chicago', 'STANDARD', 'PENDING', '2024-01-20 09:00:00', 18.75, NULL, NULL);

-- Sample reviews
INSERT INTO reviews (ride_id, user_id, rating, comment) VALUES
(1, 1, 5, 'Great ride! Driver was very professional and arrived on time.'),
(2, 1, 4, 'Good service, clean car. Would recommend!');
