CREATE DATABASE job_market_analysis;

use  job_market_analysis;

select * from job_market_cleaned;

UPDATE job_market_cleaned
SET competitors = 'Unknown'
WHERE id IS NOT NULL
  AND (competitors = '-1' OR competitors = -1);
  
SELECT competitors, COUNT(*)
FROM job_market_cleaned
GROUP BY competitors;

SELECT COUNT(*) 
FROM job_market_cleaned
WHERE competitors = -1;

SELECT
    SUM(company_name = '-1')        AS company_name_minus1,
    SUM(location = '-1')            AS location_minus1,
    SUM(headquarters = '-1')        AS headquarters_minus1,
    SUM(size = '-1')                AS size_minus1,
    SUM(type_of_ownership = '-1')   AS ownership_minus1,
    SUM(industry = '-1')            AS industry_minus1,
    SUM(sector = '-1')              AS sector_minus1,
    SUM(revenue = '-1')             AS revenue_minus1,
    SUM(competitors = '-1')         AS competitors_minus1,
    SUM(company_txt = '-1')         AS company_txt_minus1,
    SUM(job_title_sim = '-1')        AS jobtitle_minus1,
    SUM(seniority_by_title = '-1')  AS seniority_minus1,
    SUM(degree = '-1')              AS degree_minus1
FROM job_market_cleaned;

SELECT *
FROM job_market_cleaned
WHERE competitors = -1
   OR lower_salary = -1
   OR upper_salary = -1
   OR avg_salaryk = -1
   OR rating = -1
   OR founded = -1;
   
   -- 1) States with most number of jobs
Select Location,Count(*) as total_no_of_job
from job_market_cleaned
Group by Location
having total_no_of_job>23
order by total_no_of_job desc;

-- 2)Average Minimal and maximal salaries in different states
select location ,
    round(avg(Lower_Salary),2) as avg_min_salary,
    round(avg(Upper_Salary),2) as avg_upper_salary
from job_market_cleaned
where Lower_Salary!=-1 and Upper_Salary !=-1
group by location
order by avg_min_salary desc,avg_upper_salary desc;

-- 3)Average Salary in Different States.
Select Location, 
        round(avg(Avg_SalaryK),2) as avg_salary_states
from job_market_cleaned
Where Location like "B%" and Avg_SalaryK!=-1
group by Location
order by avg_salary_states desc;










