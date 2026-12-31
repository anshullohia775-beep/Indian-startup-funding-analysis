create database project

use project


select * from indian_startup_funding

--Q1) Calculate the total funding amount received by Indian startups in each year from 2020 to 2025.----

select startup,year(date)as funding_year ,sum(investmentamount_usd)as total_funding,InvestmentType  from indian_startup_funding 
group by Date ,startup,InvestmentType
order by total_funding desc, Date desc


--Q2) Identify the top 5 industries that received the highest total funding between 2020 and 2025.

select top 5 industry,COUNT(*) as Total_deals,sum(cast(investmentamount_usd as bigint))as Total_funding,avg(cast(investmentamount_usd as decimal(18,2)))as Avg_funding
from indian_startup_funding
group by industry
order by Total_funding desc


---Q3) Find the top 5 Indian cities with the highest total startup funding between 2020 and 2025.

select top 5 city,count(*) as Total_deals,SUM(cast(investmentamount_usd as bigint)) as total_funding,AVG(cast(investmentamount_usd as decimal(18,2))) as avg_funding
from indian_startup_funding
group by City
order by total_funding desc


---Q4) Find the bottom 5 Indian cities with the lowest total startup funding between 2020 and 2025.

select top 5 city,COUNT(*) as Total_deals,SUM(cast(InvestmentAmount_USD as bigint))as Total_amt,Startup,Industry,YEAR(date) 
from indian_startup_funding
group by City,Startup,Industry,YEAR(date)
order by Total_amt asc


---Q5) Funding trends by startup stage

select year(date) as Funding_year,investmenttype,count(*) as Total_deals,SUM(cast(investmentamount_usd as bigint)) as Total_funding
from indian_startup_funding
group by InvestmentType,YEAR(date)
order by Funding_year, Total_funding desc


---Q6) Top-funded startups

with startup_funding as
(
select year(date) as Funding_year,startup,industry,city,sum(investmentamount_usd)as Total_funding_amt
from indian_startup_funding
group by year(date),Startup,Industry,City
),
Ranked_startups as
(
select Funding_year,startup,industry,city,Total_funding_amt,
ROW_NUMBER() over (partition by funding_year order by total_funding_amt desc)as Funding_rank
from startup_funding
)
select funding_year,startup,industry,city,Total_funding_amt,funding_rank
from Ranked_startups
where Funding_rank<=3
order by Funding_year,Funding_rank 


















