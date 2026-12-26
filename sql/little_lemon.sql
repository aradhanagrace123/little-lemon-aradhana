-- Little Lemon Database project
-- MySQL 8.0+
CREATE DATABASE IF NOT EXISTS little_lemon;
USE little_lemon;

CREATE TABLE IF NOT EXISTS Customers (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(150) UNIQUE
);

CREATE TABLE IF NOT EXISTS Bookings (
    BookingID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    BookingDate DATE NOT NULL,
    TableNumber INT NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- This table supports GetMaxQuantity(). It is separate from the supplied
-- LittleLemon_data.xlsx Orders worksheet used for Tableau.
CREATE TABLE IF NOT EXISTS OrderSummary (
    OrderID INT PRIMARY KEY,
    Quantity INT NOT NULL
);

DELIMITER //

DROP PROCEDURE IF EXISTS GetMaxQuantity//
CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT COALESCE(MAX(Quantity), 0) AS MaxQuantity
    FROM OrderSummary;
END//

DROP PROCEDURE IF EXISTS ManageBooking//
CREATE PROCEDURE ManageBooking(IN p_booking_id INT)
BEGIN
    IF EXISTS (SELECT 1 FROM Bookings WHERE BookingID = p_booking_id) THEN
        SELECT 'Booking exists.' AS BookingStatus;
    ELSE
        SELECT 'Booking does not exist.' AS BookingStatus;
    END IF;
END//

DROP PROCEDURE IF EXISTS UpdateBooking//
CREATE PROCEDURE UpdateBooking(
    IN p_booking_id INT,
    IN p_booking_date DATE
)
BEGIN
    IF EXISTS (SELECT 1 FROM Bookings WHERE BookingID = p_booking_id) THEN
        UPDATE Bookings
        SET BookingDate = p_booking_date
        WHERE BookingID = p_booking_id;
        SELECT 'Booking updated successfully.' AS BookingStatus;
    ELSE
        SELECT 'Booking ID not found.' AS BookingStatus;
    END IF;
END//

DROP PROCEDURE IF EXISTS AddBooking//
CREATE PROCEDURE AddBooking(
    IN p_booking_id INT,
    IN p_customer_id INT,
    IN p_booking_date DATE,
    IN p_table_number INT
)
BEGIN
    DECLARE v_customer_exists INT DEFAULT 0;

    SELECT COUNT(*) INTO v_customer_exists
    FROM Customers
    WHERE CustomerID = p_customer_id;

    IF v_customer_exists = 0 THEN
        SELECT 'Customer ID not found. Booking was not added.' AS BookingStatus;
    ELSEIF EXISTS (SELECT 1 FROM Bookings WHERE BookingID = p_booking_id) THEN
        SELECT 'Booking ID already exists.' AS BookingStatus;
    ELSE
        INSERT INTO Bookings (BookingID, CustomerID, BookingDate, TableNumber)
        VALUES (p_booking_id, p_customer_id, p_booking_date, p_table_number);
        SELECT 'Booking added successfully.' AS BookingStatus;
    END IF;
END//

DROP PROCEDURE IF EXISTS CancelBooking//
CREATE PROCEDURE CancelBooking(IN p_booking_id INT)
BEGIN
    IF EXISTS (SELECT 1 FROM Bookings WHERE BookingID = p_booking_id) THEN
        DELETE FROM Bookings WHERE BookingID = p_booking_id;
        SELECT 'Booking cancelled successfully.' AS BookingStatus;
    ELSE
        SELECT 'Booking ID not found.' AS BookingStatus;
    END IF;
END//
DELIMITER ;

-- Optional starter records for testing. Run once on a fresh database.
INSERT IGNORE INTO Customers (CustomerID, FullName, Email) VALUES
(1, 'Ava Smith', 'ava@example.com'),
(2, 'Noah Brown', 'noah@example.com');

INSERT IGNORE INTO OrderSummary (OrderID, Quantity) VALUES
(101, 2), (102, 5), (103, 3);

-- Procedure tests (run individually):
-- CALL GetMaxQuantity();
-- CALL ManageBooking(1);
-- CALL AddBooking(201, 1, '2026-12-30', 5);
-- CALL UpdateBooking(201, '2027-01-02');
-- CALL CancelBooking(201);
