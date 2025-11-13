#CREATING THE Database and tables.
CREATE DATABASE WINE;
USE WINE;
Create Table Wine_Table(  
NumW INT PRIMARY KEY,
Category VARCHAR(50) NOT NULL,
Year INT NOT NULL,
Degree FLOAT NOT NULL);
cREATE table Producer_Table(
NumP INT PRIMARY KEY,
FirstName VARCHAR(50) NOT NULL,
LastName VARCHAR(50) NOT NULL,
Region VARCHAR(50) NOT NULL);
CREATE TABLE Harvest (
    NumW INT,
    NumP INT,
    Quantity FLOAT NOT NULL);
    SELECT *FROM Harvest

INSERT INTO Wine_Table(NumW, Category, Year, Degree) 
  VALUES
(1, 'Red', 2020, 11.5),
(2, 'White', 2019, 12.1),
(3, 'Rose', 2021, 11.8),
(4, 'Sparkling', 2022, 10.5),
(5, 'Red', 2021, 12.3),
(6, 'White', 2020, 10.9),
(7, 'Rose', 2022, 11.6),
(8, 'Sparkling', 2018, 12.5),
(9, 'Red', 2017, 13.0),
(10, 'White', 2019, 10.7),
(11, 'Rose', 2021, 11.3),
(12, 'Red', 2022, 14.0);

sELECT*FROM Wine_Table;

INSERT INTO Producer_Table (NumP,FirstName,LastName,Region)
VALUES
(1, 'John', 'Smith', 'Sousse'),
(2, 'Jane', 'Doe', 'Tunis'),
(3, 'Ahmed', 'Ali', 'Sfax'),
(4, 'Fatima', 'Khan', 'Monastir'),
(5, 'Sam', 'Wilson', 'Sousse'),
(6, 'Emily', 'Davis', 'Tunis'),
(7, 'Ali', 'Hassan', 'Sfax'),
(8, 'Sara', 'Brown', 'Monastir'),
(9, 'Noah', 'Jones', 'Sousse'),
(10, 'Liam', 'Taylor', 'Tunis'),
(11, 'Sophia', 'Martin', 'Monastir'),
(12, 'Amelia', 'Moore', 'Sfax');
select*From Producer_Table;
 
 INSERT INTO Harvest (NumW, NumP, Quantity) VALUES
(1, 1, 150.0),
(2, 2, 200.0),
(3, 3, 250.0),
(4, 4, 100.0),
(5, 5, 300.0),
(6, 6, 120.0),
(7, 7, 220.0),
(8, 8, 310.0),
(9, 9, 180.0),
(10, 10, 140.0),
(11, 11, 90.0),
(12, 12, 400.0);
SELECT*FROM Harvest;

#Retrieiving the Producers.

Select*From Producer_Table;

#Retrieve a sorted list of producers by name:
Select FirstName,LastName from Producer_Table;

#Total quantity of wine produced for Wine Number 12;
SELECT SUM(Quantity) AS TotalQuantity FROM Harvest WHERE NumW = 12;
#Total Quantity of Wine produced for each category.

SELECT Wine_Table.Category, SUM(Harvest.Quantity) AS TotalQuantity
FROM Harvest
JOIN Wine_Table ON Harvest.NumW = Wine_Table.NumW
GROUP BY Wine_Table.Category;

#Producers from Sousse harvesting quantities > 300 liters:
SELECT Producer_Table.Region 
FROM Harvest
JOIN Producer_Table ON Harvest.NumP = Producer_Table.NumP
WHERE Producer_Table.Region = 'Sousse' AND Harvest.Quantity > 300;

#Wine numbers with a degree > 12, produced by John Smith:
SELECT Wine_Table.NumW
FROM Harvest
JOIN Wine_Table ON Harvest.NumW = Wine_Table.NumW
WHERE Wine_Table.Degree > 12 AND Harvest.NumP = 2;

# Producer with the highest wine quantity
SELECT Producer_Table.SUM(Harvest.Quantity) AS TotalQuantity
FROM Harvest
JOIN Producer_Table ON Harvest.NumP = Producer.NumP
GROUP BY Producer_Table.NumP
ORDER BY TotalQuantity DESC
LIMIT 1;


#Average Degree of Wine Produced
SELECT AVG(Degree) AS AverageDegree FROM Wine;

#Oldest wine in the database
SELECT * FROM Wine ORDER BY Year ASC LIMIT 1;


#producers with total wine quantities. 
SELECT Producer.*, SUM(Harvest.Quantity) AS TotalQuantity
FROM Harvest
JOIN Producer ON Harvest.NumP = Producer.NumP
GROUP BY Producer.NumP;

#List of wines with producer details:

SELECT Wine.*, Producer.FirstName, Producer.LastName, Producer.Region
FROM Harvest
JOIN Wine ON Harvest.NumW = Wine.NumW
JOIN Producer ON Harvest.NumP = Producer.NumP;



