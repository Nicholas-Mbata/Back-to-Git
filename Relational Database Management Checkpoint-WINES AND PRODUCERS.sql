#Creating the WINE database
CREATE DATABASE Wines;
#Selecting the WINE database
USE Wines;
#Creating the Wine_Table
CREATE TABLE WineTable(  
    NumW INT PRIMARY KEY,
    Category VARCHAR(50) NOT NULL,
    Year INT NOT NULL,
    Degree FLOAT NOT NULL
);
#Creating the Producer_Table
CREATE TABLE ProducerTable(
    NumP INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Region VARCHAR(50) NOT NULL
);
#Creating the Harvest table with foreign keys
CREATE TABLE Harvest (
    NumW INT,
    NumP INT,
    Quantity FLOAT NOT NULL,
    FOREIGN KEY (NumW) REFERENCES WineTable(NumW),
    FOREIGN KEY (NumP) REFERENCES ProducerTable(NumP)
);

-- Query to display the content of the Harvest table (which should be empty at this point)
SELECT * FROM Harvest;
SELECT *FROM WineTable;
SELECT*FROM ProducerTable;
insert into WineTable (NumW,Category,Year,Degree) VALUES 
(1, 'Red', 2018, 12.5),
(2, 'White', 2019, 11.0),
(3, 'Red', 2020, 13.0),
(4, 'White', 2021, 10.5),
(5, 'Rose', 2022, 11.5),
(6, 'Sparkling', 2021, 12.0),
(7, 'Red', 2022, 14.0),
(8, 'White', 2020, 13.5),
(9, 'Rose', 2019, 12.2),
(10, 'Sparkling', 2020, 12.3),
(11, 'Red', 2017, 12.8),
(12, 'Sparkling', 2021, 13.5);

INSERT INTO ProducerTable(NumP,FirstName,LastName,Region) VALUES
(1, 'Ali', 'Ben Amor', 'Sousse'),
(2, 'Mohamed', 'Trabelsi', 'Tunis'),
(3, 'Fatma', 'Mhamdi', 'Sfax'),
(4, 'Karim', 'Gharbi', 'Monastir'),
(5, 'Latifa', 'Bouzid', 'Sousse'),
(6, 'Hedi', 'Bouhlel', 'Tunis'),
(7, 'Samiya', 'Jaziri', 'Sfax'),
(8, 'Amine', 'Jedidi', 'Monastir'),
(9, 'Rania', 'Meherzi', 'Sousse'),
(10, 'Ahmed', 'Saidi', 'Tunis'),
(11, 'Imen', 'Nasri', 'Sfax'),
(12, 'Chaker', 'Marzouki', 'Monastir');

INSERT INTO Harvest (NumW, NumP, Quantity) VALUES
(1, 1, 150.0),
(2, 2, 200.0),
(3, 3, 180.0),
(4, 4, 220.0),
(5, 5, 250.0),
(6, 6, 210.0),
(7, 7, 320.0),  
(8, 8, 190.0),
(9, 9, 160.0),
(10, 10, 230.0),
(11, 11, 170.0),
(12, 12, 280.0);
SELECT * FROM Harvest;
SELECT *FROM WineTable;
SELECT*FROM ProducerTable;
select FirstName,LastName from ProducerTable;
select FirstName,LastName,Region from ProducerTable WHERE Region="Sousse";
select sum(Quantity) AS "TOTAL WINE PRODUCED FOR WINE NUMBER 12" from Harvest where NumW=12;


SELECT w.Category, SUM(h.Quantity) AS TotalQuantity
FROM WineTable w
JOIN Harvest h ON w.NumW = h.NumW
GROUP BY w.Category;

SELECT p.FirstName, p.LastName, p.Region, h.Quantity
FROM ProducerTable p
JOIN Harvest h ON p.NumP = h.NumP
JOIN WineTable w ON h.NumW = w.NumW
WHERE p.Region = 'Sousse' AND h.Quantity > 300;


SELECT w.NumW, w.Degree
FROM WineTable w
JOIN Harvest h ON w.NumW = h.NumW
JOIN ProducerTable p ON h.NumP = p.NumP
WHERE p.FirstName = 'Ali' AND p.LastName = 'Ben Amor' AND w.Degree > 12;


SELECT p.FirstName, p.LastName, SUM(h.Quantity) AS TotalQuantity
FROM ProducerTable p
JOIN Harvest h ON p.NumP = h.NumP
GROUP BY p.NumP
ORDER BY TotalQuantity DESC
LIMIT 1;

SELECT AVG(Degree) AS "AVERAGE DEGREE OF WINE PRODUCED" from WineTable;

SELECT AVG(w.Degree) AS AverageDegree
FROM WineTable w
JOIN Harvest h ON w.NumW = h.NumW;

SELECT w.NumW, w.Category, w.Year, w.Degree
FROM WineTable w
ORDER BY w.Year ASC
LIMIT 1;

SELECT p.FirstName, p.LastName, SUM(h.Quantity) AS TotalQuantity
FROM ProducerTable p
JOIN Harvest h ON p.NumP = h.NumP
GROUP BY p.NumP;


SELECT w.NumW, w.Category, w.Year, w.Degree, p.FirstName, p.LastName, p.Region
FROM WineTable w
JOIN Harvest h ON w.NumW = h.NumW
JOIN ProducerTable p ON h.NumP = p.NumP;

