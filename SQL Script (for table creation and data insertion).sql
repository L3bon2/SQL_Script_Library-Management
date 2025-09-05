DROP TABLE IF EXISTS BOOK_LOAN;
DROP TABLE IF EXISTS BOOK;
DROP TABLE IF EXISTS LIBRARY_MEMBERS;
DROP TABLE IF EXISTS AUTHOR;

CREATE TABLE AUTHOR (
  ID INT PRIMARY KEY,
  FIRST_NAME VARCHAR(50),
  LAST_NAME VARCHAR(50)
);

CREATE TABLE BOOK (
  ID INT PRIMARY KEY,
  TITLE VARCHAR(100),
  AUTHOR_ID INT,
  PUBLICATION_DATE INT,
  FOREIGN KEY (AUTHOR_ID) REFERENCES AUTHOR(ID)
);

CREATE TABLE LIBRARY_MEMBERS (
  ID INT PRIMARY KEY,
  FIRST_NAME VARCHAR(50),
  LAST_NAME VARCHAR(50),
  EMAIL VARCHAR(50),
  PHONE_NUMBER BIGINT,
  ADDRESS VARCHAR(100),
  DEPARTMENT VARCHAR(50),
  BORROWED_BOOKS INT
);

CREATE TABLE BOOK_LOAN (
  ID INT PRIMARY KEY,
  BOOK_ID INT,
  BORROWER_ID INT,
  CHECKOUT_DATE DATE,
  DUE_DATE DATE,
  RETURN_DATE DATE,
  FOREIGN KEY (BOOK_ID) REFERENCES BOOK(ID),
  FOREIGN KEY (BORROWER_ID) REFERENCES LIBRARY_MEMBERS(ID)
);


INSERT INTO AUTHOR (ID, FIRST_NAME, LAST_NAME) VALUES
(1234, 'George', 'Orwell'),
(2351, 'Jane', 'Austen'),
(3478, 'J.K.', 'Rowling'),
(4590, 'Mark', 'Twain'),
(5012, 'Haruki', 'Murakami'),
(6134, 'Leo', 'Tolstoy'),
(7245, 'Chinua', 'Achebe'),
(8367, 'Agatha', 'Christie'),
(9482, 'Fyodor', 'Dostoevsky'),
(1093, 'Gabriel', 'Garcia Marquez');

INSERT INTO BOOK (ID, TITLE, AUTHOR_ID, PUBLICATION_DATE) VALUES
(2045, '1984', 1234, 1949),
(3067, 'Animal Farm', 1234, 1945),
(4123, 'Pride and Prejudice', 2351, 1813),
(5876, 'Harry Potter 1', 3478, 1997),
(6902, 'Harry Potter 2', 3478, 1998),
(7431, 'Kafka on the Shore', 5012, 2002),
(8540, 'Things Fall Apart', 7245, 1958),
(9654, 'Murder on the Orient Express', 8367, 1934),
(1098, 'Crime and Punishment', 9482, 1866),
(2210, 'One Hundred Years of Solitude', 1093, 1967);

INSERT INTO LIBRARY_MEMBERS VALUES
(1111, 'Alice', 'Smith', 'alice@lib.com', 1234567890, '123 Maple St', 'History', 4),
(2222, 'Bob', 'Brown', 'bob@lib.com', 2345678901, '456 Oak St', 'Literature', 2),
(3333, 'Charlie', 'Davis', 'charlie@lib.com', 3456789012, '789 Pine St', 'Engineering', 5),
(4444, 'Diana', 'Evans', 'diana@lib.com', 4567890123, '321 Elm St', 'Math', 3),
(5555, 'Ethan', 'Fox', 'ethan@lib.com', 5678901234, '654 Birch St', 'Science', 0),
(6666, 'Fiona', 'Green', 'fiona@lib.com', 6789012345, '987 Cedar St', 'Literature', 2),
(7777, 'George', 'Hill', 'george@lib.com', 7890123456, '147 Palm St', 'Engineering', 4),
(8888, 'Hannah', 'Ivory', 'hannah@lib.com', 8901234567, '258 Willow St', 'Biology', 1),
(9999, 'Ivan', 'Jones', 'ivan@lib.com', 9012345678, '369 Spruce St', 'Math', 2),
(1010, 'Julia', 'King', 'julia@lib.com', 1234509876, '741 Fir St', 'Art', 3);


INSERT INTO BOOK_LOAN VALUES
(3001, 2045, 1111, '2025-04-01', '2025-04-15', '2025-04-12'),
(3002, 3067, 1111, '2025-04-16', '2025-04-30', NULL),
(3003, 4123, 2222, '2025-04-20', '2025-05-04', NULL),
(3004, 5876, 3333, '2025-03-01', '2025-03-15', '2025-03-12'),
(3005, 6902, 3333, '2025-03-20', '2025-04-03', '2025-04-01'),
(3006, 7431, 3333, '2025-04-01', '2025-04-15', NULL),
(3007, 8540, 3333, '2025-04-15', '2025-04-29', NULL),
(3008, 9654, 4444, '2025-04-10', '2025-04-24', '2025-04-22'),
(3009, 1098, 6666, '2025-04-15', '2025-04-29', NULL),
(3010, 2210, 7777, '2025-04-01', '2025-04-15', '2025-04-14');


