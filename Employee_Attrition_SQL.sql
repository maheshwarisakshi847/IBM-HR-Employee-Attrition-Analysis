CREATE DATABASE IBM_HR_Attrition

--Total Employees
SELECT COUNT(*) AS Total_Employees
FROM Employee_Attrition

--Attrition Count
SELECT Attrition,COUNT(*) AS Employee_Count
FROM Employee_Attrition
GROUP BY Attrition;

--Department wise Attrition
SELECT Department, COUNT(*) AS Attrition_count
FROM Employee_Attrition
WHERE Attrition = 1
GROUP BY Department
ORDER BY Attrition_count DESC;

--Overtime Attrition Rate
SELECT Overtime,COUNT(*) AS OT_Attrition
FROM Employee_Attrition
WHERE Attrition = 1
GROUP BY Overtime;


--Average Salary by Department
SELECT Department, AVG(MonthlyIncome) AS AVG_Salary
FROM Employee_Attrition
GROUP BY Department;






