# 👨‍💼 Employee Management System Using MySQL

**Project Level:** Beginner to Intermediate  
**Project Status:** Completed  
**Database:** Employee_Management_System  
**Database Language:** MySQL 8.0+  
**Domain:** Human Resources (HR) & Employee Analytics

---

## 📌 1. Project Overview

The **Employee Management System** is a SQL-based database project designed to efficiently manage employee-related information within an organization.

The project uses MySQL to store, organize, retrieve, and analyze employee details, job roles, department information, qualifications, salary structures, leave records, and payroll information.

The database consists of six interconnected tables connected through Primary Keys and Foreign Keys.

SQL queries are used to analyze employee distribution, salary expenditure, employee qualifications, leave patterns, and payroll performance to support effective HR management and data-driven decision-making.

---

## 🎯 2. Project Objectives

- Develop a structured relational database for employee management.
- Store and manage employee personal and professional information.
- Organize employee job roles and department details.
- Maintain salary, bonus, and payroll records.
- Track employee qualifications and job requirements.
- Monitor employee leave records and absence patterns.
- Analyze salary expenditure and payroll information.
- Generate meaningful business insights using SQL queries.

---

## 🛠️ 3. Tools & Technologies

| Tool / Technology | Purpose |
|---|---|
| MySQL 8.0+ | Relational Database Management |
| SQL | Data Extraction and Analysis |
| MySQL Workbench | Database Development |
| CSV | Dataset Storage and Import |
| GitHub | Project Documentation and Version Control |

---

## 📚 4. SQL Concepts Covered

- Database and Table Creation
- Primary Keys and Foreign Keys
- Unique Constraints
- Referential Integrity
- SELECT, WHERE and ORDER BY
- DISTINCT and LIMIT
- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- Aggregate Functions (COUNT, SUM, AVG, MAX)
- Subqueries
- EXISTS Operator
- CASE Statements
- String Functions
- Date Functions
- Data Import and Validation
- Business Data Analysis

---

## 🗄️ 5. Database Design

**Database Name:** `Employee_Management_System`

The database contains six interconnected tables.

| No. | Table Name | Description |
|---|---|---|
| 1 | Employee | Stores employee personal and contact information |
| 2 | JobDepartment | Maintains job roles, departments and salary ranges |
| 3 | Salary_Bonus | Stores salary, annual compensation and bonus details |
| 4 | Qualification | Maintains employee qualifications and job requirements |
| 5 | Leaves | Stores employee leave dates and reasons |
| 6 | Payroll | Maintains employee payroll and payment records |

---

## 🗺️ 6. Entity Relationship Diagram (ER Diagram)

The following Entity Relationship Diagram represents the database architecture of the Employee Management System.

It illustrates six interconnected tables, their Primary Keys (PK), Foreign Keys (FK), and relationships.

### Complete Database ER Diagram

## 🗺️ Entity Relationship Diagram

![Employee Management System ER Diagram](images/er.img.png)

### Database Relationships

| No. | Parent Table | Child Table | Relationship |
|---|---|---|---|
| 1 | JobDepartment | Employee | One-to-Many |
| 2 | JobDepartment | Salary_Bonus | One-to-Many |
| 3 | Employee | Qualification | One-to-Many |
| 4 | Employee | Leaves | One-to-Many |
| 5 | Employee | Payroll | One-to-Many |
| 6 | JobDepartment | Payroll | One-to-Many |
| 7 | Salary_Bonus | Payroll | One-to-Many |
| 8 | Leaves | Payroll | One-to-Many |

### Relationship Explanation

**1. JobDepartment → Employee**

One job department can have multiple employees. Each employee is assigned to a job through `JobID`.

**2. JobDepartment → Salary_Bonus**

One job department can have multiple salary and bonus records.

**3. Employee → Qualification**

One employee can have multiple qualification records. Each qualification belongs to an employee.

**4. Employee → Leaves**

One employee can have multiple leave records.

**5. Employee → Payroll**

One employee can have multiple payroll records over time.

**6. JobDepartment → Payroll**

One job department can be associated with multiple payroll records.

**7. Salary_Bonus → Payroll**

One salary record can be referenced by multiple payroll records.

