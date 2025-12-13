# Employee Management System (EMS) – SQL Project

## Project Overview

This project is a **relational SQL-based Employee Management System (EMS)** designed to model, manage, and analyze employee, job, salary, qualification, leave, and payroll data. The core objective is **data modeling + analytical querying**, not application development.

The project demonstrates strong fundamentals in:

* Database design
* Normalization
* Foreign key relationships
* Business-driven SQL analysis

This is a **pure SQL analytics project**, suitable for data analyst / business analyst roles.

---

## Problem Statement

Organizations need a structured way to:

* Track employees and job roles
* Manage salaries and bonuses
* Monitor qualifications and leave patterns
* Analyze payroll and compensation trends

The goal of this project is to design a normalized database and answer **real-world HR and payroll business questions using SQL**.

---

## Database Schema

The EMS database consists of **six interrelated tables**:

### 1. JobDepartment

Stores job roles and department-level details.

* Job_ID (PK)
* jobdept
* name (job role)
* description
* salaryrange

### 2. SalaryBonus

Stores salary and bonus details mapped to job roles.

* salary_ID (PK)
* Job_ID (FK)
* amount
* annual
* bonus

### 3. Employee

Stores employee master data.

* emp_ID (PK)
* firstname, lastname
* gender, age
* contact_add
* emp_email (UNIQUE)
* emp_pass
* Job_ID (FK)

### 4. Qualification

Stores employee qualification and position history.

* QualID (PK)
* Emp_ID (FK)
* Position
* Requirements
* Date_In

### 5. Leaves

Tracks employee leave records.

* leave_ID (PK)
* emp_ID (FK)
* date
* reason

### 6. Payroll

Stores payroll processing information.

* payroll_ID (PK)
* emp_ID (FK)
* job_ID (FK)
* salary_ID (FK)
* leave_ID (FK)
* date
* report
* total_amount

All tables are connected using **foreign key constraints with appropriate cascading rules** to ensure data integrity.

---

## Key SQL Concepts Used

* Database & table creation (DDL)
* Primary and foreign keys
* Cascading DELETE and UPDATE rules
* Joins (INNER, LEFT)
* Aggregations (COUNT, SUM, AVG, MIN, MAX)
* GROUP BY and ORDER BY
* Date functions
* Business-focused analytical queries

---

## Business Analysis Performed

### 1. Employee Insights

* Total unique employees in the system
* Department-wise employee distribution
* Average salary per department
* Top 5 highest-paid employees
* Total salary expenditure

### 2. Job Role & Department Analysis

* Number of job roles
* Salary range per department (min / max / avg)
* Highest-paying job roles
* Department-wise salary allocation

### 3. Qualification Analysis

* Employees with at least one qualification
* Positions requiring the most qualifications
* Employees with the highest number of qualifications

### 4. Leave & Absence Patterns

* Year with maximum leaves taken
* Average leaves per employee by department
* Employees with the most leaves
* Company-wide leave count
* Correlation between leave days and payroll amounts

### 5. Payroll & Compensation Analysis

* Monthly payroll processing trends
* Average bonus per department
* Departments with highest total bonuses
* Average net payroll amount after leave deductions

---

## Sample Insights

* Certain departments consume a disproportionately high share of payroll
* Leave frequency varies significantly by department
* Bonus allocation is uneven and role-driven
* Higher leave counts directly impact net payroll amounts

---

## Tools & Technologies

* **SQL (MySQL)**
* Relational Database Design
* Analytical Query Writing

---

## How to Run

1. Create the database

   ```sql
   CREATE DATABASE EMS;
   USE EMS;
   ```
2. Execute table creation scripts in order
3. Insert data (sample or real)
4. Run analytical queries

---

## Project Structure

```
├── EMS_SQL_Project.sql
├── README.md
```

---

## Author

**K. Akash**
Data Analyst | Fresher (2025 Graduate)

---

## Disclaimer

This project is built for **learning and portfolio purposes**. The data structure represents a hypothetical organization and does not reflect any real company.
