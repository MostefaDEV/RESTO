-- Database for the Restaurant Management System.
-- Import this file in phpMyAdmin (Import tab) or with:
--   mysql -u root -p restaurentms < database.sql
-- Every table lives in one database (the name set in config.php).

SET NAMES utf8mb4;

-- Admin login (admin.php). Change this password after the first login.
CREATE TABLE IF NOT EXISTS `admin` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `username` VARCHAR(100) NOT NULL,
  `password` VARCHAR(255) NOT NULL
);
INSERT INTO `admin` (`username`, `password`) VALUES ('admin', 'admin123');

-- Customer accounts (index.php, login_register.php, forgotpassword.php)
CREATE TABLE IF NOT EXISTS `registered_users` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `name` VARCHAR(150) NOT NULL,
  `username` VARCHAR(100) NOT NULL,
  `email` VARCHAR(150) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `resettoken` VARCHAR(255) NULL,
  `resettokenexpire` DATE NULL
);

-- Rooms, one table per room type. status is 'book' or 'un book'.
CREATE TABLE IF NOT EXISTS `deluxacroom` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `roomno` VARCHAR(20) NOT NULL,
  `roomtype` VARCHAR(100) NOT NULL,
  `price` VARCHAR(20) NOT NULL,
  `status` VARCHAR(20) NOT NULL DEFAULT 'un book'
);
CREATE TABLE IF NOT EXISTS `acroom` LIKE `deluxacroom`;
CREATE TABLE IF NOT EXISTS `nonac` LIKE `deluxacroom`;

INSERT INTO `deluxacroom` (`roomno`, `roomtype`, `price`) VALUES ('101', 'Delux AC', '3000'), ('102', 'Delux AC', '3000');
INSERT INTO `acroom` (`roomno`, `roomtype`, `price`) VALUES ('201', 'AC', '2000'), ('202', 'AC', '2000');
INSERT INTO `nonac` (`roomno`, `roomtype`, `price`) VALUES ('301', 'Non AC', '1200'), ('302', 'Non AC', '1200');

-- Room bookings (r1.php, r2.php, r3.php, admin/booking.php)
CREATE TABLE IF NOT EXISTS `room booking` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `name` VARCHAR(150),
  `address` VARCHAR(255),
  `state` VARCHAR(100),
  `city` VARCHAR(100),
  `email` VARCHAR(150),
  `cin` VARCHAR(20),
  `cout` VARCHAR(20),
  `members` VARCHAR(20),
  `roomtype` VARCHAR(100),
  `no of rooms` VARCHAR(20)
);

-- Party hall (bh.php). status is 'book' or 'un book'.
CREATE TABLE IF NOT EXISTS `hall` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `status` VARCHAR(20) NOT NULL DEFAULT 'un book'
);
INSERT INTO `hall` (`status`) VALUES ('un book');

CREATE TABLE IF NOT EXISTS `hall_details` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `name` VARCHAR(150),
  `address` VARCHAR(255),
  `state` VARCHAR(100),
  `city` VARCHAR(100),
  `email` VARCHAR(150),
  `date` VARCHAR(20),
  `members` VARCHAR(20),
  `function` VARCHAR(150)
);

-- Food orders (cartpayment.php, admin/adminfood.php)
CREATE TABLE IF NOT EXISTS `food` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `full_name` VARCHAR(150),
  `phone` VARCHAR(20),
  `address` VARCHAR(255)
);

-- Demo card check (cartpayment2.php). Fake test card only, never real cards.
CREATE TABLE IF NOT EXISTS `card details` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `cardno` VARCHAR(20) NOT NULL,
  `cvv` VARCHAR(4) NOT NULL
);
INSERT INTO `card details` (`cardno`, `cvv`) VALUES ('1111222233334444', '123');

-- Contact form (contact.php)
CREATE TABLE IF NOT EXISTS `contact` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `name` VARCHAR(150),
  `email` VARCHAR(150),
  `mobile` VARCHAR(20),
  `address` VARCHAR(255),
  `message` TEXT
);

-- Feedback form (feedback.php)
CREATE TABLE IF NOT EXISTS `feedback` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `name` VARCHAR(150),
  `feedback` TEXT
);
