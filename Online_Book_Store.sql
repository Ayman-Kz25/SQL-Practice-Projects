CREATE DATABASE OnlineBookStore;
USE OnlineBookStore;

-- Stores information about the books available in the store.
CREATE TABLE Books(
	Book_ID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    Author VARCHAR(255) NOT NULL,
    Publisher VARCHAR(255),
    ISBN VARCHAR(20) UNIQUE NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL,
    Publication_Year VARCHAR(5) NOT NULL,
    Genre VARCHAR(100)
);

INSERT INTO Books
(Book_ID, Title, Author, Publisher, ISBN, Price, Stock, Publication_Year, Genre)
VALUES
(1, 'Alice in Wonderland', 'Lewis Carroll', 'Branden Books', '9780582534148', 19.99, 150, 1865, 'Fantasy'),
(2, 'Pride and Prejudice', 'Jane Austen', 'T. Egerton', '9781503290563', 12.99, 170, 1813, 'Classic'),
(3, 'Moby Dick', 'Herman Melville', 'Harper & Brothers', '9781503280786', 15.99, 90, 1851, 'Adventure'),
(4, 'War and Peace', 'Leo Tolstoy', 'The Russian Messenger', '9780199232765', 22.99, 80, 1869, 'Historical'),
(5, 'The Hobbit', 'J.R.R. Tolkien', 'George Allen & Unwin', '9780547928227', 18.99, 160, 1937, 'Fantasy'),
(6, 'Alice Through the Looking Glass', 'Lewis Carroll', 'Macmillan', '9781503250215', 17.99, 120, 1871, 'Fantasy'),
(7, 'Hamlet', 'William Shakespeare', 'Penguin Classics', '9780141015866', 9.99, 100, 1603, 'Drama'),
(8, 'Romeo and Juliet', 'William Shakespeare', 'Penguin Classics', '9780141012261', 9.99, 120, 1597, 'Drama'),
(9, 'Julius Caesar', 'William Shakespeare', 'Penguin Classics', '9780141396538', 9.99, 105, 1599, 'Drama'),
(10, 'King Lear', 'William Shakespeare', 'Oxford University Press', '9780199535828', 11.99, 90, 1606, 'Drama'),
(11, 'The Lord of the Rings', 'J.R.R. Tolkien', 'George Allen & Unwin', '9780544003415', 29.99, 500, 1954, 'Fantasy'),
(12, 'The Da Vinci Code', 'Dan Brown', 'Doubleday', '9780307474278', 14.99, 220, 2003, 'Thriller'),
(13, 'The Chronicles of Narnia: The Lion, the Witch and the Wardrobe', 'C.S. Lewis', 'Geoffrey Bles', '9780064471046', 19.99, 350, 1950, 'Fantasy'),
(14, 'Harry Potter and the Philosopher\'s Stone', 'J.K. Rowling', 'Bloomsbury', '9780747532699', 24.99, 700, 1997, 'Fantasy'),
(15, 'Harry Potter and the Chamber of Secrets', 'J.K. Rowling', 'Bloomsbury', '9780747538493', 24.99, 1000, 1998, 'Fantasy'),
(16, 'Harry Potter and the Prisoner of Azkaban', 'J.K. Rowling', 'Bloomsbury', '9780747542155', 24.99, 1000, 1999, 'Fantasy'),
(17, 'Harry Potter and the Goblet of Fire', 'J.K. Rowling', 'Bloomsbury', '9780747546245', 24.99, 1000, 2000, 'Fantasy'),
(18, 'Harry Potter and the Order of the Phoenix', 'J.K. Rowling', 'Bloomsbury', '9780747551003', 24.99, 1000, 2003, 'Fantasy'),
(19, 'Harry Potter and the Half-Blood Prince', 'J.K. Rowling', 'Bloomsbury', '9780747581086', 24.99, 1000, 2005, 'Fantasy'),
(20, 'Harry Potter and the Deathly Hallows', 'J.K. Rowling', 'Bloomsbury', '9780747591054', 24.99, 1000, 2007, 'Fantasy');

