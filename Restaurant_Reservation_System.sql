CREATE DATABASE RestaurantDB;
USE RestaurantDB;

CREATE TABLE Customer(
	Customer_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Phone VARCHAR(15) NOT NULL,
    Email VARCHAR(255),
    Preffered_Contact_Method ENUM('Phone', 'Email')
);

INSERT INTO Customer 
(Name, Phone, Email, Preffered_Contact_Method) 
VALUES
('John Doe', '1234567890', 'john@example.com', 'Email'),
('Jane Smith', '2345678901', 'jane@example.com', 'Phone'),
('Alice Johnson', '3456789012', 'alice@example.com', 'Email'),
('Bob Brown', '4567890123', 'bob@example.com', 'Phone'),
('Charlie Davis', '5678901234', 'charlie@example.com', 'Email');

CREATE TABLE Tables(
	Table_ID INT AUTO_INCREMENT PRIMARY KEY,
    Table_Number INT NOT NULL,
    Seats INT NOT NULL
);

INSERT INTO Tables 
(Table_Number, Seats) 
VALUES
(1, 2),
(2, 4),
(3, 4),
(4, 6),
(5, 8),
(6, 10);

CREATE TABLE Reservation(
	Reservation_ID INT AUTO_INCREMENT PRIMARY KEY,
    Customer_ID INT,
    Table_ID INT,
    Reservation_Date DATE NOT NULL,
    Reservation_Time TIME NOT NULL,
    Number_Of_People INT NOT NULL,
    Status ENUM('Confirmed', 'Pending', 'Cancelled') DEFAULT 'Pending',
    FOREIGN KEY(Customer_ID) REFERENCES Customer(Customer_ID),
    FOREIGN KEY(Table_ID) REFERENCES Tables(Table_ID)
);

INSERT INTO Reservation 
(Customer_ID, Table_ID, Reservation_Date, Reservation_Time, Number_Of_People, Status) 
VALUES
(1, 2, '2024-08-01', '19:00:00', 4, 'Confirmed'),
(2, 1, '2024-08-01', '20:00:00', 2, 'Pending'),
(3, 3, '2024-08-02', '18:00:00', 4, 'Confirmed'),
(4, 4, '2024-08-02', '19:30:00', 6, 'Cancelled'),
(5, 5, '2024-08-03', '21:00:00', 8, 'Pending');

CREATE TABLE Staff(
	Staff_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255),
    Role ENUM('Waiter', 'Manager', 'Chef'),
    Phone VARCHAR(15),
    Email VARCHAR(255)
);

INSERT INTO Staff (Name, Role, Phone, Email) VALUES
('Eve White', 'Waiter', '6789012345', 'eve@example.com'),
('Frank Green', 'Manager', '7890123456', 'frank@example.com'),
('Grace Black', 'Chef', '8901234567', 'grace@example.com'),
('Henry Red', 'Waiter', '9012345678', 'henry@example.com'),
('Ivy Blue', 'Chef', '0123456789', 'ivy@example.com');

CREATE TABLE Staff_Shifts(
	Shift_ID INT AUTO_INCREMENT PRIMARY KEY,
    Staff_ID INT,
    Shift_Date DATE,
    Shift_Start_Time TIME,
    Shift_End_Time TIME,
    FOREIGN KEY(Staff_ID) REFERENCES Staff(Staff_ID)
);

INSERT INTO Staff_Shifts 
(Staff_ID, Shift_Date, Shift_Start_Time, Shift_End_Time) 
VALUES
(1, '2024-08-01', '08:00:00', '16:00:00'),
(2, '2024-08-01', '09:00:00', '17:00:00'),
(3, '2024-08-01', '10:00:00', '18:00:00'),
(4, '2024-08-01', '12:00:00', '20:00:00'),
(5, '2024-08-01', '14:00:00', '22:00:00');

-- List of All Customers
SELECT * FROM customer;

-- List of All Tables and Their Seating Capacity
SELECT * FROM Tables;

-- List of All Reservations
SELECT * FROM Reservation;

-- List of all staff member names and roles
SELECT * FROM Staff;

-- List of all staff's shift
SELECT * FROM Staff_Shifts;

-- Customers with Most Reservations
SELECT c.Name, COUNT(r.Reservation_ID) AS Total_Reservations
FROM Customer c
JOIN Reservation r ON c.Customer_ID = r.Customer_ID
GROUP BY c.Name
ORDER BY Total_Reservations DESC;

-- Preferred Contact Method Distribution
SELECT Preffered_Contact_Method, COUNT(*) AS Number_Of_Customers
FROM Customer
GROUP BY Preffered_Contact_Method;

-- Number of Reservations by Status
SELECT Status, COUNT(*) AS Total_Reservations
FROM Reservation
GROUP BY Status;

-- Most Reserved Tables
SELECT t.Table_Number, COUNT(r.Reservation_ID) AS Total_Reservations
FROM Tables t
JOIN Reservation r ON t.Table_ID = r.Table_ID
GROUP BY t.Table_Number
ORDER BY Total_Reservations DESC;

-- Reservations on a Specific Date
SELECT *
FROM Reservation
WHERE Reservation_Date = '2024-08-01';


-- Staff Shift Count
SELECT s.Name, COUNT(ss.Shift_ID) AS Total_Shifts
FROM Staff s
JOIN Staff_Shifts ss ON s.Staff_ID = ss.Staff_ID
GROUP BY s.Name
ORDER BY Total_Shifts DESC;

-- Staff Roles Distribution
SELECT Role, COUNT(*) AS Number_Of_Staff
FROM Staff
GROUP BY Role;

-- Busy Hours for Reservations
SELECT HOUR(Reservation_Time) AS Hour, COUNT(*) AS Total_Reservations
FROM Reservation
GROUP BY HOUR(Reservation_Time)
ORDER BY Total_Reservations DESC;

-- Average Number of People per Reservation
SELECT 
AVG(Number_Of_People) 
AS Average_People_Per_Reservation
FROM 
Reservation;