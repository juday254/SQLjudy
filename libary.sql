CREATE DATABASE library_db;
USE library_db;

CREATE TABLE librarians (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author VARCHAR(100),
    isbn VARCHAR(20) UNIQUE,
    librarian_id INT,
    FOREIGN KEY (librarian_id)
        REFERENCES librarians(id)
);

CREATE TABLE members (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    join_date DATE,
    status VARCHAR(20)
);

CREATE TABLE borrowings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    book_id INT,
    borrow_date DATE,
    return_date DATE,
    status VARCHAR(20),

    FOREIGN KEY (member_id)
        REFERENCES members(id),

    FOREIGN KEY (book_id)
        REFERENCES books(id)
);

CREATE TABLE fines (
    id INT AUTO_INCREMENT PRIMARY KEY,
    borrowing_id INT,
    amount DECIMAL(10,2),
    fine_date DATE,

    FOREIGN KEY (borrowing_id)
        REFERENCES borrowings(id)
);
INSERT INTO librarians (name, email, hire_date)
VALUES
('Sarah Wanjiku', 'sarah@library.com', '2023-01-15'),
('John Kiptoo', 'john@library.com', '2022-08-10'),
('Mary Atieno', 'mary@library.com', '2021-06-15'),
('Peter Mwangi', 'peter@library.com', '2020-11-20'),
('Lydia Chebet', 'lydia@library.com', '2024-01-08');

INSERT INTO books (title, author, isbn, librarian_id)
VALUES
('Database Systems', 'Thomas Connolly', '9781234567890', 1),
('Python Basics', 'Eric Matthes', '9781234567891', 1),
('Web Development', 'Jon Duckett', '9781234567892', 2),
('Java Programming', 'Herbert Schildt', '9781234567893', 1),
('Computer Networks', 'Andrew Tanenbaum', '9781234567894', 2),
('Operating Systems', 'Abraham Silberschatz', '9781234567895', 2),
('Cyber Security Basics', 'William Stallings', '9781234567896', 1),
('Artificial Intelligence', 'Stuart Russell', '9781234567897', 2),
('Data Structures', 'Mark Allen Weiss', '9781234567898', 1),
('Algorithms', 'Robert Sedgewick', '9781234567899', 1),
('Machine Learning', 'Tom Mitchell', '9781234567900', 2),
('Cloud Computing', 'Rajkumar Buyya', '9781234567901', 1),
('Software Engineering', 'Ian Sommerville', '9781234567902', 2);

INSERT INTO members (name, email, join_date, status)
VALUES
('Judy', 'judy@gmail.com', '2025-01-10', 'Active'),
('Imani', 'imani@gmail.com', '2025-02-15', 'Active'),
('Brian', 'brian@gmail.com', '2025-03-01', 'Inactive'),
('Alice Njeri', 'alice@gmail.com', '2025-03-05', 'Active'),
('Kevin Otieno', 'kevin@gmail.com', '2025-03-10', 'Active'),
('Faith Chebet', 'faith@gmail.com', '2025-03-12', 'Active'),
('Mark Kiptoo', 'mark@gmail.com', '2025-03-15', 'Inactive'),
('Grace Wambui', 'grace@gmail.com', '2025-03-18', 'Active'),
('Dennis Mwangi', 'dennis@gmail.com', '2025-03-20', 'Active'),
('Mercy Akinyi', 'mercy@gmail.com', '2025-03-22', 'Inactive'),
('Samuel Koech', 'samuel@gmail.com', '2025-03-25', 'Active'),
('Brenda Jepkosgei', 'brenda@gmail.com', '2025-03-28', 'Active'),
('Victor Omondi', 'victor@gmail.com', '2025-04-01', 'Active');

INSERT INTO borrowings
(member_id, book_id, borrow_date, return_date, status)
VALUES
(1, 1, '2025-05-01', '2025-05-10', 'Returned'),
(1, 2, '2025-05-15', NULL, 'Borrowed'),
(2, 3, '2025-05-12', '2025-05-20', 'Returned'),
(7,7,'2025-05-01','2025-05-09','Returned'),
(8,8,'2025-05-03',NULL,'Borrowed'),
(9,9,'2025-05-04','2025-05-12','Returned'),
(10,10,'2025-05-05',NULL,'Borrowed'),
(11,11,'2025-05-07','2025-05-15','Returned'),
(12,12,'2025-05-08',NULL,'Borrowed'),
(13,13,'2025-05-10','2025-05-18','Returned'),
(14,14,'2025-05-11',NULL,'Borrowed'),
(15,15,'2025-05-13','2025-05-20','Returned'),
(16,16,'2025-05-14',NULL,'Borrowed');

INSERT INTO fines
(borrowing_id, amount, fine_date)
VALUES
(1, 100.00, '2025-05-11'),
(3, 50.00, '2025-05-21'),
(27, 150.00, '2025-05-10'),
(29, 200.00, '2025-05-13'),
(31, 100.00, '2025-05-16'),
(33, 250.00, '2025-05-19'),
(35, 175.00, '2025-05-21');

SELECT * FROM members;
SELECT * FROM borrowings;

SELECT *
FROM books
WHERE librarian_id = 1;

SELECT COUNT(*) AS TotalMembers
FROM members;

SELECT *
FROM fines
WHERE amount > 100;

SELECT
members.name,
books.title
FROM borrowings
JOIN members
ON borrowings.member_id = members.id
JOIN books
ON borrowings.book_id = books.id;

SELECT
    members.name AS Member,
    books.title AS Book,
    fines.amount AS Fine_Amount,
    fines.fine_date
FROM fines
JOIN borrowings
    ON fines.borrowing_id = borrowings.id
JOIN members
    ON borrowings.member_id = members.id
JOIN books
    ON borrowings.book_id = books.id;

SELECT
    members.name,
    COUNT(*) AS BooksBorrowed
FROM borrowings
JOIN members
    ON borrowings.member_id = members.id
GROUP BY members.name
ORDER BY BooksBorrowed DESC;

SELECT
    members.name AS Member,
    books.title AS Book,
    librarians.name AS Librarian,
    borrowings.status,
    fines.amount
FROM borrowings
JOIN members
    ON borrowings.member_id = members.id
JOIN books
    ON borrowings.book_id = books.id
JOIN librarians
    ON books.librarian_id = librarians.id
LEFT JOIN fines
    ON borrowings.id = fines.borrowing_id;
    
