create database Ambitionbox;
use Ambitionbox;

create table company_data(
             id int auto_increment primary key,
             Company_name varchar(250),
             Rating float,
             Reviews float,
             Salaries float,
             Interviews float,
             Jobs float,
             Benefits float,
             Company_type varchar(100),
             Location varchar(250),
             Pros text,
             Cons Text
);

describe company_data;

select * from company_data;

-- Basic Retrieval & Aggregation

-- 1.	Select all companies with ratings above 4.
select Company_name,Rating from company_data
where Rating > 4;

-- 2.	Find the average rating across all companies type.
select Company_type,round(avg(Rating),2) as avg_rating from company_data
group by Company_type;


-- 3.	Show companies mentioning work-life balance in Pros.
 select Company_name,Pros from company_data
 where Pros like "%Work Life Balance%";
 
-- 4.	Retrieve companies with missing Cons.
select Company_name,Cons from Company_data
where Cons="Unknown";

-- 5.Find the average salary offered by each company type.
select Company_type,round(avg(Salaries),2) as avg_salary from company_data
group by Company_type
order by avg_salary desc;

-- Grouping & Filtering
-- 6.Find the average rating of companies in each location.
select Location,round(avg(Rating),2) as avg_rating from company_data
group by Location
order by avg_rating desc;

-- 7.Show the total number of jobs available for each company type.
select Company_type,sum(Jobs) as total_jobs from company_data
group by Company_type
order by total_jobs desc;

-- 8.Retrieve the top 5 locations with the highest average salaries.
select Location,avg(Salaries) as avg_salary from company_data
group by Location
order by avg_salary
limit 5;

-- 9.Find company types with more than 50000 total reviews.
select Company_type,sum(Reviews) as total_reviews from company_data
group by Company_type 
having total_reviews > 50000
order by total_reviews desc;

-- Subqueries
-- 10.	Find companies whose rating is higher than the average rating.
select Company_name,Rating from company_data
where Rating > ( select avg(rating) from company_data);


-- 11.	Retrieve companies with more reviews than Infosys.
select Company_name,Reviews from company_data
where Reviews > ( select Reviews from company_data
				where Company_name="Infosys");
                
-- 12.	Show companies whose rating is greater than the minimum rating in the dataset.
select Company_name,Rating from company_data
where Rating > ( select min(Rating) from company_data);

-- 13. Companies with salaries greater than the minimum salary in the dataset
select Company_name,Salaries from company_data
where Salaries > ( select min(Salaries) from company_data);

-- Common Table Expressions (CTEs)
-- 14.	Use a CTE to calculate average rating per company, then filter companies above 4.
with cteavg as (
             select Company_name,round(avg(Rating),2) as avg_rating from company_data
             group by Company_name
             )
select Company_name,avg_rating from cteavg 
where avg_rating > 4;
-- 15.	Use a CTE to rank companies by number of reviews and select the top 3.
with cterank as (
			select Company_name, Reviews,rank() over (order by  Reviews desc) AS review_rank
            from company_data
            )
select Company_name,Reviews,review_rank from cterank
where review_rank <=3;

-- Views
-- 16.	Create a view TopRatedCompanies that stores companies with rating > 4.
create view TopRatedCompanies as
select Company_name,Rating from Company_data
where Rating > 4;
select * from TopRatedCompanies;

-- 17.	Create a view ReviewSummary that shows company type, total reviews, and average rating.
create view ReviewSummary as 
select Company_type,sum(Reviews) as total_reviews,round(avg(Rating),2) as avg_rating from company_data
group by Company_type;
select * from ReviewSummary;

-- Stored Procedures
-- 18.	Write a stored procedure GetCompanyReviews(company_name) that returns all reviews for a given company.

Delimiter //
create procedure CompanyReviews(IN comp_name varchar(100))
begin
select Company_name,Reviews from company_data
where Company_name=comp_name;
end //
Delimiter ;

call CompanyReviews("Infosys");

-- 19.	Write a stored procedure TopCompaniesByRating(min_rating) that lists companies above a given rating threshold.
Delimiter //
create procedure TopCompaniesByRating(IN min_rating decimal(3,2))
begin 
select Company_name,Rating from company_data
where Rating > min_rating
order by Rating desc;
end //
Delimiter ;
call TopCompaniesByRating(4);

-- 20.	Write a stored procedure SearchPros(keyword) that finds companies where Pros contain a given keyword.
 Delimiter //
 create procedure SearchPros(IN keyword varchar(100))
 begin
 select Company_name,Pros from company_data
 where Pros like concat("%",keyword,"%");
 
 end //
 Delimiter ;
 call SearchPros("Work Life Balance");


