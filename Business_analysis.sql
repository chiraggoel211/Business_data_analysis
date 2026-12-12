
use holidays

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