-- Stores user account information.
CREATE TABLE Users(
	User_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Email VARCHAR(255) UNIQUE NOT NULL,
    Password VARCHAR(255) NOT NULL,
    Address TEXT,
    Phone VARCHAR(15),
    User_Role ENUM('Customer', 'Admin') DEFAULT 'Customer'
);

INSERT INTO Users 
(Name, Email, Password, Address, Phone, User_Role) 
VALUES
('Alice Johnson', 'alice.johnson@example.com', 'securePass123', '123 Maple Street, Springfield, IL', '555-1234', 'Customer'),
('Bob Smith', 'bob.smith@example.com', 'strongPassword456', '456 Oak Avenue, Springfield, IL', '555-5678', 'Customer'),
('Carol Williams', 'carol.williams@example.com', 'myPassword789', '789 Pine Road, Springfield, IL', '555-9012', 'Customer'),
('David Brown', 'david.brown@example.com', 'davidPassword001', '101 Elm Street, Springfield, IL', '555-3456', 'Customer'),
('Emma Davis', 'emma.davis@example.com', 'emmaPassword002', '202 Cedar Lane, Springfield, IL', '555-7890', 'Admin'),
('Frank Miller', 'frank.miller@example.com', 'frankPassword003', '303 Birch Boulevard, Springfield, IL', '555-2345', 'Customer'),
('Grace Wilson', 'grace.wilson@example.com', 'gracePassword004', '404 Maple Avenue, Springfield, IL', '555-6789', 'Customer'),
('Henry Moore', 'henry.moore@example.com', 'henryPassword005', '505 Oak Street, Springfield, IL', '555-3456', 'Customer'),
('Isabella Taylor', 'isabella.taylor@example.com', 'bellaPassword006', '606 Pine Boulevard, Springfield, IL', '555-1234', 'Customer'),
('Jack Anderson', 'jack.anderson@example.com', 'jackPassword007', '707 Elm Avenue, Springfield, IL', '555-5678', 'Admin');

-- Tracks orders placed by users.
CREATE TABLE Orders(
	Order_ID INT AUTO_INCREMENT PRIMARY KEY,
    User_ID INT,
    Order_Date DATE NOT NULL,
    Order_Status ENUM('Pending', 'Shipped', 'Delivered', 'Cancelled') DEFAULT 'Pending',
    Total_Amount DECIMAL(10, 2),
    FOREIGN KEY(User_ID) REFERENCES Users(User_ID)
);

INSERT INTO Orders 
(User_ID, Order_Date, Order_Status, Total_Amount) 
VALUES
(1, '2023-01-15', 'Pending', 45.99),
(2, '2023-02-20', 'Shipped', 89.75),
(3, '2023-03-05', 'Delivered', 23.50),
(4, '2023-04-10', 'Cancelled', 120.00),
(5, '2023-05-25', 'Delivered', 67.40),
(6, '2023-06-30', 'Pending', 99.99),
(7, '2023-07-15', 'Shipped', 54.30),
(8, '2023-08-05', 'Delivered', 150.00),
(9, '2023-09-20', 'Pending', 200.00),
(10, '2023-10-25', 'Cancelled', 75.25);

-- Links books to orders, storing which books are part of which orders.
CREATE TABLE Order_Items(
	OrderItem_ID INT AUTO_INCREMENT PRIMARY KEY,
	Order_ID INT,
    Book_ID INT,
    Quantity INT NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID),
    FOREIGN KEY (Book_ID) REFERENCES Books(Book_ID)
);

INSERT INTO Order_Items 
(Order_ID, Book_ID, Quantity, Price) 
VALUES
(1, 1, 2, 15.99),   -- Alice in Wonderland
(1, 5, 1, 20.00),   -- The Hobbit
(2, 2, 3, 12.75),   -- Pride and Prejudice
(2, 3, 1, 25.00),   -- Moby Dick
(3, 10, 1, 30.00),  -- King Lear
(4, 12, 4, 15.00),  -- The Da Vinci Code
(5, 14, 1, 25.00),  -- Harry Potter and the Philosopher's Stone
(6, 6, 2, 10.50),   -- Alice Through the Looking Glass
(7, 13, 1, 18.75),  -- The Chronicles of Narnia
(8, 17, 3, 28.50),  -- Harry Potter and the Goblet of Fire
(9, 8, 2, 22.00),   -- Romeo and Juliet
(10, 4, 1, 40.00);  -- War and Peace

