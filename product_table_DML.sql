use darshu;


create table Product(
id int,
pname varchar(20),
price int,
weigth varchar(10),
heigth varchar(10),
quantity int,
quality varchar(10),
color varchar(10),
sellstartDate varchar(20),
sellendDate varchar(20)
);
alter table product rename column name to pname;

desc product;

-- Add cmd

alter table product add column productType varchar(20);
alter table product add column xyz int;


-- Remove cmd

alter table product drop column productType;
alter table product drop column xyz;


-- rename cmd

alter table product rename column id to productId;
alter table product rename column price to productPrice;
alter table product rename column weigth to productWeigth;
alter table product rename column color to productColor;
alter table product rename column quantity to productQuantity;


-- modify  cmd

alter table product modify column productPrice decimal;
alter table product modify column sellstartDate datetime;
alter table product modify column sellstartDate varchar(20);







INSERT INTO Product VALUES (1, 'Laptop', 55000, '2kg', '2cm', 15, 'High', 'Silver', '2025-01-01', '2025-12-31');
INSERT INTO Product VALUES (2, 'Smartphone', 25000, '180g', '0.8cm', 30, 'High', 'Black', '2025-02-01', '2025-11-30');
INSERT INTO Product VALUES (3, 'Tablet', 18000, '450g', '0.9cm', 20, 'Medium', 'White', '2025-03-01', '2025-10-31');
INSERT INTO Product VALUES (4, 'Headphones', 3000, '250g', '15cm', 50, 'High', 'Blue', '2025-01-15', '2025-09-30');
INSERT INTO Product VALUES (5, 'Smartwatch', 12000, '50g', '1cm', 40, 'High', 'Black', '2025-04-01', '2025-12-15');
INSERT INTO Product VALUES (6, 'Camera', 45000, '1.5kg', '8cm', 10, 'Premium', 'Black', '2025-02-20', '2025-10-20');
INSERT INTO Product VALUES (7, 'Printer', 8000, '7kg', '25cm', 12, 'Medium', 'White', '2025-03-10', '2025-12-01');
INSERT INTO Product VALUES (8, 'Keyboard', 1500, '900g', '3cm', 60, 'High', 'Black', '2025-01-05', '2025-08-31');
INSERT INTO Product VALUES (9, 'Mouse', 800, '120g', '2cm', 70, 'Medium', 'Grey', '2025-01-12', '2025-09-15');
INSERT INTO Product VALUES (10, 'Monitor', 15000, '4kg', '10cm', 25, 'High', 'Black', '2025-02-28', '2025-11-25');
INSERT INTO Product VALUES (11, 'Refrigerator', 48000, '65kg', '170cm', 8, 'High', 'Silver', '2025-03-01', '2025-12-31');
INSERT INTO Product VALUES (12, 'WashingMachine', 32000, '55kg', '120cm', 6, 'Medium', 'White', '2025-02-10', '2025-11-20');
INSERT INTO Product VALUES (13, 'AirConditioner', 38000, '45kg', '90cm', 7, 'High', 'Grey', '2025-04-01', '2025-09-30');
INSERT INTO Product VALUES (14, 'Microwave', 12000, '18kg', '35cm', 15, 'High', 'Black', '2025-01-20', '2025-10-15');
INSERT INTO Product VALUES (15, 'VacuumCleaner', 9000, '7kg', '25cm', 18, 'Medium', 'Red', '2025-02-15', '2025-12-05');
INSERT INTO Product VALUES (16, 'Fan', 2500, '5kg', '40cm', 30, 'High', 'White', '2025-03-10', '2025-09-25');
INSERT INTO Product VALUES (17, 'WaterHeater', 8500, '12kg', '60cm', 20, 'Medium', 'Blue', '2025-01-05', '2025-12-20');
INSERT INTO Product VALUES (18, 'Speaker', 5000, '3kg', '20cm', 35, 'High', 'Black', '2025-02-28', '2025-10-10');
INSERT INTO Product VALUES (19, 'Projector', 22000, '2.5kg', '12cm', 10, 'Premium', 'Grey', '2025-04-05', '2025-11-15');
INSERT INTO Product VALUES (20, 'GamingConsole', 40000, '4kg', '15cm', 12, 'High', 'Black', '2025-01-25', '2025-09-30');

select* from product;

-- update cmd;

update product set pname='phone' where productId=2 and productPrice=25000;
update product set productPrice=100000 where productId=1 and productWeigth='2kg';
update product set pname='Heater' where productId=17 and productPrice=8500;
update product set pname='blutooth s' where productId=4 and productPrice=3000 and productWeigth='250g';
update product set pname='watch' where productId=5 and productPrice=12000;





update product set pname='keyboards' where productid=8 or productprice=34440;
update product set productWeigth='1kg' where productid=2 or productprice=34440 or pname='tablet';
update product set pname='keyboards' where productid=8 or productprice=34440;
update product set heigth='100cm' where productid=6 or productprice=34440 or pname='fan' or productQuantity=7;
update product set productColor='pink' where productid=2 or productprice=34440 or sellstartDate='2025-01-01';


update product set productWeigth='40kg' where productid in(11,12,13);
update product set productQuantity=90 where productcolor in('white','pink');
update product set productQuantity=50 where productcolor in('black');
update product set heigth='90cm' where productQuantity in(50,8);
update product set productPrice=199 where quality in('medium');


update product set productWeigth='40kg' where productid  not in(11,12,13,14,15,16,17,18,19,20,10,9,8,7,6);
update product set productQuantity=90 where productcolor  not in('white','pink','black');
update product set heigth='199cm'where productcolor not  in('white','pink','black');
update product set heigth='90cm' where productQuantity in(50,8);
update product set quality='super'where productid  not in(11,12,13,14,15,16,17,18,19,20,10,9,8,7,6);

select* from product;
update product set productPrice=199999 where productid between 1 and 5;
update product set productWeigth='1kg' where productid between 1 and 5;
update product set productQuantity=10 where pname between 'a' and 'g';
update product set productColor='blue' where productWeigth between '1kg' and '2kg';
update product set productPrice=1 where sellstartDate between '2025-01-01' and '2025-03-01';




select* from product;
update product set productPrice=199999 where productid  not between 1 and 15;
update product set productWeigth='1kg' where productid not between 1 and 15;
update product set productQuantity=10 where pname not between 'g' and 'z';
update product set productColor='blue' where productWeigth  not between '1kg' and '2kg';
update product set productPrice=19 where sellstartDate  not between '2025-01-01' and '2025-02-01';

-- delete cmd;


delete from product where productid=20;

-- Aggregate functions:



select count(productid) as totalId from product;
select sum(productid) as totalsum from product;
select min(productWeigth) as minweigth from product;
select max(productPrice) as maxprice from product;
select avg(productQuantity) as avgQuantity from product;




