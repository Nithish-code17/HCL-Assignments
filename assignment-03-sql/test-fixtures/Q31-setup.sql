CREATE TABLE books (
    book_id INT PRIMARY KEY,
    book_title VARCHAR(100),
    category VARCHAR(50),
    available_copies INT,
    shelf_no VARCHAR(10)
);

INSERT INTO books VALUES
(6001, 'Python Basics', 'Programming', 0, 'S101'),
(6002, 'World History', 'History', 3, 'S205'),
(6003, 'SQL Fundamentals', 'Database', 0, 'S102'),
(6004, 'Operating Systems', 'Programming', 0, 'S103'),
(6005, 'Indian Economy', 'Economics', 2, 'S301'),
(6006, 'Database Design', 'Database', 0, 'S104'),
(6007, 'Java Programming', 'Programming', 0, 'S105');