-- Handles payment details for orders.
CREATE TABLE Payments(
	Payment_ID INT AUTO_INCREMENT PRIMARY KEY,
    Order_ID INT,
    Payment_Date DATE NOT NULL,
    Payment_Method ENUM('Credit Card', 'Debit Card', 'PayPal', 'Cash') NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID)
);

INSERT INTO Payments (Order_ID, Payment_Date, Payment_Method, Amount) VALUES
(1, '2023-07-01', 'Credit Card', 31.98),  -- 2x Alice in Wonderland, 1x The Hobbit
(2, '2023-07-02', 'Debit Card', 62.25),   -- 3x Pride and Prejudice, 1x Moby Dick
(3, '2023-07-03', 'PayPal', 30.00),       -- 1x King Lear
(4, '2023-07-04', 'Cash', 60.00),         -- 4x The Da Vinci Code
(5, '2023-07-05', 'Credit Card', 25.00),  -- 1x Harry Potter and the Philosopher's Stone
(6, '2023-07-06', 'Debit Card', 21.00),   -- 2x Alice Through the Looking Glass
(7, '2023-07-07', 'PayPal', 18.75),       -- 1x The Chronicles of Narnia
(8, '2023-07-08', 'Cash', 85.50),         -- 3x Harry Potter and the Goblet of Fire
(9, '2023-07-09', 'Credit Card', 44.00),  -- 2x Romeo and Juliet
(10, '2023-07-10', 'Debit Card', 40.00);  -- 1x War and Peace

-- Allows customers to leave reviews for books.
CREATE TABLE Reviews(
	Review_ID INT AUTO_INCREMENT PRIMARY KEY,
    User_ID INT,
    Book_ID INT,
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    Comment TEXT,
    Review_Date DATE,
    FOREIGN KEY (Book_ID) REFERENCES Books(Book_ID),
    FOREIGN KEY (User_ID) REFERENCES Users(User_ID)
);

INSERT INTO Reviews (User_ID, Book_ID, Rating, Comment, Review_Date) VALUES
(1, 1, 5, 'An enchanting tale that captures the imagination!', '2024-07-01'),  -- Review for Alice in Wonderland
(2, 2, 4, 'A timeless classic with a witty narrative.', '2024-07-02'),         -- Review for Pride and Prejudice
(3, 3, 3, 'A deep dive into the complexities of obsession.', '2024-07-03'),    -- Review for Moby Dick
(4, 4, 5, 'A masterpiece of literature, rich in historical detail.', '2024-07-04'), -- Review for War and Peace
(5, 5, 4, 'A wonderful adventure, great for all ages.', '2024-07-05'),         -- Review for The Hobbit
(6, 6, 5, 'An intriguing and fantastical follow-up to Wonderland.', '2024-07-06'), -- Review for Alice Through the Looking Glass
(7, 7, 4, 'A gripping and intense drama.', '2024-07-07'),                      -- Review for Hamlet
(8, 8, 5, 'A tragic love story that never gets old.', '2024-07-08'),           -- Review for Romeo and Juliet
(9, 9, 4, 'An engaging tale of politics and betrayal.', '2024-07-09'),         -- Review for Julius Caesar
(10, 10, 3, 'A deep and complex tragedy.', '2024-07-10');                      -- Review for King Lear

-- Stores recommended books for users based on their purchase history.
CREATE TABLE Recommendations(
	Recommendation_ID INT AUTO_INCREMENT PRIMARY KEY,
    User_ID INT,
    Book_ID INT,
    Recommended_Date DATE,
    FOREIGN KEY (Book_ID) REFERENCES Books(Book_ID),
    FOREIGN KEY (User_ID) REFERENCES Users(User_ID)
);

INSERT INTO Recommendations (User_ID, Book_ID, Recommended_Date) VALUES
(1, 2, '2024-07-01'),
(2, 4, '2024-07-02'),
(3, 1, '2024-07-03'),
(4, 3, '2024-07-04'),
(5, 5, '2024-07-05');

SELECT * FROM books;


















