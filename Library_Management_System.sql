CREATE DATABASE Library_Database;
USE Library_Database;
SET SQL_SAFE_UPDATES = 0;

CREATE TABLE Books(
	Book_ID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(255),
    Author VARCHAR(255),
    Publisher VARCHAR(255),
    ISBN VARCHAR(20) UNIQUE, -- International Standard Book Number(ISBN)
    Copies_Available INT,
    Publication_Year VARCHAR(20)
);

-- insert Books to Library
INSERT INTO Books
(Book_ID, Title, Author, Publisher, ISBN, Copies_Available, Publication_Year)
VALUES
(1, 'Alice in Wonderland', 'Lewis Carroll', 'Branden Books', '9780582534148', 150000, '1865'),
(2, 'Pride and Prejudice', 'Jane Austen', 'T. Egerton', '9781503290563', 170000, '1813'),
(3, 'Moby Dick', 'Herman Melville', 'Harper & Brothers', '9781503280786', 90000, '1851'),
(4, 'War and Peace', 'Leo Tolstoy', 'The Russian Messenger', '9780199232765', 80000, '1869'),
(5, 'The Hobbit', 'J.R.R. Tolkien', 'George Allen & Unwin', '9780547928227', 160000, '1937'),
(6, 'Alice Through the Looking Glass', 'Lewis Carroll', 'Macmillan', '9781503250215', 120000, '1871'),
(7, 'Hamlet', 'William Shakespeare', 'Penguin Classics', '9780141015866', 100000, '1603'),
(8, 'Romeo and Juliet', 'William Shakespeare', 'Penguin Classics', '9780141012261', 120000, '1597'),
(9, 'Julius Caesar', 'William Shakespeare', 'Penguin Classics', '9780141396538', 105000, '1599'),
(10, 'King Lear', 'William Shakespeare', 'Oxford University Press', '9780199535828', 90000, '1606'),
(11, 'The Lord of the Rings', 'J.R.R. Tolkien', 'George Allen & Unwin', '9780544003415', 500000, '1954'),
(12, 'The Da Vinci Code', 'Dan Brown', 'Doubleday', '9780307474278', 220000, '2003'),
(13, 'The Chronicles of Narnia: The Lion, the Witch and the Wardrobe', 'C.S. Lewis', 'Geoffrey Bles', '9780064471046', 350000, '1950'),
(14, 'Harry Potter and the Philosopher\'s Stone', 'J.K. Rowling', 'Bloomsbury', '9780747532699', 700000, '1997'),
(15, 'Harry Potter and the Chamber of Secrets', 'J.K. Rowling', 'Bloomsbury', '9780747538493', 1000000, '1998'),
(16, 'Harry Potter and the Prisoner of Azkaban', 'J.K. Rowling', 'Bloomsbury', '9780747542155', 1000000, '1999'),
(17, 'Harry Potter and the Goblet of Fire', 'J.K. Rowling', 'Bloomsbury', '9780747546245', 1000000, '2000'),
(18, 'Harry Potter and the Order of the Phoenix', 'J.K. Rowling', 'Bloomsbury', '9780747551003', 1000000, '2003'),
(19, 'Harry Potter and the Half-Blood Prince', 'J.K. Rowling', 'Bloomsbury', '9780747581086', 1000000, '2005'),
(20, 'Harry Potter and the Deathly Hallows', 'J.K. Rowling', 'Bloomsbury', '9780747591054', 1000000, '2007');

CREATE TABLE User(
	User_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255),
    Email VARCHAR(255) UNIQUE,
    User_Type ENUM('User', 'Faculty'),
    Membership_Date DATE
);

-- User names and Id's
INSERT INTO User (User_ID, Name, Email, User_Type, Membership_Date)
VALUES
(1, 'Alice Smith', 'alice.smith@example.com', 'User', '2023-01-15'),
(2, 'Bob Johnson', 'bob.johnson@example.com', 'Faculty', '2022-09-10'),
(3, 'Charlie Brown', 'charlie.brown@example.com', 'User', '2023-03-25'),
(4, 'Diana Prince', 'diana.prince@example.com', 'Faculty', '2021-12-01'),
(5, 'Evan Davis', 'evan.davis@example.com', 'User', '2023-05-30'),
(6, 'Fiona Apple', 'fiona.apple@example.com', 'User', '2022-07-20'),
(7, 'George Martin', 'george.martin@example.com', 'Faculty', '2020-11-11'),
(8, 'Hannah White', 'hannah.white@example.com', 'User', '2023-02-14'),
(9, 'Irene Adler', 'irene.adler@example.com', 'User', '2023-04-05'),
(10, 'Jack Sparrow', 'jack.sparrow@example.com', 'Faculty', '2022-10-18');