**8. Leaves → Payroll**

A leave record can be associated with payroll information. The `LeaveID` in Payroll is nullable.

### Primary Keys and Foreign Keys

| Table | Primary Key | Foreign Keys |
|---|---|---|
| Employee | EmpID | JobID |
| JobDepartment | JobID | None |
| Salary_Bonus | SalaryID | JobID |
| Qualification | QualID | EmpID |
| Leaves | LeaveID | EmpID |
| Payroll | PayrollID | EmpID, JobID, SalaryID, LeaveID |

---

## 📂 7. Project Structure

```text
Employee-Management-System/
│
├── README.md
│
├── database/
│   └── Employee_Management_System.sql
│
├── data/
│   ├── Employee.csv
│   ├── JobDepartment.csv
│   ├── Qualification.csv
│   ├── Salary_Bonus.csv
│   ├── Leaves.csv
│   └── Payroll.csv
│
└── images/
    └── employee-management-er.png
```

---

## ⚙️ 8. Database Setup

### Step 1: Create Database

```sql
CREATE DATABASE Employee_Management_System;

USE Employee_Management_System;
```

### Step 2: Create Tables

**1. JobDepartment Table**

```sql
CREATE TABLE JobDepartment (
    JobID INT PRIMARY KEY,
    JobDept VARCHAR(50),
    Name VARCHAR(100),
    Description TEXT,
    SalaryRange VARCHAR(50)
);
```

**2. Salary_Bonus Table**

```sql
CREATE TABLE Salary_Bonus (
    SalaryID INT PRIMARY KEY,
    JobID INT,
    Amount DECIMAL(10,2),
    Annual DECIMAL(10,2),
    Bonus DECIMAL(10,2),

    CONSTRAINT fk_salary_job
    FOREIGN KEY (JobID)
    REFERENCES JobDepartment(JobID)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);
```

**3. Employee Table**

```sql
CREATE TABLE Employee (
    EmpID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Gender VARCHAR(10),
    Age INT,
    ContactAddress VARCHAR(100),
    EmpEmail VARCHAR(100) UNIQUE,
    EmpPass VARCHAR(50),
    JobID INT,

    CONSTRAINT fk_employee_job
    FOREIGN KEY (JobID)
    REFERENCES JobDepartment(JobID)
    ON DELETE SET NULL
    ON UPDATE CASCADE
);
```

**4. Qualification Table**

```sql
CREATE TABLE Qualification (
    QualID INT PRIMARY KEY,
    EmpID INT,
    Position VARCHAR(50),
    Requirements VARCHAR(255),
    Date_In DATE,

    CONSTRAINT fk_qualification_emp
    FOREIGN KEY (EmpID)
    REFERENCES Employee(EmpID)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);
```

**5. Leaves Table**

```sql
CREATE TABLE Leaves (
    LeaveID INT PRIMARY KEY,
    EmpID INT,
    `Date` DATE,
    Reason TEXT,

    CONSTRAINT fk_leave_emp
    FOREIGN KEY (EmpID)
    REFERENCES Employee(EmpID)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);
```

**6. Payroll Table**

```sql
CREATE TABLE Payroll (
    PayrollID INT PRIMARY KEY,
    EmpID INT,
    JobID INT,
    SalaryID INT,
    LeaveID INT,
    `Date` DATE,
    Report TEXT,
    TotalAmount DECIMAL(10,2),

    CONSTRAINT fk_payroll_emp
    FOREIGN KEY (EmpID)
    REFERENCES Employee(EmpID)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    CONSTRAINT fk_payroll_job
    FOREIGN KEY (JobID)
    REFERENCES JobDepartment(JobID)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    CONSTRAINT fk_payroll_salary
    FOREIGN KEY (SalaryID)
    REFERENCES Salary_Bonus(SalaryID)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    CONSTRAINT fk_payroll_leave
    FOREIGN KEY (LeaveID)
    REFERENCES Leaves(LeaveID)
    ON DELETE SET NULL
    ON UPDATE CASCADE
);
```

### Step 3: Verify Database Tables

```sql
SHOW TABLES;

DESC Employee;
DESC JobDepartment;
DESC Salary_Bonus;
DESC Qualification;
DESC Leaves;
DESC Payroll;
```

