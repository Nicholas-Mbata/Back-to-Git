CREATE DATABASE Kambi;
Use PProducts;

CREATE TABLE manufacturer (
    producer_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(50) NOT NULL
);

INSERT INTO manufacturer (producer_id, name, location) VALUES
(1, 'Alice Farms', 'Sousse'),
(2, 'Green Fields', 'Tunis'),
(3, 'Olive Grove', 'Sfax'),
(4, 'Desert Dates', 'Sousse'),
(5, 'Blueberry Hills', 'Nabeul'),
(6, 'Sunflower Seeds', 'Beja'),
(7, 'Happy Harvest', 'Tunis'),
(8, 'Golden Wheat', 'Kairouan'),
(9, 'Palm Oasis', 'Tozeur'),
(10, 'Organic Wonders', 'Medenine');

CREATE TABLE Items (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    producer_id INT,
    FOREIGN KEY (producer_id) REFERENCES manufacturer(producer_id) ON DELETE SET NULL
);
INSERT INTO Items (product_id, product_name, producer_id) VALUES
(1, 'Olive Oil', 3),
(2, 'Dates', 4),
(3, 'Citrus', 2),
(4, 'Honey', 1),
(5, 'Almonds', 5),
(6, 'Sunflower Seeds', 6),
(7, 'Wheat Flour', 8),
(8, 'Organic Herbs', 10),
(9, 'Figs', 9),
(10, 'Chickpeas', NULL); -- No assigned producer
select*from manufacturer;

#My Left table is manufacturer. 
select* from manufacturer 
inner join Items on
manufacturer.producer_id=Items.producer_id;


