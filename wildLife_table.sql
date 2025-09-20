create database wildlife;
use wildlife;
CREATE TABLE Wildlife (
    WildlifeID INT,
    SanctuaryName VARCHAR(50),
    District VARCHAR(30),
    State VARCHAR(30),
    Country VARCHAR(20),
    AreaSqKm BIGINT,
    EstablishedYear INT,
    PinCode VARCHAR(20),
    IsTigerReserve BOOLEAN,
    AdminCenter VARCHAR(30)
);

desc wildlife;



INSERT INTO Wildlife VALUES (1, 'Bandipur National Park', 'Chamarajanagar', 'Karnataka', 'India', 874, 1974, '571126', TRUE, 'Bandipur');
INSERT INTO Wildlife VALUES (2, 'Nagarhole National Park', 'Kodagu', 'Karnataka', 'India', 643, 1988, '571250', TRUE, 'Hunsur');
INSERT INTO Wildlife VALUES (3, 'Bannerghatta National Park', 'Bengaluru Urban', 'Karnataka', 'India', 260, 1971, '560083', FALSE, 'Bannerghatta');
INSERT INTO Wildlife VALUES (4, 'Bhadra Wildlife Sanctuary', 'Chikkamagaluru', 'Karnataka', 'India', 492, 1974, '577115', TRUE, 'Kemmangundi');
INSERT INTO Wildlife VALUES (5, 'Dandeli Wildlife Sanctuary', 'Uttara Kannada', 'Karnataka', 'India', 866, 1956, '581325', FALSE, 'Dandeli');
INSERT INTO Wildlife VALUES (2, 'Anshi National Park', 'udupi', 'Karnataka', 'India', 340, 1987, '581363', TRUE, 'Karwar');
INSERT INTO Wildlife VALUES (7, 'Sharavathi Wildlife Sanctuary', 'Shivamogga', 'Karnataka', 'India', 431, 1972, '577401', FALSE, 'Jog Falls');
INSERT INTO Wildlife VALUES (8, 'Biligiriranga Hills (BR Hills)', 'Chamarajanagar', 'Karnataka', 'India', 540, 1987, '571441', TRUE, 'Biligiriranga');
INSERT INTO Wildlife VALUES (2, 'Someshwara Wildlife Sanctuary', 'Udupi', 'Karnataka', 'India', 88, 1974, '576214', FALSE, 'Hebri');
INSERT INTO Wildlife VALUES (10, 'Pushpagiri Wildlife Sanctuary', 'Kodagu', 'Karnataka', 'India', 102, 1987, '571201', FALSE, 'Somwarpet');
INSERT INTO Wildlife VALUES (11, 'Brahmagiri Wildlife Sanctuary', 'Kodagu', 'Karnataka', 'India', 181, 1974, '571250', FALSE, 'Srimangala');
INSERT INTO Wildlife VALUES (12, 'Mookambika Wildlife Sanctuary', 'chiytradurga', 'Karnataka', 'India', 247, 1974, '576214', FALSE, 'Kollur');
INSERT INTO Wildlife VALUES (13, 'Cauvery Wildlife Sanctuary', 'Mandya', 'Karnataka', 'India', 510, 1987, '571401', FALSE, 'Sathanur');
INSERT INTO Wildlife VALUES (14, 'Melkote Temple Wildlife Sanctuary', 'Mandya', 'Karnataka', 'India', 45, 1974, '571430', FALSE, 'Melkote');
INSERT INTO Wildlife VALUES (15, 'Ranganathittu Bird Sanctuary', 'Mandya', 'Karnataka', 'India', 1, 1940, '571477', FALSE, 'Srirangapatna');
INSERT INTO Wildlife VALUES (16, 'Adichunchanagiri Peacock Sanctuary', 'Mandya', 'Karnataka', 'India', 0, 1981, '571418', FALSE, 'Nagamangala');
INSERT INTO Wildlife VALUES (17, 'Gudavi Bird Sanctuary', 'Shivamogga', 'Karnataka', 'India', 0, 1986, '577203', FALSE, 'Gudavi');
INSERT INTO Wildlife VALUES (18, 'Attiveri Bird Sanctuary', 'Uttara Kannada', 'Karnataka', 'India', 2, 2000, '581126', FALSE, 'Attiveri');
INSERT INTO Wildlife VALUES (19, 'Mandagadde Bird Sanctuary', 'Shivamogga', 'Karnataka', 'India', 0, 1988, '577222', FALSE, 'Mandagadde');
INSERT INTO Wildlife VALUES (20, 'Bankapura Peacock Sanctuary', 'Haveri', 'Karnataka', 'India', 1, 2000, '581202', FALSE, 'Bankapura');


