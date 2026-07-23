CREATE TABLE Employee1 (
Employee_ID VARCHAR2(10),
Employee_Name VARCHAR2(50),
Age NUMBER(3),
Gender VARCHAR2(10),
Department VARCHAR2(50),
Job_Role VARCHAR2(50),
Monthly_Salary NUMBER(10,2),
Joining_Date DATE,
Years_At_Company DECIMAL(10,2),
Job_Satisfaction NUMBER(3),
Performance_Rating NUMBER(3),
Attrition_Status VARCHAR2(10),
DOB DATE,
Education VARCHAR2(30),
City VARCHAR2(50),
State VARCHAR2(50),
Employee_Tenure VARCHAR2(20),
Tenure_Category VARCHAR2(20),
Salary_Band VARCHAR2(20),
Age_Group VARCHAR2(20)
); 
--Total_employee
select count (*) as Total_employees
from employee1;
--Total employee in Department wise
SELECT
    Department,
    COUNT(*) AS Employee_Count
FROM employee1
GROUP BY Department
ORDER BY Employee_Count DESC;
-- Attrition count
SELECT COUNT(*) AS Attrition_Count
FROM Employee1
WHERE Attrition_Status = 'Yes';
---EMployee attrition rate
SELECT
    ROUND(
        COUNT(CASE WHEN Attrition_Status = 'Yes' THEN 1 END) * 100
        / COUNT(*),
        2) AS Attrition_Rate
FROM Employee1;

--Average employee tenure
SELECT
    ROUND(AVG(Years_At_Company), 2) AS Avg_Tenure
FROM Employee1;
--Average salary
SELECT
    Department,
    ROUND(AVG(Monthly_Salary), 2) AS Avg_Salary
FROM Employee1
GROUP BY Department
ORDER BY Avg_Salary ASC;

--Highest paid employee
SELECT
    Employee_ID,
    Employee_Name,
    Department,
    Monthly_Salary
FROM Employee1
WHERE Monthly_Salary = (
    SELECT MAX(Monthly_Salary)
    FROM Employee1
);

---Attrition 
SELECT
    Age_Group,
    COUNT(*) AS Attrition_Count
FROM Employee1
WHERE Attrition_Status = 'Yes'
GROUP BY Age_Group
ORDER BY Attrition_Count DESC;

---Attrition by job role
SELECT
    Job_Role,
    COUNT(*) AS Attrition_Count
FROM Employee1
WHERE Attrition_Status = 'Yes'
GROUP BY Job_Role
ORDER BY Attrition_Count DESC;
---department wise salary
SELECT
    Department,
    SUM(Monthly_Salary) AS Total_Salary
FROM Employee1
GROUP BY Department;

