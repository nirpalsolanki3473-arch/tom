create database madilens_india;
use madilens_india;
select * from mandi_prices;

select * from mandi_prices
where Modal_price>2000;

select * from mandi_prices
order by  Modal_price desc
limit 5;

select avg(Modal_price) as averageprice from mandi_prices;

select max(Modal_price) as maxprice from mandi_prices;
select min(Modal_price) as minprice from mandi_prices;

select year(Arrival_Date) as year,avg(Modal_price) as avgprice from mandi_prices
group by year order by year;

select year(Arrival_Date) as year,avg(Modal_price) as avgprice from mandi_prices
group by year order by avgprice desc limit 1;

select count(*) from mandi_prices;

select count(distinct(Arrival_Date)) from mandi_prices;

select * from mandi_prices order by Modal_price desc limit 1;

select month(Arrival_Date) as month,year(Arrival_Date) as year,avg(Modal_price) as avgprice from mandi_prices 
group by  month,year;

select Arrival_Date from mandi_prices order by Modal_price desc limit 5;

select * from mandi_prices
where Min_price<1000 and Max_price>3000;

select id,Max_price-Min_price as diff from mandi_prices;

select year(Arrival_Date)as year,count(*) totalrecord  from mandi_prices 
group by year;

select year(Arrival_Date)as year,avg(Modal_price) as avgprice from mandi_prices 
group by year
having avgprice>2000;

select month(Arrival_Date) as month,avg(Modal_price) as avgprice from mandi_prices
group by month
having avgprice>(select avg(Modal_price) from mandi_prices);

select month(Arrival_Date) as month,avg(Modal_price) as avgprice from mandi_prices
group by month order by avgprice desc limit 3;

select * from mandi_prices
where Modal_price>(select avg(Modal_price) from mandi_prices);

select *,case
when Modal_price>2000 then 'High'
when Modal_price>1000 then 'Medium'
else 'Low'
end as category
from mandi_prices;

alter table mandi_prices add column category varchar(15);

update mandi_prices
set category=case
when Modal_price>2000 then 'High'
when Modal_price>1000 then 'Medium'
else 'Low'
end;

select count(*) totalcount,category from mandi_prices 
group by category;

with yearly as (select year(Arrival_Date) as year,avg(Modal_price) as avg_price from mandi_prices group by year)
select * from yearly;

with yearly as (select year(Arrival_Date) as year,avg(Modal_price) as avg_price from mandi_prices group by year)
select * from yearly order by avg_price desc limit 3;

select *,rank() over(order by Modal_price) from mandi_prices;

select *,dense_rank() over(order by Modal_price) from mandi_prices;

select *,row_number() over(order by Arrival_Date) from mandi_prices;

with yearly as (select year(Arrival_Date) as year,avg(Modal_price) as avg_price from mandi_prices group by year)
select *,lag(avg_price) over(order by year) as ay,avg_price-lag(avg_price) over(order by year) as diff from yearly;

select *,avg(Modal_price) over(order by Arrival_Date) from mandi_prices;

with yearly as (select year(Arrival_Date) as year,Modal_price from mandi_prices),
rn as (select Modal_price,year,row_number() over (partition by year order by modal_price desc) as dg from yearly)
select * from rn where dg=1;