select * from wildlife;



where condition :

SELECT * FROM Wildlife WHERE SanctuaryName = 'Bandipur National Park';
SELECT * FROM Wildlife WHERE State = 'Karnataka';
SELECT * FROM Wildlife WHERE AreaSqKm = 866;
SELECT * FROM Wildlife WHERE AdminCenter = 'Bannerghatta';
SELECT * FROM Wildlife WHERE WildlifeID = 10;



AND condition :
SELECT * FROM Wildlife WHERE WildlifeID = 4 AND SanctuaryName = 'Bhadra Wildlife Sanctuary';
SELECT * FROM Wildlife WHERE District = 'Kodagu' AND IsTigerReserve = TRUE;
SELECT * FROM Wildlife WHERE State = 'Karnataka' AND Country = 'India';
SELECT * FROM Wildlife WHERE State = 'Karnataka' AND district = 'kodagu';
SELECT * FROM Wildlife WHERE WildlifeID = 2 AND state = 'karnataka';




OR condition


SELECT * FROM Wildlife WHERE SanctuaryName = 'Bandipur National Park' OR SanctuaryName = 'Nagarhole National Park';
SELECT * FROM Wildlife WHERE WildlifeID = 15 OR District = 'Mandya';
SELECT * FROM Wildlife WHERE WildlifeID = 2 OR SanctuaryName = 'Biligiriranga Hills (BR Hills)' OR District = 'Uttara Kannada';
SELECT * FROM Wildlife WHERE WildlifeID = 15 OR District = 'kodagu';
SELECT * FROM Wildlife WHERE WildlifeID = 1 OR District = 'mandya';




IN condition:

SELECT * FROM Wildlife WHERE WildlifeID IN (1, 3, 5, 7, 9);
SELECT * FROM Wildlife WHERE District IN ('Kodagu', 'Mandya');
SELECT * FROM Wildlife WHERE SanctuaryName IN ('Bhadra Wildlife Sanctuary', 'Sharavathi Wildlife Sanctuary');
SELECT * FROM Wildlife WHERE IsTigerReserve IN (1);
SELECT * FROM Wildlife WHERE district IN ('kodagu','udupi','mandya');



not In:
SELECT * FROM Wildlife WHERE WildlifeID NOT IN (1, 3, 5, 7, 9);
SELECT * FROM Wildlife WHERE District NOT IN ('Kodagu', 'Mandya');
SELECT * FROM Wildlife WHERE SanctuaryName NOT IN ('Bandipur National Park', 'Nagarhole National Park');
SELECT * FROM Wildlife WHERE IsTigerReserve not  IN (1);
SELECT * FROM Wildlife WHERE district not IN ('kodagu','udupi','mandya');





betweem condition:
SELECT * FROM Wildlife WHERE WildlifeID BETWEEN 5 AND 15;
SELECT * FROM Wildlife WHERE AreaSqKm BETWEEN 100 AND 600;
SELECT * FROM Wildlife WHERE EstablishedYear BETWEEN 1970 AND 1990;
SELECT * FROM Wildlife WHERE district BETWEEN 'a' AND 'g';
SELECT * FROM Wildlife WHERE AreaSqKm BETWEEN 500 AND 800;




not betweem condition


SELECT * FROM Wildlife WHERE WildlifeID NOT BETWEEN 5 AND 15;
SELECT * FROM Wildlife WHERE AreaSqKm NOT BETWEEN 100 AND 600;
SELECT * FROM Wildlife WHERE EstablishedYear NOT BETWEEN 1970 AND 1990;
SELECT * FROM Wildlife WHERE district not BETWEEN 'a' AND 'g';
SELECT * FROM Wildlife WHERE AreaSqKm not  BETWEEN 500 AND 800;



order by ase and dse


SELECT * FROM Wildlife ORDER BY WildlifeID ASC;   -- Ascending
SELECT * FROM Wildlife ORDER BY WildlifeID DESC;  -- Descending
SELECT * FROM Wildlife ORDER BY SanctuaryName ASC;
SELECT * FROM Wildlife ORDER BY AreaSqKm DESC;







