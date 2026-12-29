CREATE DATABASE IBM_HR_Analytics;
USE IBM_HR_Analytics;
SELECT * FROM hr_analytics;
SELECT COUNT(*) FROM hr_analytics;

SET SQL_SAFE_UPDATES = 0;

ALTER TABLE hr_analytics MODIFY COLUMN Education VARCHAR(50);

UPDATE hr_analytics 
SET Education=
    CASE WHEN Education=1 THEN 'Below College'
         WHEN Education=2 THEN 'College'
         WHEN Education=3 THEN 'Bachelor'
         WHEN Education=4 THEN 'Master'
         WHEN Education=5 THEN 'Doctor'
	END;

SELECT Education FROM hr_analytics;

ALTER TABLE hr_analytics MODIFY COLUMN EnvironmentSatisfaction VARCHAR(50);

UPDATE hr_analytics
SET EnvironmentSatisfaction= 
CASE WHEN EnvironmentSatisfaction=1 THEN 'Low'
     WHEN EnvironmentSatisfaction=2 THEN 'Medium'
     WHEN EnvironmentSatisfaction=3 THEN 'High'
     WHEN EnvironmentSatisfaction=4 THEN 'Very High'
END;

SELECT EnvironmentSatisfaction FROM hr_analytics;

select * from hr_analytics;

ALTER TABLE hr_analytics MODIFY COLUMN JobInvolvement varchar(50);

UPDATE hr_analytics
SET JobInvolvement=
CASE WHEN JobInvolvement=1 THEN 'Low'
     WHEN JobInvolvement=2 THEN 'Medium'
     WHEN JobInvolvement=3 THEN 'High'
     WHEN JobInvolvement=4 THEN 'Very High'
END;

ALTER TABLE hr_analytics MODIFY COLUMN JobSatisfaction VARCHAR(50);


UPDATE hr_analytics
SET JobSatisfaction=
CASE WHEN JobSatisfaction=1 THEN 'Low'
     WHEN JobSatisfaction=2 THEN 'Medium'
     WHEN JobSatisfaction=3 THEN 'High'
     WHEN JobSatisfaction=4 THEN 'Very High'
END;

ALTER TABLE hr_analytics MODIFY COLUMN PerformanceRating VARCHAR(50);

UPDATE hr_analytics
SET PerformanceRating=
CASE WHEN PerformanceRating=1 THEN 'Low'
     WHEN PerformanceRating=2 THEN 'Good'
     WHEN PerformanceRating=3 THEN 'Excellent'
     WHEN PerformanceRating=4 THEN 'Outstanding'
END;

SELECT * FROM hr_analytics;

ALTER TABLE hr_analytics MODIFY COLUMN RelationshipSatisfaction VARCHAR(50);

UPDATE hr_analytics
SET RelationshipSatisfaction=
CASE WHEN RelationshipSatisfaction=1 THEN 'Low'
     WHEN RelationshipSatisfaction=2 THEN 'Medium'
     WHEN RelationshipSatisfaction=3 THEN 'High'
     WHEN RelationshipSatisfaction=4 THEN 'Very High'
END;

ALTER TABLE hr_analytics MODIFY COLUMN WorkLifeBalance VARCHAR(10);

UPDATE hr_analytics
SET WorkLifeBalance=
CASE WHEN WorkLifeBalance=1 THEN 'Bad'
     WHEN WorkLifeBalance=2 THEN 'Good'
     WHEN WorkLifeBalance=3 THEN 'Better'
     WHEN WorkLifeBalance=4 THEN 'Best'
END;

SELECT * FROM hr_analytics;

ALTER TABLE hr_analytics MODIFY COLUMN Over18 VARCHAR(10);

UPDATE hr_analytics
SET Over18=
CASE WHEN Over18='Y' THEN 'YES'
     WHEN Over18='N' THEN 'NO'
END;

-- Q1. What is the total number of employees in the organization?

SELECT COUNT(EmployeeCount) AS TOTAL_NO_OF_EMPLOYESS FROM hr_analytics;

-- Q2. How many employees are currently working, and how many have left the organization?

SELECT 
CASE WHEN Attrition='No' THEN 'working'
     WHEN Attrition='Yes' THEN 'Not working'
     END AS Employee_Status,
     COUNT(*) AS TOTAL_EMPLOYESS
