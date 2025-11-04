use Hiii
/*
1.Inner Joint ( Common Data/Matching Records)
2.Left Outer Join/Left Join (Left Table Whole Data + Common Data)
3.Right Outer/Right Join (Right Whole Table Data + Common Data)
4.Full Outer Join (L+R+Common)
*/
/*
SYNTAX*/
Select *From Employee
Select *from Author
Select *from Book

Select A.*,B.*
From Author AS A
INNER JOIN
Book AS B
ON
A.Author_ID=B.AuthorID

Select A.*,B.*
From Author AS A
RIGHT OUTER JOIN
Book AS B
ON
A.Author_ID=B.AuthorID

Select A.*,B.*
From Author AS A
LEFT OUTER JOIN
Book AS B
ON
A.Author_ID=B.AuthorID

Select A.*,B.*
From Author AS A
FULL OUTER JOIN
Book AS B
ON
A.Author_ID=B.AuthorID

Drop Table Employee

CREATE TABLE Employee
( EMP_ID INT PRIMARY KEY, 
  EMP_Name VARCHAR(50),
  Dept VARCHAR(50),
  Manager_ID INT,
  
)
INSERT INTO Employee(EMP_ID, EMP_Name, Dept, Manager_ID) VALUES
(101, 'Suresh Gupta', 'Management', NULL),
(102, 'Priya Sharma', 'HR', 101),
(103, 'Amit Patel', 'Tech', 101),
(104, 'Riya Singh', 'HR', 102),
(105, 'Vikram Kumar', 'Tech', 103),
(106, 'Neha Desai', 'Tech', 103);
Select *FROM Employee
Alter Table Employee
ADD CONSTRAINT FK_EMP FOREIGN KEY (Manager_ID) REFERENCES Employee(EMP_ID)

CREATE TABLE Year_tbl (
    ID INT,
    YEAR INT,
    NPV INT
);
CREATE TABLE Queries (
    ID INT,
    YEAR INT
);

-- Insert data into Year_tbl
INSERT INTO Year_tbl (ID, YEAR, NPV)
VALUES
(1, 2018, 100),
(7, 2020, 30),
(13, 2019, 40),
(1, 2019, 113),
(2, 2008, 121),
(3, 2009, 12),
(11, 2020, 99),
(7, 2019, 0);

-- Insert data into Queries
INSERT INTO Queries (ID, YEAR)
VALUES
(1, 2019),
(2, 2008),
(3, 2009),
(7, 2018),
(7, 2019),
(7, 2020),
(13, 2019);

SELECT *FROM Queries
SELECT *FROM Year_tbl

SELECT Q.ID,Q.YEAR,ISNULL(Y.NPV,0)
FROM Queries AS Q
LEFT OUTER JOIN
Year_tbl AS Y
ON 
Q.ID=Y.ID
AND 
Q.YEAR=Y.YEAR

SELECT Q.ID,Q.YEAR,ISNULL(Y.NPV,0)
FROM Queries AS Q
LEFT OUTER JOIN
Year_tbl AS Y
ON 
Q.ID=Y.ID
AND 
Q.YEAR=Y.YEAR
WHERE Y.NPV >98;