### Step 4: Import CSV Datasets

Import the six CSV files into their corresponding MySQL tables using MySQL Workbench Table Data Import Wizard.

Recommended import order:

1. JobDepartment.csv
2. Employee.csv
3. Salary_Bonus.csv
4. Qualification.csv
5. Leaves.csv
6. Payroll.csv

### Step 5: Verify Imported Records

```sql
SELECT * FROM Employee;

SELECT * FROM JobDepartment;

SELECT * FROM Salary_Bonus;

SELECT * FROM Qualification;

SELECT * FROM Leaves;

SELECT * FROM Payroll;
```

### Step 6: Count Records in Each Table

```sql
SELECT COUNT(*) AS Total_Employees
FROM Employee;

SELECT COUNT(*) AS Total_Departments
FROM JobDepartment;

SELECT COUNT(*) AS Total_Salary_Records
FROM Salary_Bonus;

SELECT COUNT(*) AS Total_Qualifications
FROM Qualification;

SELECT COUNT(*) AS Total_Leave_Records
FROM Leaves;

SELECT COUNT(*) AS Total_Payroll_Records
FROM Payroll;
```

---

## 📊 9. Business Questions & SQL Analysis

This project answers practical HR and employee management questions using SQL queries.

### Part 1: Employee Insights

**Q1. How many unique employees are currently in the system?**

```sql
SELECT
    COUNT(DISTINCT EmpID) AS Total_Employees
FROM Employee;
```

**Q2. Which departments have the highest number of employees?**

```sql
SELECT
    j.JobDept,
    COUNT(e.EmpID) AS Total_Emp_In_Dept
FROM Employee e
JOIN JobDepartment j
ON e.JobID = j.JobID
GROUP BY j.JobDept
ORDER BY Total_Emp_In_Dept DESC;
```

**Q3. What is the average salary per department?**

```sql
SELECT
    j.JobDept,
    ROUND(AVG(s.Amount), 2) AS Average_Salary
FROM JobDepartment j
JOIN Salary_Bonus s
ON j.JobID = s.JobID
GROUP BY j.JobDept
ORDER BY Average_Salary DESC;
```

**Q4. Who are the top five highest-paid employees?**

```sql
SELECT
    e.EmpID,
    CONCAT(e.FirstName, ' ', e.LastName) AS Employee_Name,
    j.JobDept,
    s.Amount AS Monthly_Salary
FROM Employee e
JOIN JobDepartment j
ON e.JobID = j.JobID
JOIN Salary_Bonus s
ON j.JobID = s.JobID
ORDER BY s.Amount DESC
LIMIT 5;
```

**Q5. What is the total salary expenditure across the company?**

```sql
SELECT
    SUM(Amount) AS Total_Salary_Expenditure
FROM Salary_Bonus;
```

### Part 2: Job Role and Department Analysis

**Q6. How many different job roles exist in each department?**

```sql
SELECT
    JobDept,
    COUNT(DISTINCT Name) AS Total_Job_Roles
FROM JobDepartment
GROUP BY JobDept
ORDER BY Total_Job_Roles DESC;
```

**Q7. Which job roles offer the highest salary?**

```sql
SELECT
    j.Name AS Job_Role,
    j.JobDept,
    s.Amount AS Monthly_Salary
FROM JobDepartment j
JOIN Salary_Bonus s
ON j.JobID = s.JobID
WHERE s.Amount = (
    SELECT MAX(Amount)
    FROM Salary_Bonus
);
```

**Q8. Which departments have the highest total salary allocation?**

```sql
SELECT
    j.JobDept,
    SUM(s.Amount) AS Total_Salary_Allocation
FROM JobDepartment j
JOIN Salary_Bonus s
ON j.JobID = s.JobID
GROUP BY j.JobDept
ORDER BY Total_Salary_Allocation DESC;
```

**Q9. Calculate the average minimum and maximum salary range per department.**