FROM hr_analytics
GROUP BY Attrition;
SELECT * FROM hr_analytics;

-- Q3. What is the overall employee attrition rate?

SELECT
     COUNT(*) AS TOTAL_EMPLOYEE,
     SUM(CASE
         WHEN Attrition='Yes' THEN 1
         ELSE 0
	END) AS Employees_Left,
    ROUND(
           SUM(CASE
         WHEN Attrition='Yes' THEN 1
         ELSE 0
	END)* 100.0/COUNT(*),  2) AS Attrition_Rate_Percentage
FROM hr_analytics;

-- Q4. What is the average age of employees?

SELECT avg(ï»¿Age) FROM hr_analytics;

-- Q5. How many employees are working in each department?

SELECT Department,
count(*) as Toatl_Working
FROM hr_analytics
WHERE Attrition='Yes'
GROUP BY Department;

-- Q6. Which department has the highest employee attrition rate?

SELECT Department,
       COUNT(*) AS TOTAL_EMPLOYEE,
       SUM(CASE
         WHEN Attrition='Yes' THEN 1
         ELSE 0
	END) AS Employees_Left,
    ROUND(
           SUM(CASE
         WHEN Attrition='Yes' THEN 1
         ELSE 0
	END)* 100.0/COUNT(*),  2) AS Attrition_Rate_Percentage
FROM hr_analytics
GROUP BY Department
ORDER BY Attrition_Rate_Percentage DESC;

-- Q7. Which job role has the highest number of employees?

SELECT JobRole,
      COUNT(*) AS HIGHEST_NUMBER_OF_EMPLOYEEES
FROM hr_analytics
GROUP BY JobRole
ORDER BY HIGHEST_NUMBER_OF_EMPLOYEEES DESC;

-- Q8. What is the average monthly income for each department?

SELECT Department,
      avg( MonthlyIncome) AS AVG_MONTHLY_INCOME
FROM hr_analytics
GROUP BY Department
ORDER BY AVG_MONTHLY_INCOME DESC;

-- Q9. Which job role has the highest average years of experience at the company?

SELECT JobRole,
       AVG(YearsAtCompany) AS experience_by_year_at_company
FROM hr_analytics
GROUP BY JobRole
order by experience_by_year_at_company desc
limit 1;

-- Q10. Compare employee attrition across different job roles.

SELECT JobRole,
       COUNT(*) AS TOTAL_EMPLOYEE,
SUM(CASE
    WHEN Attrition='Yes' then 1
    ELSE 0
    END) AS EMPLOYEE_LEFT,
    ROUND(SUM(CASE
              WHEN Attrition='Yes' THEN 1
              ELSE 0
              END)*100.0/COUNT(*), 2) AS Attrition_Rate
FROM hr_analytics
GROUP BY JobRole
ORDER BY Attrition_Rate DESC;

-- Q11. Does working overtime have an association with employee attrition?

SELECT OverTime,
COUNT(*) AS TOTAL_EMPLOYEE,
SUM(CASE
    WHEN Attrition='Yes' then 1
    ELSE 0
    END) AS EMPLOYEE_LEFT,
    ROUND(SUM(CASE
              WHEN Attrition='Yes' THEN 1
              ELSE 0
              END)*100.0/COUNT(*), 2) AS Attrition_Rate
FROM hr_analytics
GROUP BY OverTime
ORDER BY Attrition_Rate DESC;

-- Q12. Compare the average monthly income of employees who left and those who stayed.

SELECT 
COUNT(*) AS TOTAL_EMPLOYESS,
      AVG(MonthlyIncome) AS AVG_MONTHLY_INCOME,
      SUM(CASE
          WHEN Attrition='Yes' THEN 1
          ELSE 0
	 END) AS EMPLOYEES_LEFT,
     SUM(CASE
         WHEN Attrition='No' THEN 1
         ELSE 0
	END) AS EMPLOYEES_STAYED
FROM hr_analytics
GROUP  BY Attrition
ORDER BY AVG_MONTHLY_INCOME DESC;

-- Q13. Which job satisfaction level has the highest employee attrition?

