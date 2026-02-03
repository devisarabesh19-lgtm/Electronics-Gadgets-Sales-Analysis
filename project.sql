use internship
use internship;
Select concat(First_Name,'',Last_Name)
As Full_Name,
Quantity * Unit_Price As Total_Amount
From internship_project;

Select * From internship_project
where Unit_Price > 500;

Select * from internship_project
where Order_Date >= '';

Select * from internship_project
order by Order_Date ASC;

select *,
Quantity * Unit_Price AS
Total_Amount
From internship_project
order by Total_Amount DESC Limit 10;

select Region,
sum(quantity * Unit_Price) as Total_Amount
from internship_project 
group by Region;

select Product_Name,
Avg(Unit_Price) as Avg_Price
from internship_project
Group by Product_Name;

Select Region,
category,
sum(quantity * Unit_Price) as Total_Amount
from internship_project
where Region = 'South'
Group by category, Region
Order by Total_Amount DESC;

Select A.First_Name,
B.Product_Name from internship_project A
left join internship_project B on A.Id=B.Id
union
select
A.first_name, B.Product_Name from internship_project A
right join internship_project B on A.Id=B.Id;

select A.First_Name, B.Product_Name from internship_project A cross join internship_project B;
use internship

select avg (Total_Amount) as mean_Total from internship_project;

select min(Total_Amount) as min_Total from internship_project;

select max(Total_Amount) as max_Total from internship_project;


select 
region, avg (Total_Amount) as median_total
from(select region, Total_Amount,row_number()over(partition by region order by Total_Amount) as rn,
count(*)over (partition by region) as cnt from internship_project)t
where rn IN ((cnt+1)div 2,(cnt+2)Div 2) group by Region;

Select First_Name,count(Category) as Order_Date from internship_project
group by First_Name 
Order by Order_Date DESC;

select Product_Name,
sum(Quantity) as Unit_sold from internship_project
group by Product_Name
Order by Unit_sold DESC;



