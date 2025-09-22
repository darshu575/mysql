use darshu;

CREATE TABLE Bike(
    id INT,
    bname VARCHAR(20),
    price INT,
    weigth VARCHAR(10),
    heigth VARCHAR(10),
    quantity INT,
    quality VARCHAR(10),
    color VARCHAR(10),
    launchDate VARCHAR(20),
    discontinueDate VARCHAR(20)
);



-- Rename column
ALTER TABLE Bike RENAME COLUMN id TO bikeId;
ALTER TABLE Bike RENAME COLUMN price TO bikePrice;
ALTER TABLE Bike RENAME COLUMN weigth TO bikeWeigth;
ALTER TABLE Bike RENAME COLUMN color TO bikeColor;
ALTER TABLE Bike RENAME COLUMN quantity TO bikeQuantity;

-- Add columns
ALTER TABLE Bike ADD COLUMN bikeType VARCHAR(20);
ALTER TABLE Bike ADD COLUMN xyz INT;

-- Remove columns
ALTER TABLE Bike DROP COLUMN bikeType;
ALTER TABLE Bike DROP COLUMN xyz;

-- Modify columns
ALTER TABLE Bike MODIFY COLUMN bikePrice DECIMAL;
ALTER TABLE Bike MODIFY COLUMN launchDate DATETIME;
ALTER TABLE Bike MODIFY COLUMN launchDate VARCHAR(20);



INSERT INTO Bike VALUES (1, 'Hero Splendor', 75000, '110kg', '105cm', 25, 'High', 'Black', '2025-01-01', '2028-12-31');
INSERT INTO Bike VALUES (2, 'Honda Shine', 85000, '115kg', '110cm', 20, 'High', 'Red', '2025-02-01', '2029-12-31');
INSERT INTO Bike VALUES (3, 'Bajaj Pulsar', 120000, '140kg', '115cm', 18, 'Premium', 'Blue', '2025-03-01', '2028-06-30');
INSERT INTO Bike VALUES (4, 'TVS Apache', 130000, '135kg', '113cm', 22, 'High', 'White', '2025-01-15', '2030-12-31');
INSERT INTO Bike VALUES (5, 'Royal Enfield', 200000, '190kg', '120cm', 10, 'Premium', 'Black', '2025-04-01', '2032-12-31');
INSERT INTO Bike VALUES (6, 'KTM Duke', 250000, '160kg', '118cm', 12, 'Super', 'Orange', '2025-02-20', '2030-10-20');
INSERT INTO Bike VALUES (7, 'Suzuki Gixxer', 150000, '145kg', '114cm', 14, 'High', 'Blue', '2025-03-10', '2029-12-01');
INSERT INTO Bike VALUES (8, 'Yamaha FZ', 140000, '150kg', '115cm', 16, 'High', 'Green', '2025-01-05', '2028-08-31');
INSERT INTO Bike VALUES (9, 'BMW G310R', 300000, '170kg', '119cm', 8, 'Premium', 'Grey', '2025-01-12', '2035-09-15');
INSERT INTO Bike VALUES (10, 'Kawasaki Ninja', 800000, '180kg', '122cm', 5, 'Super', 'Black', '2025-02-28', '2035-11-25');
INSERT INTO Bike VALUES (11, 'Harley Davidson', 1200000, '220kg', '125cm', 4, 'Super', 'Black', '2025-03-01', '2035-12-31');
INSERT INTO Bike VALUES (12, 'Ducati Panigale', 1800000, '210kg', '124cm', 3, 'Super', 'Red', '2025-02-15', '2034-11-20');
INSERT INTO Bike VALUES (13, 'Honda CBR', 300000, '165kg', '118cm', 6, 'Premium', 'White', '2025-04-10', '2032-09-30');
INSERT INTO Bike VALUES (14, 'Suzuki Hayabusa', 1700000, '230kg', '125cm', 2, 'Super', 'Silver', '2025-01-25', '2035-12-15');
INSERT INTO Bike VALUES (15, 'Hero Passion', 70000, '112kg', '108cm', 30, 'Medium', 'Blue', '2025-02-01', '2029-12-31');
INSERT INTO Bike VALUES (16, 'TVS Jupiter', 90000, '108kg', '106cm', 28, 'High', 'Grey', '2025-03-05', '2030-10-10');
INSERT INTO Bike VALUES (17, 'Yamaha R15', 160000, '142kg', '115cm', 15, 'Premium', 'Blue', '2025-02-28', '2031-11-15');
INSERT INTO Bike VALUES (18, 'Bajaj Avenger', 130000, '150kg', '116cm', 12, 'High', 'Black', '2025-04-12', '2030-09-25');
INSERT INTO Bike VALUES (19, 'Royal Enfield Hunter', 150000, '177kg', '117cm', 10, 'Premium', 'Green', '2025-03-22', '2032-12-20');
INSERT INTO Bike VALUES (20, 'KTM RC390', 300000, '172kg', '119cm', 7, 'Super', 'Orange', '2025-01-18', '2033-09-30');

-- and or
UPDATE Bike SET bname='Shine SP' WHERE bikeId=2 AND bikePrice=85000;
UPDATE Bike SET bikePrice=500000 WHERE bikeId=5 AND bikeWeigth='190kg';
UPDATE Bike SET bname='Apache RTR' WHERE bikeId=4 AND bikePrice=130000;
UPDATE Bike SET bikeWeigth='100kg' WHERE bikeId=1 OR bikePrice=75000;
UPDATE Bike SET bikeColor='Pink' WHERE bikeId=3 OR launchDate='2025-03-01';

-- IN, NOT IN
UPDATE Bike SET bikeQuantity=90 WHERE bikeColor IN('Black','Red');
UPDATE Bike SET bikeQuantity=50 WHERE bikeColor NOT IN('Black','Red');

-- BETWEEN
UPDATE Bike SET bikePrice=999999 WHERE bikeId BETWEEN 1 AND 5;
UPDATE Bike SET bikeWeigth='200kg' WHERE bikeId NOT BETWEEN 1 AND 5;

-- aggregate function

SELECT COUNT(bikeId) AS totalBikes FROM Bike;
SELECT SUM(bikePrice) AS totalBikePrice FROM Bike;
SELECT MIN(bikeWeigth) AS minWeigth FROM Bike;
SELECT MAX(bikePrice) AS maxBikePrice FROM Bike;
SELECT AVG(bikeQuantity) AS avgQuantity FROM Bike;

