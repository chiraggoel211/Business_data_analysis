reate database holidays

use holidays

create schema info

------------------------- Creating the tables --------------------------
-------------- --------------- ----------------- -------------------

create table info.business(business_id int primary key identity(1,1),
business_name char(44),
business_ages int);

create table info.revenue(revenue_id int primary key identity(1,1),
business_turnover int,
business_id int,
business_profit int,
business_dividend float);


create table info.locations(location_id int primary key identity(1,1),
country varchar(55),
revenue_id int,
city varchar(55));

create table info.types(type_id int primary key identity(1,1),
business_types varchar(33),
business_id int,
business_forms varchar(33));


------------------------- Inserting the data --------------------------
-------------- --------------- ----------------- ------------------

insert into info.business(business_name,business_ages)
values('Amazon',10),
('Flipkart',9),
('Oracle',4),
('Whatsapp',16),
('Meta',20),
('Google',30),
('Jio',20),
('Adani_enterprise',18),
('Meesho',15),
('Blackrock',29);

insert into info.revenue(business_turnover,business_id,business_profit,business_dividend)
values(100000,1,50000,2.3),
(500000,2,80000,5.1),
(9000000,3,50220,4.3),
(5200000,4,424000,3.7),
(4500000,5,85000,4.2),
(1200000,6,46500,2.1),
(4500000,7,34300,1.1),
(10000000,8,452000,2.5),
(5400000,9,475000,5.3),
(3440000,10,230000,2.2);

insert into info.locations(country,revenue_id,city)
values('Afghanistan',1,'ghazi'),
('India',2,'Noida'),
('china',3,'machi'),
('vetnem',4,'shilong'),
('pakistan',5,'ladakh'),
('India',6,'Delhi'),
('Dubai',7,'ilam'),
('London',8,'paris'),
('England',9,'oxford'),
('Iran',10,'jleem');

insert into info.types(business_types,business_id,business_forms)
values('manufactures',1,'monopoly'),
('retailing',2,'doupoly'),
('mediocore',3,'partnership'),
('manufacture',4,'duopoly'),
('retailimg',5,'monopoly'),
('mediocorr',6,'oligopoly'),
('retailing',7,'monopoly'),
('importing',8,'monopoly'),
('exporting',9,'doupoly'),
('manufacture',10,'solopoly');