```sql
SELECT
    JobDept,

    ROUND(
        AVG(
            CAST(
                REPLACE(
                    SUBSTRING_INDEX(SalaryRange, '-', 1),
                    '$', ''
                ) AS DECIMAL(10,2)
            )
        ), 2
    ) AS Average_Min_Salary,

    ROUND(
        AVG(
            CAST(
                REPLACE(
                    SUBSTRING_INDEX(SalaryRange, '-', -1),
                    '$', ''
                ) AS DECIMAL(10,2)
            )
        ), 2
    ) AS Average_Max_Salary

FROM JobDepartment
GROUP BY JobDept;
```

### Part 3: Qualification and Skills Analysis

**Q10. How many employees have at least one qualification listed?**

```sql
SELECT
    COUNT(DISTINCT EmpID) AS Employees_With_Qualifications
FROM Qualification;
```

**Q11. Which positions require the most qualifications?**

```sql
SELECT
    Position,
    COUNT(QualID) AS Total_Qualifications
FROM Qualification
GROUP BY Position
ORDER BY Total_Qualifications DESC;
```

**Q12. Which employees have the highest number of qualifications?**

```sql
SELECT
    e.EmpID,
    CONCAT(e.FirstName, ' ', e.LastName) AS Employee_Name,
    COUNT(q.QualID) AS Total_Qualifications
FROM Employee e
JOIN Qualification q
ON e.EmpID = q.EmpID
GROUP BY e.EmpID, e.FirstName, e.LastName
ORDER BY Total_Qualifications DESC;
```

### Part 4: Leave and Absence Analysis

**Q13. Which year had the most employees taking leaves?**

```sql
SELECT
    YEAR(`Date`) AS Leave_Year,
    COUNT(DISTINCT EmpID) AS Total_Employees
FROM Leaves
GROUP BY YEAR(`Date`)
ORDER BY Total_Employees DESC;
```

**Q14. What is the average number of leave records per employee in each department?**

```sql
SELECT
    j.JobDept,
    ROUND(
        COUNT(l.LeaveID) / COUNT(DISTINCT e.EmpID),
        2
    ) AS Average_Leave_Records
FROM Employee e
JOIN JobDepartment j
ON e.JobID = j.JobID
LEFT JOIN Leaves l
ON e.EmpID = l.EmpID
GROUP BY j.JobDept
ORDER BY Average_Leave_Records DESC;
```

**Q15. Which employees have taken the most leaves?**

```sql
SELECT
    e.EmpID,
    CONCAT(e.FirstName, ' ', e.LastName) AS Employee_Name,
    COUNT(l.LeaveID) AS Total_Leaves
FROM Employee e
JOIN Leaves l
ON e.EmpID = l.EmpID
GROUP BY e.EmpID, e.FirstName, e.LastName
ORDER BY Total_Leaves DESC;
```

**Q16. What is the total number of leave records across the company?**

```sql
SELECT
    COUNT(LeaveID) AS Total_Leave_Records
FROM Leaves;
```

**Q17. How do leave records compare with payroll amounts?**

```sql
SELECT
    e.EmpID,
    CONCAT(e.FirstName, ' ', e.LastName) AS Employee_Name,
    COALESCE(l.Total_Leaves, 0) AS Total_Leaves,
    COALESCE(p.Total_Payroll, 0) AS Total_Payroll_Amount
FROM Employee e

LEFT JOIN (
    SELECT
        EmpID,
        COUNT(LeaveID) AS Total_Leaves
    FROM Leaves
    GROUP BY EmpID
) l
ON e.EmpID = l.EmpID

LEFT JOIN (
    SELECT
        EmpID,
        SUM(TotalAmount) AS Total_Payroll
    FROM Payroll
    GROUP BY EmpID
) p
ON e.EmpID = p.EmpID

ORDER BY Total_Leaves DESC;
```

### Part 5: Payroll and Compensation Analysis

**Q18. What is the total monthly payroll processed?**

```sql
SELECT
    DATE_FORMAT(`Date`, '%Y-%m') AS Payroll_Month,
    SUM(TotalAmount) AS Total_Monthly_Payroll
FROM Payroll
GROUP BY DATE_FORMAT(`Date`, '%Y-%m')
ORDER BY Payroll_Month;
```

**Q19. What is the average bonus given per department?**

