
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

