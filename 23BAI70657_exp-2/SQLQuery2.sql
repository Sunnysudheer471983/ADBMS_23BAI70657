CREATE DATABASE Hiii
USE Hiii
CREATE TABLE Employee( Emp_ID INT IDENTITY(101,2), Emp_Name VARCHAR)
SELECT *FROM Employee
INSERT INTO Employee( Emp_Name) Values('A')
INSERT INTO Employee( Emp_Name) Values('B')
INSERT INTO Employee( Emp_Name) Values('C')
INSERT INTO Employee( Emp_Name) Values('D')
DROP TABLE Employee

CREATE TABLE Author( Author_ID INT PRIMARY KEY , Author_Name VARCHAR(MAX),Country VARCHAR(MAX))
CREATE TABLE Book( Book_ID INT PRIMARY KEY , Book_Title VARCHAR(MAX),AuthorID INT FOREIGN KEY (AuthorID) REFERENCES Author(Author_ID))
INSERT INTO Author( Author_ID, Author_Name,Country) Values(101,'SAI','India')
INSERT INTO Book( Book_ID,Book_Title,AuthorID) Values(1,'A','101')
INSERT INTO Author( Author_ID, Author_Name,Country) Values(102,'Anil','AFG'),(103,'Ram','OK');
INSERT INTO Book( Book_ID,Book_Title,AuthorID) Values(2,'B','102'),(3,'C','103');
SELECT *FROM Author
SELECT *FROM Book

INSERT INTO Author( Author_ID, Author_Name,Country) Values(104,'Sunny','SA')

SELECT B.Book_Title,
       A.Author_Name,
       A.Country
FROM Book AS B
INNER JOIN
Author AS A
ON
B.AuthorID = A.Author_ID

