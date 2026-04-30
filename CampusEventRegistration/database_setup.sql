-- Database setup script for Campus Event Registration System
-- Run this script in MySQL to create the required database and tables

-- Create Database
CREATE DATABASE IF NOT EXISTS campus_event_db;
USE campus_event_db;

-- Create Users Table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Events Table
CREATE TABLE IF NOT EXISTS events (
    event_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    date DATE NOT NULL,
    created_by INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES users(id)
);

-- Create Registrations Table
CREATE TABLE IF NOT EXISTS registrations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    event_id INT NOT NULL,
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES users(id),
    FOREIGN KEY (event_id) REFERENCES events(event_id),
    UNIQUE KEY unique_registration (student_id, event_id)
);

-- Insert sample admin user (email: admin@campus.com, password: admin123)
INSERT INTO users (name, email, password, role) VALUES 
('Admin User', 'admin@campus.com', 'admin123', 'admin');

-- Insert sample student users
INSERT INTO users (name, email, password, role) VALUES 
('John Doe', 'john@campus.com', 'john123', 'student'),
('Jane Smith', 'jane@campus.com', 'jane123', 'student'),
('Bob Johnson', 'bob@campus.com', 'bob123', 'student');

-- Insert sample events
INSERT INTO events (title, description, date, created_by) VALUES 
('Tech Conference 2024', 'Annual technology conference with industry experts', '2024-06-15', 1),
('Sports Day', 'Campus-wide sports and athletic events', '2024-07-20', 1),
('Cultural Festival', 'Celebrate diverse cultures on campus', '2024-08-10', 1);

-- Insert sample registrations
INSERT INTO registrations (student_id, event_id) VALUES 
(2, 1),
(2, 2),
(3, 1),
(4, 3);

-- Display confirmation
SELECT 'Database setup complete!' as Status;
SELECT COUNT(*) as 'Total Users' FROM users;
SELECT COUNT(*) as 'Total Events' FROM events;
SELECT COUNT(*) as 'Total Registrations' FROM registrations;
