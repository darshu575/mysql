


create database darshu;
use darshu;

create table hospital_info(id int,hospital_name varchar(20),loc varchar(20),contact_no bigint,no_of_doctor varchar(20),no_of_nurse varchar(20),no_Of_floor int, owner_name varchar(20),no_of_patient varchar(20)
);
desc hospital_info;


create table patient_info(id int, patient_firstname varchar(20),patient_lastname varchar(20),age int,phone_no bigint,desiease varchar(20),address varchar(20),gender varchar(20),height varchar(20),weight varchar(20) );
use darshu;
select * from district;
create table district(id int,district_name varchar(20),district_code int,papulation bigint,river varchar(20),pincode int,dlanguage varchar(20),tourist_place varchar(20),male_papulation int,female_papulation int);
alter table district modify column district_code varchar(20);
insert into district values(1,'chitradurga','KA16',2000000,'tungabadra',571521,'kannada','Muruga mata',100000,20000);
INSERT INTO district VALUES (1,'Chitradurga','KA16',2000000,'Tungabhadra',571521,'Kannada','Muruga Mata',1000000,1000000);
INSERT INTO district VALUES (2,'Mysuru','KA09',3100000,'Kaveri',570001,'Kannada','Mysore Palace',1550000,1550000);
INSERT INTO district VALUES (3,'Bengaluru Urban','KA01',9500000,'Arkavathi',560001,'Kannada, English','Lalbagh',4800000,4700000);
INSERT INTO district VALUES (4,'Ballari','KA34',2700000,'Tungabhadra',583101,'Kannada','Hampi',1350000,1350000);
INSERT INTO district VALUES (5,'Dharwad','KA25',2200000,'Kali',580001,'Kannada','Unkal Lake',1100000,1100000);
INSERT INTO district VALUES (6,'Shivamogga','KA15',1800000,'Tunga, Bhadra',577201,'Kannada','Jog Falls',900000,900000);
INSERT INTO district VALUES (7,'Udupi','KA20',1200000,'Swarna',576101,'Kannada, Tulu','Krishna Temple',600000,600000);
INSERT INTO district VALUES (8,'Dakshina Kannada','KA19',2080000,'Netravati',575001,'Kannada, Tulu','Mangaladevi Temple',1040000,1040000);
INSERT INTO district VALUES (9,'Kodagu','KA12',550000,'Kaveri',571201,'Kannada, Kodava','Abbey Falls',275000,275000);
INSERT INTO district VALUES (10,'Kalaburagi','KA32',3000000,'Bhima',585101,'Kannada, Urdu','Sharana Basaveshwara Temple',1500000,1500000);
INSERT INTO district VALUES (11,'Belagavi','KA22',4900000,'Ghataprabha, Malaprabha',590001,'Kannada, Marathi','Gokak Falls',2450000,2450000);
INSERT INTO district VALUES (12,'Kolar','KA07',1540000,'Palar',563101,'Kannada','Kolaramma Temple',770000,770000);
INSERT INTO district VALUES (13,'Tumakuru','KA06',2670000,'Jayamangali',572101,'Kannada','Devarayanadurg',1335000,1335000);
INSERT INTO district VALUES (14,'Hassan','KA13',1770000,'Hemavathi',573201,'Kannada','Shravanabelagola',885000,885000);
INSERT INTO district VALUES (15,'Mandya','KA11',1800000,'Kaveri',571401,'Kannada','Ranganathittu Sanctuary',900000,900000);
INSERT INTO district VALUES (16,'Bidar','KA38',1700000,'Manjra',585401,'Kannada, Urdu','Bidar Fort',850000,850000);
INSERT INTO district VALUES (17,'Raichur','KA36',1900000,'Krishna, Tungabhadra',584101,'Kannada','Raichur Fort',950000,950000);
INSERT INTO district VALUES (18,'Bagalkot','KA29',1890000,'Ghataprabha',587101,'Kannada','Badami Caves',945000,945000);
INSERT INTO district VALUES (19,'Davangere','KA17',2450000,'Tungabhadra',577001,'Kannada','Kunduvada Lake',1225000,1225000);
INSERT INTO district VALUES (20,'Gadag','KA26',1060000,'Malaprabha',582101,'Kannada','Trikuteshwara Temple',530000,530000);
INSERT INTO district VALUES (21,'Chikkamagaluru','KA18',1130000,'Bhadra, Hemavathi',577101,'Kannada','Mullayanagiri',565000,565000);
INSERT INTO district VALUES (2,'mysuru','KA18',1130000,'Bhadra',577109,'english','Mullayanagiri',565010,565090);
INSERT INTO district VALUES (2,'Chikkamagaluru','KA09',1130000,'Bhadra, Hemavathi',577101,'Kannada','Mullayanagiri',565000,565000);
desc district;


select * from district;


Where :
select * from district where id=1;
select * from district where id=2;
select * from district where district_name='mysuru';
select * from district where pincode=577101;
select * from district where river='kaveri';



AND :

select * from district  where id=2 and district_name='mysuru';
select * from district  where id=2 and district_name='mysuru' and river ='kaveri';
select * from district  where id=1 and district_name='chitradurga';
select * from district  where id=1 and district_name='chitradurga' and female_papulation =20000;
select * from district  where district_name='raichur' and district_code='ka36';

OR :

select * from district  where id=2 or district_name='chitragurga';
select * from district  where id=19 or district_name='mysuru' or district_code='ka17';
select * from district  where id=90 or district_name='mysuru' or district_code='ka90';
select * from district  where id=13 or district_name='chitragurga';
select * from district  where id=19 or district_name='madikere'or district_code='ka17';



IN :


select * from district where id in(1,2,3,4,5);
select * from district where id in(12,35,13,23,17);
select * from district where pincode in(587101,582101,571521,560001,572101);
select * from district where river in('tungabadra','Kali','Swarna','Manjra','Kaveri');
select * from district where id in(1,2,3,4,5);
select * from district where district_code in('ka16','ka09','ka25','ka12','ka34','ka01','ka20','ka15','ka18','ka38','ka36');


NOT IN :
select * from district where id not in(1,2,3,4,5,12,13,15,17,18,21,23,24,27);
select * from district where id not  in(12,35,13,23,17);
select * from district where pincode not in(587101,582101,571521,560001,572101);
select * from district where river not  in('tungabadra','Kali','Swarna','Manjra','Kaveri');
select * from district where id not in(1,2,3,4,5);
select * from district where district_code not in('ka16','ka09','ka25','ka12','ka34','ka01','ka20','ka15','ka18','ka38','ka36');

between
select * from district where id between 5 and 10;
select * from district where district_name between 'a' and 'g';
select * from district where river between 'a' and 't';
select * from district where pincode between 571721 and 5821021;
select * from district where district_code between 'ka01' and 'ka16';


not between

select * from district where id between 5 and 10;
select * from district where district_name between 'a' and 'g';
select * from district where river between 'a' and 't';
select * from district where pincode between 571721 and 5821021;
select * from district where district_code between 'ka01' and 'ka16';