CREATE TABLE Loan(
	Loan_ID INT AUTO_INCREMENT PRIMARY KEY,
    Book_ID INT,
    User_ID INT,
    Issue_Date DATE,
    Due_Date DATE,
    Return_Date DATE,
    FOREIGN KEY(Book_ID) REFERENCES Books(Book_ID),
    FOREIGN KEY(User_ID) REFERENCES User(User_ID)
);

-- Issue and Return Books
INSERT INTO Loan (Loan_ID, Book_ID, User_ID, Issue_Date, Due_Date, Return_Date)
VALUES
(1, 1, 2, '2023-07-01', '2023-07-15', '2023-07-14'),
(2, 3, 1, '2023-06-20', '2023-07-04', '2023-07-02'),
(3, 5, 3, '2023-07-05', '2023-07-19', '2023-07-18'),
(4, 10, 4, '2023-07-10', '2023-07-24', '2023-07-23'),
(5, 14, 6, '2023-07-15', '2023-07-29', '2023-07-28'),
(6, 17, 7, '2023-07-18', '2023-08-01', '2023-07-31'),
(7, 8, 8, '2023-07-20', '2023-08-03', '2023-08-02'),
(8, 12, 9, '2023-07-22', '2023-08-05', '2023-08-04'),
(9, 15, 10, '2023-07-25', '2023-08-08', '2023-08-07'),
(10, 19, 5, '2023-07-27', '2023-08-10', '2023-08-09');

-- Total Number of Books in the Library
SELECT COUNT(*) AS Total_Books
FROM Books;

-- Total Number of Copies of Books
SELECT SUM(Copies_Available) AS Total_Copies
FROM Books;

-- Total Number of Users
SELECT COUNT(*) AS Total_Users
FROM User;

-- Total Number of Loans Issued
SELECT COUNT(*) AS Total_Loans
FROM Loan;

-- Books Loaned by Each User
SELECT U.User_ID, U.Name, COUNT(L.Loan_ID) AS Total_Books_Loan
FROM Loan L
JOIN User U ON L.User_ID = U.User_ID
GROUP BY U.User_ID, U.Name;

-- Most Loaned Books
SELECT Books.Title, COUNT(Loan.Loan_ID) AS Times_Loaned
FROM Loan
JOIN Books ON Loan.Book_ID = Books.Book_ID
GROUP BY Loan.Book_ID, Books.Title
ORDER BY Times_Loaned DESC;

-- Books Currently Loaned Out
SELECT Books.Title, User.Name, Loan.Issue_Date, Loan.Due_Date
FROM Loan
JOIN Books ON Loan.Book_ID = Books.Book_ID
JOIN User ON Loan.User_ID = User.User_ID
WHERE Loan.Return_Date IS NULL;

-- Authors with the Most Books in the Library
SELECT Author, COUNT(*) AS Number_Of_Books
FROM Books
GROUP BY Author
ORDER BY Number_Of_Books DESC;

-- Total Number of Loans
SELECT COUNT(*) AS Total_Loans FROM Loan;

-- Number of Books Loaned by Each User
SELECT User_ID, COUNT(*) AS Total_Books_Loaned
FROM Loan
GROUP BY User_ID;

-- Most Popular Book (by Number of Loans)
SELECT Book_ID, COUNT(*) AS Loan_Count
FROM Loan
GROUP BY Book_ID
ORDER BY Loan_Count DESC
LIMIT 1;

-- Average Loan Duration
SELECT AVG(DATEDIFF(Return_Date, Issue_Date)) AS Average_Loan_Duration
FROM Loan
WHERE Return_Date IS NOT NULL;

-- Users with Overdue Books
SELECT User_ID, COUNT(*) AS Overdue_Count
FROM Loan
WHERE Return_Date > Due_Date
GROUP BY User_ID;

-- Books Not Yet Returned
SELECT Book_ID, COUNT(*) AS Not_Returned_Count
FROM Loan
WHERE Return_Date IS NULL
GROUP BY Book_ID;

-- Loan Frequency by Month
SELECT MONTH(Issue_Date) AS Month, COUNT(*) AS Loans_Count
FROM Loan
GROUP BY MONTH(Issue_Date)
ORDER BY Month;

SELECT * FROM Books;