select JobSatisfaction,
count(*) as total_employee,
sum(case
    when Attrition='Yes' THEN 1
    ELSE 0
END) AS EMPLOYEES_LEFT,
ROUND(
      SUM(CASE
          WHEN Attrition='Yes' THEN 1
          ELSE 0
          END)*100.0/COUNT(*), 2) AS ATTRITION_RATE
from hr_analytics
group by JobSatisfaction
order by ATTRITION_RATE DESC;

-- Q14. How does work-life balance relate to employee attrition?

SELECT WorkLifeBalance,
      COUNT(*) AS TOTAL_EMPLOYEES,
      SUM(CASE
          WHEN Attrition='Yes' THEN 1
          ELSE 0
	 END) AS EMPLOYEES_LEFT,
     ROUND(
          SUM(CASE
              WHEN Attrition='Yes' THEN 1
              ELSE 0
		 END)*100.0/COUNT(*),2) AS EMPLOYEES_RATE
FROM hr_analytics
GROUP BY WorkLifeBalance
ORDER BY EMPLOYEES_RATE DESC;

-- Q15. Which education field has the highest number of employees?

SELECT * FROM hr_analytics;

SELECT EducationField,
      COUNT(*) AS TOTAL_EMPLOYEES
FROM hr_analytics
GROUP BY EducationField
ORDER BY TOTAL_EMPLOYEES DESC;

-- Q16. Find the top 5 highest-paid employees in each department.

WITH RANK_EMPLOYEES AS(
     SELECT EmployeeNumber, Gender, Department, MonthlyIncome,
     ROW_NUMBER() OVER( PARTITION BY Department
                       ORDER BY MonthlyIncome DESC ) AS SALARY_RANK
     FROM hr_analytics
)
SELECT EmployeeNumber, Gender, Department, MonthlyIncome 
FROM RANK_EMPLOYEES
WHERE SALARY_RANK <=5
ORDER BY Department, SALARY_RANK;

-- Q17. Rank employees based on monthly income within each department.

WITH RANK_EMPLOYEES AS(
     SELECT EmployeeNumber, Gender, Department, MonthlyIncome,
     ROW_NUMBER() OVER( PARTITION BY Department
                       ORDER BY MonthlyIncome DESC ) AS SALARY_RANK
     FROM hr_analytics
)
SELECT EmployeeNumber, Gender, Department, MonthlyIncome, SALARY_RANK 
FROM RANK_EMPLOYEES
ORDER BY Department, SALARY_RANK;

-- Q18. Find employees who worked at the company for more than 5 years but left the organization.

SELECT  EmployeeNumber, YearsAtCompany
FROM hr_analytics
WHERE Attrition='Yes' AND YearsAtCompany>=5
ORDER BY YearsAtCompany DESC ;


-- Q19. Identify employees whose monthly income is higher than their department's average monthly income.
SELECT
    EmployeeNumber,
    Department,
    MonthlyIncome,
    DEPARTMENT_AVG_INCOME
FROM (
SELECT EmployeeNumber, Department, MonthlyIncome,
       AVG(MonthlyIncome) OVER ( partition by Department ) AS  DEPARTMENT_AVG_INCOME
FROM hr_analytics
) AS EMPLOYEE_SALARY
WHERE MonthlyIncome > DEPARTMENT_AVG_INCOME
ORDER BY  Department, MonthlyIncome DESC;

-- Q20. Compare employee attrition across different age groups and job levels.

SELECT
CASE WHEN ï»¿Age < 25 THEN 'UNDER 25' 
     WHEN ï»¿Age BETWEEN 25 AND 34 THEN '25 TO 34'
     WHEN ï»¿Age BETWEEN 25 AND 44 THEN '35 TO 44'
     WHEN ï»¿Age BETWEEN 45 AND 54 THEN '45 TO 54'
     ELSE '55 AND ABOVE'
END AS AGE_GROUP,
JobLevel,
COUNT(*) AS TOTAL_EMPLOYEES,
SUM(CASE
    WHEN Attrition='Yes' THEN 1
    ELSE 0
    END) AS EMPLOYEES_LEFT,
ROUND(SUM(CASE
          WHEN Attrition='Yes' THEN 1
          ELSE 0
          END)*100.0/COUNT(*),2) AS ATTRITION_RATE
FROM hr_analytics
GROUP BY AGE_GROUP, JobLevel
ORDER BY AGE_GROUP, JobLevel;