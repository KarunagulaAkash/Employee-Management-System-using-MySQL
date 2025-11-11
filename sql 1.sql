CREATE DATABASE EMS;
USE EMS;
CREATE TABLE JobDepartment (
    Job_ID INT PRIMARY KEY,
    jobdept VARCHAR(50),
    name VARCHAR(100),
    description TEXT,
    salaryrange VARCHAR(50)
);
CREATE TABLE SalaryBonus (
    salary_ID INT PRIMARY KEY,
    Job_ID INT,
    amount DECIMAL(10,2),
    annual DECIMAL(10,2),
    bonus DECIMAL(10,2),
    CONSTRAINT fk_salary_job FOREIGN KEY (job_ID) REFERENCES JobDepartment(Job_ID)
        ON DELETE CASCADE ON UPDATE CASCADE
);
CREATE TABLE Employee (
    emp_ID INT PRIMARY KEY,
    firstname VARCHAR(50),
    lastname VARCHAR(50),
    gender VARCHAR(10),
    age INT,
    contact_add VARCHAR(100),
    emp_email VARCHAR(100) UNIQUE,
    emp_pass VARCHAR(50),
    Job_ID INT,
    CONSTRAINT fk_employee_job FOREIGN KEY (Job_ID)
        REFERENCES JobDepartment(Job_ID)
        ON DELETE SET NULL
        ON UPDATE CASCADE
); 
CREATE TABLE Qualification (
    QualID INT PRIMARY KEY,
    Emp_ID INT,
    Position VARCHAR(50),
    Requirements VARCHAR(255),
    Date_In DATE,
    CONSTRAINT fk_qualification_emp FOREIGN KEY (Emp_ID)
        REFERENCES Employee(emp_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
CREATE TABLE Leaves (
    leave_ID INT PRIMARY KEY,
    emp_ID INT,
    date DATE,
    reason TEXT,
    CONSTRAINT fk_leave_emp FOREIGN KEY (emp_ID) REFERENCES Employee(emp_ID)
        ON DELETE CASCADE ON UPDATE CASCADE
);
CREATE TABLE Payroll (
    payroll_ID INT PRIMARY KEY,
    emp_ID INT,
    job_ID INT,
    salary_ID INT,
    leave_ID INT,
    date DATE,
    report TEXT,
    total_amount DECIMAL(10,2),
    CONSTRAINT fk_payroll_emp FOREIGN KEY (emp_ID) REFERENCES Employee(emp_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_payroll_job FOREIGN KEY (job_ID) REFERENCES JobDepartment(job_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_payroll_salary FOREIGN KEY (salary_ID) REFERENCES SalaryBonus(salary_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_payroll_leave FOREIGN KEY (leave_ID) REFERENCES Leaves(leave_ID)
        ON DELETE SET NULL ON UPDATE CASCADE
);
show TABLES;

SELECT * FROM Jobdepartment;
SELECT * FROM SalaryBonus;
SELECT * FROM Employee;
SELECT * FROM Qualification;
SELECT * FROM Leaves;
SELECT * FROM Payroll;

-- 1. EMPLOYEE INSIGHTS
-- How many unique employees are currently in the system?
SELECT count(DISTINCT emp_ID) AS Total_Unique_Employees
 FROM Employee;
 
 -- Which departments have the highest number of employees?
 SELECT j.jobdept, count(e.emp_ID) AS Total_Employees FROM Employee e
JOIN Jobdepartment j
 ON e.emp_ID = j.Job_ID
 GROUP BY j.jobdept
 ORDER BY Total_Employees DESC;
 
 -- What is the average salary per department?
 SELECT j.jobdept, avg(s.annual) AS Avg_Salary FROM Salarybonus s 
 JOIN Jobdepartment j 
 ON s.Job_ID = j.Job_ID
 GROUP BY j.jobdept
 ORDER BY Avg_Salary DESC;
 
 -- Who are the top 5 highest-paid employees?
 SELECT e.firstname, e.lastname, s.annual FROM Employee e
 INNER JOIN Payroll p
 ON e.emp_ID = p.emp_ID
 INNER JOIN Salarybonus s 
 ON p.salary_ID = s.salary_ID
 ORDER BY s.annual DESC
 LIMIT 5;
 
 -- What is the total salary expenditure across the company?
 SELECT sum(annual) AS Total_Amount FROM Salarybonus;
 
 -- 2. JOB ROLE AND DEPARTMENT ANALYSIS
 -- How many different job roles exist in each department?
 SELECT count(DISTINCT name) AS NO_OF_ROLES FROM Jobdepartment;
 
 -- What is the average salary range per department?
 SELECT j.jobdept,
 min(s.annual) AS Min_Salary,
 max(s.annual) AS Max_Salary,
 avg(s.annual) AS Avg_Salary
 FROM Salarybonus s 
 INNER JOIN JobDepartment j
 ON s.job_ID = j.job_ID
 GROUP BY j.jobdept
 ORDER BY j.jobdept;
 
 -- Which job roles offer the highest salary?
 SELECT j.name, max(s.annual) AS Highest_Salary FROM Jobdepartment j
 JOIN Salarybonus s
 ON j.job_ID = s.job_ID
 GROUP BY j.name
 ORDER BY Highest_Salary DESC;
 
 -- Which departments have the highest total salary allocation?
 SELECT j.jobdept, sum(s.annual) AS Highest_Salary FROM Jobdepartment j 
 JOIN Salarybonus s
 ON j.job_ID = s.job_ID
 GROUP BY j.jobdept
 ORDER BY Highest_Salary DESC;
 
-- 3. QUALIFICATION AND SKILLS ANALYSIS
-- How many employees have at least one qualification listed?
SELECT count(DISTINCT e.emp_ID) AS Employees_Qualification
FROM Employee e 
JOIN Qualification q
ON e.emp_ID = q.emp_ID;

-- Which positions require the most qualifications?
SELECT Position, count(Requirements) AS Num_Of_Qualifications
FROM Qualification
GROUP BY Position 
ORDER BY 
Num_Of_Qualifications DESC,
Position;

-- Which employees have the highest number of qualifications?
SELECT e.firstname, e.lastname,  count(q.Requirements) AS Highest_Qualifications
FROM Qualification q 
JOIN Employee e 
ON q.emp_ID = e.emp_ID
GROUP BY e.firstname, e.lastname
ORDER BY Highest_Qualifications DESC;

-- 4. LEAVE AND ABSENCE PATTERNS
-- Which year had the most employees taking leaves?
SELECT
  YEAR(Date) AS Leave_Year,
  COUNT(leave_ID) AS Total_Leaves_Taken
FROM
  Leaves
GROUP BY
  Leave_Year
ORDER BY
  Total_Leaves_Taken DESC
LIMIT 1;

-- What is the average number of leave days taken by its employees per department?
SELECT j.jobdept, CAST(count(l.leave_ID) AS DECIMAL) / count(DISTINCT e.emp_ID) AS Avg_Leaves FROM Leaves l
INNER JOIN Employee e 
ON l.emp_ID = e.emp_ID
INNER JOIN Jobdepartment j 
ON e.job_ID = j.job_ID
GROUP BY j.jobdept
ORDER BY Avg_Leaves DESC;

-- Which employees have taken the most leaves?
SELECT e.firstname, e.lastname, count(l.leave_ID) AS Most_Leaves
FROM Leaves l 
JOIN Employee e 
ON l.emp_ID = e.emp_ID
GROUP BY e.firstname, e.lastname, e.emp_ID
ORDER BY Most_Leaves DESC;

-- What is the total number of leave days taken company-wide?
SELECT count(leave_ID) AS Total_Leaves
FROM Leaves;

-- How do leave days correlate with payroll amounts?
 SELECT e.emp_ID, CONCAT(e.firstname, ' ', e.lastname) AS employee_name,
       COUNT(l.leave_ID) AS leave_days,
       SUM(p.total_amount) AS total_payroll
FROM Employee e
LEFT JOIN Leaves l ON e.emp_ID = l.emp_ID
LEFT JOIN Payroll p ON e.emp_ID = p.emp_ID
GROUP BY e.emp_ID, employee_name
ORDER BY leave_days DESC;

-- 5. PAYROLL AND COMPENSATION ANALYSIS
-- What is the total monthly payroll processed?
SELECT date_format(date, '%Y-%m') AS Monthly_Payroll, sum(total_amount) AS Total_monthly_payroll
FROM Payroll 
GROUP BY Monthly_Payroll
ORDER BY Total_monthly_payroll DESC;

-- What is the average bonus given per department?
SELECT j.jobdept, avg(s.bonus) AS Avg_Bonus
FROM Jobdepartment j 
JOIN Salarybonus s 
ON j.job_ID = s.job_ID
GROUP BY j.jobdept
ORDER BY Avg_Bonus DESC;

-- Which department receives the highest total bonuses?
SELECT j.jobdept, sum(s.bonus) AS Highest_Total_Bonuses
FROM Jobdepartment j 
JOIN Salarybonus s 
ON j.job_ID = s.job_ID 
GROUP BY j.jobdept
ORDER BY Highest_Total_Bonuses DESC;

-- What is the average value of total_amount after considering leave deductions?
SELECT avg(total_amount) AS Average_Total_Amount
FROM Payroll;
 
 
 
 


