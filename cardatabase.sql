CREATE DATABASE CARS;
USE CARS;
CREATE TABLE Cars(ModelID int Primary key,make varchar(50),
model VARCHAR(50),
year_of_Manufacturer INT,
price INT,
mileage INT,
fuel_type Varchar(50),
transmission Varchar(50),
engine_size Float,
horsepower INT,
color Varchar(50));

INSERT INTO CARS (ModelID,make,model,year_of_Manufacturer,price,mileage,fuel_type,transmission,engine_size,horsepower,color)
VALUES 
(1, 'Toyota', 'Camry', 2020, 25000, 25000, 'Gasoline', 'Automatic', 2.5, 203, 'Silver'),
(2, 'Honda', 'Civic', 2019, 20000, 35000, 'Gasoline', 'Automatic', 2.0, 158, 'Blue'),
(3, 'Ford', 'Mustang', 2021, 40000, 10000, 'Gasoline', 'Manual', 5.0, 460, 'Red'),
(4, 'Chevrolet', 'Silverado', 2022, 45000, 5000, 'Gasoline', 'Automatic', 5.3, 355, 'Black'),
(5, 'Nissan', 'Altima', 2018, 18000, 50000, 'Gasoline', 'Automatic', 2.5, 179, 'Gray'),
(6, 'BMW', '3 Series', 2020, 35000, 20000, 'Gasoline', 'Automatic', 2.0, 255, 'White'),
(7, 'Mercedes-Benz', 'C-Class', 2021, 40000, 15000, 'Gasoline', 'Automatic', 2.0, 255, 'Silver'),
(8, 'Audi', 'A4', 2019, 30000, 30000, 'Gasoline', 'Automatic', 2.0, 252, 'Black'),
(9, 'Hyundai', 'Elantra', 2022, 22000, 8000, 'Gasoline', 'Automatic', 2.0, 147, 'Blue'),
(10, 'Kia', 'Optima', 2020, 20000, 28000, 'Gasoline', 'Automatic', 2.4, 185, 'Gray'),
(11, 'Toyota', 'RAV4', 2021, 28000, 12000, 'Gasoline', 'Automatic', 2.5, 203, 'Green'),
(12, 'Honda', 'CR-V', 2019, 25000, 38000, 'Gasoline', 'Automatic', 2.4, 184, 'Silver'),
(13, 'Ford', 'F-150', 2022, 50000, 3000, 'Gasoline', 'Automatic', 5.0, 400, 'White'),
(14, 'Chevrolet', 'Tahoe', 2020, 48000, 18000, 'Gasoline', 'Automatic', 5.3, 355, 'Black'),
(15, 'Nissan', 'Rogue', 2018, 20000, 45000, 'Gasoline', 'Automatic', 2.5, 170, 'Gray'),
(16, 'BMW', 'X5', 2021, 60000, 7000, 'Gasoline', 'Automatic', 3.0, 335, 'Blue'),
(17, 'Mercedes-Benz', 'GLC-Class', 2020, 55000, 12000, 'Gasoline', 'Automatic', 2.0, 255, 'White'),
(18, 'Audi', 'Q5', 2019, 45000, 25000, 'Gasoline', 'Automatic', 2.0, 252, 'Silver'),
(19, 'Hyundai', 'Tucson', 2022, 25000, 10000, 'Gasoline', 'Automatic', 2.5, 187, 'Red'),
(20, 'Kia', 'Sportage', 2020, 22000, 32000, 'Gasoline', 'Automatic', 2.4, 181, 'Gray'),
(21, 'Tesla', 'Model 3', 2023, 45000, 2000, 'Electric', 'Automatic', 2.5, 187, 'Red'),
(22, 'Tesla', 'Model Y', 2022, 55000, 5000, 'Electric', 'Automatic', 2.5, 187, 'Red'),
(23, 'Ford', 'Mach-E', 2022, 48000, 8000, 'Electric', 'Automatic', 2.5, 187, 'Red'),
(24, 'Volkswagen', 'ID.4', 2021, 40000, 15000, 'Electric', 'Automatic', 2.5, 187, 'Red');

select*from CARS;

CREATE TABLE CAR_DETAILS (
    DetailID INT PRIMARY KEY AUTO_INCREMENT,ModelID INT,
    drivetrain VARCHAR(50),
    seating_capacity INT,
    fuel_economy FLOAT,
    torque INT,
    safety_rating FLOAT,
    warranty VARCHAR(50),
    CarIDs int,FOREIGN KEY(ModelID) References CARS(ModelID)
    );
    
    Select*from CAR_DETAILS;