```sql
SELECT
    j.JobDept,
    ROUND(AVG(s.Bonus), 2) AS Average_Bonus
FROM JobDepartment j
JOIN Salary_Bonus s
ON j.JobID = s.JobID
GROUP BY j.JobDept
ORDER BY Average_Bonus DESC;
```

**Q20. Which department receives the highest total bonuses?**

```sql
SELECT
    j.JobDept,
    SUM(s.Bonus) AS Total_Bonus
FROM JobDepartment j
JOIN Salary_Bonus s
ON j.JobID = s.JobID
GROUP BY j.JobDept
ORDER BY Total_Bonus DESC;
```

**Q21. What is the average payroll amount after considering leave deductions?**

```sql
SELECT
    ROUND(AVG(TotalAmount), 2) AS Average_Payroll_Amount
FROM Payroll;
```

---

## 💡 10. Key Business Insights

Based on the analysis presented in the project, the following business insights were identified.

| Analysis Area | Key Finding |
|---|---|
| Employee Distribution | Finance and IT had 9 employees each. |
| Highest-Paid Employees | The top five employee salary records were identified. |
| Highest Salary Role | Finance Director had the highest monthly salary of ₹72,000. |
| Employee Qualifications | 60 employees had qualification records. |
| Leave Analysis | 2024 recorded 60 employees with leave records. |
| Monthly Payroll | April 2024 payroll totalled ₹27,78,000. |
| Highest Average Bonus | Legal department recorded an average bonus of ₹13,300. |
| Lowest Average Bonus | HR department recorded an average bonus of ₹8,171.43. |

*These findings reflect the results documented in the project presentation.*

---

## 📈 11. Recommendations

- Maintain a centralized database for employee information.
- Regularly update employee details and departmental assignments.
- Monitor salary and bonus allocations to improve compensation management.
- Maintain updated employee qualification and skill records.
- Track leave records regularly to improve absence management.
- Review monthly payroll expenditure for better financial planning.
- Use SQL reports to support HR planning and decision-making.

---

## 🏁 12. Conclusion

Successfully developed an Employee Management System using MySQL to organize and analyze employee-related information.

The project demonstrates:

- Creation of six interconnected relational database tables.
- Implementation of Primary Keys and Foreign Keys.
- Importing and managing multiple CSV datasets.
- Retrieving information using SQL JOIN operations.
- Performing employee, department, salary and bonus analysis.
- Analyzing employee qualifications and leave records.
- Evaluating monthly payroll and compensation information.

This project provided practical experience in relational database design, SQL query development, and business-oriented HR analytics.

---

## ⚠️ 13. Challenges & Learning Experience

- Creating proper relationships between six tables.
- Implementing Primary Keys and Foreign Keys.
- Writing complex SQL JOIN queries.
- Managing multiple CSV datasets.
- Handling duplicate employee records using UNIQUE constraints.
- Performing aggregation and grouping operations.
- Analyzing payroll and leave information using SQL.
- Developing meaningful business insights from relational data.

---

## 🚀 14. Future Improvements

- Develop an interactive HR Analytics Dashboard using Power BI.
- Analyze employee salary trends over time.
- Create employee performance and department dashboards.
- Develop employee attrition analysis.
- Automate monthly payroll reports.
- Integrate Python for advanced employee data analysis.
- Implement secure authentication and role-based access.

---

## 👨‍💻 15. About the Author

**Mundru Veda Vedya Ram**

B.Tech Graduate | Computer Science and Engineering (Data Science) | Aspiring Data Analyst

Passionate about Data Analytics, SQL, Python, and Business Intelligence. Interested in transforming raw data into meaningful insights and solving real-world business problems through data-driven decision-making.

### Connect With Me

- **LinkedIn:** [Mundru Veda Vedya Ram](https://www.linkedin.com/in/mvvram/)
- **GitHub:** [vedavedyaram](https://github.com/vedavedyaram)

---

## ⭐ Support & Feedback

If you find this project useful:

- ⭐ Star this repository.
- 🍴 Fork the repository.
- 💬 Share your feedback and suggestions.
- 🤝 Connect with me for collaboration.

---

**Turning Employee Data into Meaningful Business Insights.**

**Created by Mundru Veda Vedya Ram | MySQL | SQL | Employee Analytics | HR Analytics**
