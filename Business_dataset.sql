create database holidays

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


------------------------ see the whole data --------------------------
-------------- --------------- ----------------- ----------------

-- how to see the whole data of tables

select * from info.business
select * from info.revenue
select * from info.locations
select * from info.types


------------------------- Clauses  --------------------------
-------------- --------------- --------------- ------------

---------    how to see the data by where clause 

select * from info.business
where business_id = 2


------------   how to see the data by Group by clause

select business_types,count(*) as total_company
from info.types
group by business_types


------------     how to see the data by order by clause 

------    Order clause 
------ ascending              ---- descending

select business_profit,business_dividend
from info.revenue
order by business_dividend asc


select business_profit,business_dividend
from info.revenue
order by business_dividend desc


-----------  how to see the data of Top rows

select top 3 business_name 
from info.business


-------- how to see the data with condition by Having clause 

select business_name,sum(business_ages)
from info.business
group by business_name
having sum(business_ages)<15


----------------------- Aggregate function --------------------------
-------------- --------------- --------------- -----------------

---- aggregate functions

--- sum
--- max
--- min
--- avg
--- count


---- now we see the data with some math point of view

select sum(business_profit) as profit_sum
from info.revenue

select avg(business_profit) as profit_sum
from info.revenue

select max(business_profit) as profit_sum
from info.revenue

select min(business_profit) as profit_sum
from info.revenue

select count(business_profit) as profit_sum
from info.revenue

---------------- To check at a one time

select sum(business_profit) as total_profit,
max(business_profit) as max_profit,
min(business_profit) as min_profit,
avg(business_profit) as avg_profit,
count(business_profit) as count_profit
from info.revenue

----------------------- Joins --------------------------------
-------------- --------------- --------------- ------------

----- Joins

-- inner join
-- left join
-- right join

select business_name,
business_turnover,business_profit
from info.business b
inner join info.revenue r
on b.business_id = r.business_id


select business_name,business_types,business_forms
from info.business b
left join info.types t
on b.business_id = t.business_id

select business_name,
business_turnover,business_profit
from info.business b
right join info.revenue r
on b.business_id = r.business_id


----------------------- changing data queries --------------------------
-------------- --------------- --------------- --------------------

--- changing in the data with differnt options by queries

--- update
--- alter
--- drop 
--- truncate
--- delete
--- rename -- table name ,column name


update info.business
set business_name = 'Wingo'
where business_id = 7

alter table info.types
alter column business_forms varchar(88)

delete from info.revenue
where business_id = 4

truncate info.locations

drop info.locations

exec sp_rename 'info.business', 'buss'    ------ chnge Table name

exec sp_rename 'info.buss.business_name','company_name','column';

select company_name from info.buss      -------- change Column name

select * from info.buss

----------------------- like keyword --------------------------
-------------- --------------- --------------- --------------

select business_name
from info.business
where business_name like 'a%'

select business_name
from info.business
where business_name like '_a%'

select business_name
from info.business
where business_name like 'a_%'

select business_name
from info.business
where business_name like '_a_%'


------------------------- View -------------------------------
-------------- --------------- --------------- ------------

-- view 

create view main_algo
as 
 select business_turnover,business_profit
  from info.revenue
  where business_turnover >=500000 


 select * from main_algo
  where business_profit >70000


---- alter

alter view main_algo
as 
select business_turnover,business_profit,business_dividend
 from info.revenue

--- delete

delete from main_algo
where business_profit = 50000

--- insert

insert into main_algo(business_turnover,business_profit,business_dividend)
values(8500000,650000,8.1)

------
--- to see the whole work in view

  select * from main_algo

------------------------- Script and Go command --------------------------
-------------- --------------- --------------- -----------------------

--- script 
   --- a single line query 

create database projection

use projection


--- Go command
 --- a group of sql statements run at a same time

use projection

go

create table dancing(dance_id int primary key identity(1,1),
dancer_name char(55));

go

insert into dancing(dancer_name)
values('rohit'),('sunil'),('rekha')

go

select * from dancing


------------------------- Batches -------------------------------------
-------------- --------------- --------------- --------------------

--- Batches types
   ---- anonymous batch   
   ---- names batch  ---- store procedure

   
--- Anonymous batch
   --- collection of sql statements without nane

--- for a column name we use declare word

declare @email_id varchar(77)
declare @e_name char(55)
declare @e_age int

--- now assign the value

set @email_id = 'chirag444@gmail.com'
set @e_name = 'Chirag'
set @e_age = 20

---- print this work

print @email_id
print @e_name
print @e_age


---------
----------- Named Batch

---------------------- Store Procedure 
  ----- without parameter

create procedure imp_briefs
 as
 begin
  select business_name,business_turnover,business_dividend,country,city
   from info.business b
   join info.revenue r
   on b.business_id = r.business_id
   join info.locations l
   on r.revenue_id = l.revenue_id
   where country = 'India'
end;

exec imp_briefs

------ with parameter

create procedure second_briefs
  @country varchar(55)
 as
 begin
  select business_name,business_turnover,business_dividend,country,city
   from info.business b
   join info.revenue r
   on b.business_id = r.business_id
   join info.locations l
   on r.revenue_id = l.revenue_id
   where country = @country
end;

exec second_briefs 'Pakistan'


------------------------- Subquery -------------------------------------
-------------- --------------- --------------- --------------------

/* it means the query inside in another query which is used to filter and calculate and
 the results are showing acc to the outer query */

select business_turnover,business_dividend
from info.revenue
 where business_turnover >(select avg(business_turnover) as avg_turnover
  from info.revenue)





