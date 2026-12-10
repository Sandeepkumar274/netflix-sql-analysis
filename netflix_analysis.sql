use netflix;


select Country,round(avg(Monthly_Revenue),2) as avg_MR  from netflixuser_base as N
join country_table as C
on N.Country_Id= C.Country_ID
group by Country;

select Device, count(User_ID) as Total_users from netflixuser_base as N 
join device_table as D
on N.Device_Id = D.Device_ID
group by Device;


select User_ID, LMP from netflixuser_base;


select Gender,min(Age) from netflixuser_base as N 
join gender_table as G
on N.Gender_Id=G.gender_id
group by Gender;







select User_ID,Monthly_Revenue,Join_Date,LMP,Age,Subscription_ID,Gender, Device, Country, Subscription_Type from netflixuser_base as N
join subscription_table as S
on N.Subscription_ID = S.Subscription_code
join  device_table as D
on N.Device_Id = D.Device_ID
join country_table as C
on N.Country_Id = C.Country_ID
join gender_table as G
on N.Gender_Id=G.gender_id
where Age > (
select avg(Age) as AVG_age from netflixuser_base);

select Device, count(User_ID) as user_count from netflixuser_base as N 
join device_table as D
on N.Device_Id = D.Device_ID
where Device in ('Tablet','Laptop')
group by Device;


select Country,Age, count(User_ID) as user_count from netflixuser_base as N 
join country_table as C
on N.Country_Id = C.Country_ID
where Age between 30 and 40
group by Country,Age;

select Subscription_Type,sum(Monthly_Revenue) from netflixuser_base as N 
join subscription_table as S
on N.Subscription_ID = S.Subscription_code
where Subscription_Type<>'Basic'
group by Subscription_Type;


select Country,Subscription_Type,max(Monthly_Revenue) as Max_revenue from netflixuser_base as N
join country_table as C
on N.Country_Id = C.Country_ID
join subscription_table as S
on N.Subscription_ID = S.Subscription_code
group by Country,Subscription_Type;

select  count(User_ID) as user_count, sum(Monthly_Revenue) as Total_revenue,device from netflixuser_base as N
join device_table as D
on N.Device_Id = D.Device_ID
where Device in ('Tablet','Laptop')
group by Device;

select avg(Age) as avg_Age,max(Age) As max_Age,min(Age) as min_Age,sum(Monthly_Revenue) as Total_revenue,device 
from netflixuser_base as N
join device_table as D
on N.Device_Id = D.Device_ID
group by Device;

select avg(Age) as avg_Age,max(Age) As max_Age,min(Age) as min_Age,sum(Monthly_Revenue) as Total_revenue,device,Gender 
from netflixuser_base  as N
join device_table as D
on N.Device_Id = D.Device_ID
join gender_table as G
on N.Gender_Id=G.gender_id
group by Device,Gender;

















































