create database Employee_Management_System;
USE Employee_Management_System;

# Table 1: JobDepartment   #

CREATE TABLE JobDepartment(
    JobID INT PRIMARY KEY,
    JobDept VARCHAR(50),
    Name VARCHAR(100),
    Description TEXT,
    SalaryRange VARCHAR(50));

DESC JobDepartment;

#   Table 2: Salary_Bonus   #


-- Table 2: Salary_Bonus

CREATE TABLE Salary_Bonus(
    SalaryID INT PRIMARY KEY,
    JobID INT,
    Amount DECIMAL(10,2),
    Annual DECIMAL(10,2),
    Bonus DECIMAL(10,2),
    CONSTRAINT fk_salary_job
    FOREIGN KEY (JobID)
    REFERENCES JobDepartment(JobID)
    ON DELETE CASCADE
    ON UPDATE CASCADE);

DESC Salary_Bonus;



#   Table 3: Employee    #

CREATE TABLE Employee(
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
    ON UPDATE CASCADE);



#    Table 4: Qualification   #

CREATE TABLE Qualification(
    QualID INT PRIMARY KEY,
    EmpID INT,
    Position VARCHAR(50),
    Requirements VARCHAR(255),
    Date_In DATE,
    CONSTRAINT fk_qualification_emp
    FOREIGN KEY (EmpID)
    REFERENCES Employee(EmpID)
    ON DELETE CASCADE
    ON UPDATE CASCADE);
    
    
    
#    Table 5: Leaves  #

CREATE TABLE Leaves(
    LeaveID INT PRIMARY KEY,
    EmpID INT,
    `Date` DATE,
    Reason TEXT,
    CONSTRAINT fk_leave_emp
    FOREIGN KEY (EmpID)
    REFERENCES Employee(EmpID)
    ON DELETE CASCADE
    ON UPDATE CASCADE);
    
    
    
#     Table 6: Payroll    #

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
    ON UPDATE CASCADE);

show tables;
-------------------------------------------------------------------------------------------------------------------------------
#   Display All Records from All Tables   #

select * from JobDepartment;

select * from Salary_Bonus;	

select * from Employee;

select * from Qualification;

select * from Leaves;

select * from Payroll;
-----------------------------------------------------------------------------------------------------------------------------

#   checking the  total records of  all the  tables  #

select count(*) as total_jobdepartment from jobdepartment;

select count(*) as total_salarybonus from salary_bonus;

select count(*) as total_employees from employee;

select count(*) as total_qualifications from qualification;

select count(*) as total_leaves from leaves;

select count(*) as total_payroll from payroll;

-------------------------------------------------------------------------------------------------------------------------------------------------

# Analysing the  Questions for below  Data  #
# EMPLOYEE INSIGHTS #
 
# 1.How many unique employees are currently in the system? #
select count(distinct EmpID) as Total_Emp from Employee;

# 2.Which departments have the highest number of employees? #

select
    j.jobdept,
    count(e.empid) as Total_Emp_In_Dept
from employee e
join jobdepartment j
on e.jobid = j.jobid
group by j.jobdept
order by Total_Emp_In_Dept desc;

# 3.What is the average salary per department? #
select
    j.jobdept,round(avg(s.amount),1) as average_salary
from jobdepartment j
join salary_bonus s
on j.jobid = s.jobid
group by j.jobdept
order by average_salary desc;

# 4.Who are the top 5 highest-paid employees?  #

select
    e.empid,
    concat(e.firstname, ' ', e.lastname) as employee_name,
    j.jobdept,
    s.amount as monthly_salary
from employee e
join jobdepartment j
    on e.jobid = j.jobid
join salary_bonus s
    on j.jobid = s.jobid
order by s.amount desc limit 5;

# 5.What is the total salary expenditure across the company? #
select sum(amount) as total_salary_expenditure from salary_bonus;

---------------------------------------------------------------------------------------------------------------------------------------------------

# JOB ROLE AND DEPARTMENT ANALYSIS #
# 1.How many different job roles exist in each department? #
select jobdept,count(distinct name) as Total_Job_Roles from jobdepartment group by jobdept order by Total_Job_Roles desc;

# 2.What is the average salary range per department? #
select
    jobdept,
    round(avg(cast(replace(substring_index(salaryrange, '-', 1), '$', '') as decimal(10,2))), 2) as average_min_salary,
    round(avg(cast(replace(substring_index(salaryrange, '-', -1), '$', '') as decimal(10,2))), 2) as average_max_salary
from jobdepartment
group by jobdept;

# 3.Which job roles offer the highest salary #

select
    j.name as job_role,
    j.jobdept,
    s.amount as monthly_salary
from jobdepartment j
join salary_bonus s
on j.jobid = s.jobid
where s.amount = (
    select max(amount)
    from salary_bonus);


# 4.Which departments have the highest total salary allocation? #

select
    j.jobdept,
    sum(s.amount) as total_salary_allocation
from jobdepartment j
join salary_bonus s
on j.jobid = s.jobid
group by j.jobdept
order by total_salary_allocation desc;
--------------------------------------------------------------------------------------------------------------------------------------------------
# QUALIFICATION AND SKILLS ANALYSIS #

# 1.How many employees have at least one qualification listed? #

select count(distinct empid) as employees_with_qualifications from qualification;

# 2.Which positions require the most qualifications? #

select position, count(qualid) as total_qualifications from qualification group by position order by total_qualifications desc;

# 3.Which employees have the highest number of qualifications? #

SELECT
    e.empid,
    concat(e.firstname, ' ', e.lastname) as employee_name,
    COUNT(q.qualid) AS total_qualifications
FROM employee e
JOIN qualification q
ON e.empid = q.empid
GROUP BY e.empid, e.firstname
ORDER BY total_qualifications DESC;

# 4. LEAVE AND ABSENCE PATTERNS #

# 1. Which year had the most employees taking leaves? #

select year(`date`) as leave_year,
count(distinct empid) as total_employees
from leaves
group by year(`date`)
order by total_employees desc;


# 2. What is the average number of leave days taken by its employees per department? #
select
    j.jobdept,
    round(count(l.leaveid) / count(distinct e.empid), 2) as average_leave_records
from employee e
join jobdepartment j
on e.jobid = j.jobid
left join leaves l
on e.empid = l.empid
group by j.jobdept
order by average_leave_records desc;

# 3. Which employees have taken the most leaves? #
select
    e.empid,
    concat(e.firstname, ' ', e.lastname) as employee_name,
    count(l.leaveid) as total_leaves
from employee e
join leaves l
on e.empid = l.empid
group by e.empid, e.firstname, e.lastname
order by total_leaves desc;

# 4. What is the total number of leave days taken company-wide? #
select count(leaveid) as total_leave_records from leaves;

# 5. How do leave days correlate with payroll amounts? #
select
    e.empid,
    concat(e.firstname, ' ', e.lastname) as employee_name,
    coalesce(l.total_leaves, 0) as total_leaves,
    coalesce(p.total_payroll, 0) as total_payroll_amount
from employee e
left join (
    select empid, count(leaveid) as total_leaves
    from leaves
    group by empid
) l
on e.empid = l.empid
left join (
    select empid, sum(totalamount) as total_payroll
    from payroll
    group by empid
) p
on e.empid = p.empid
order by total_leaves desc;

------------------------------------------------------------------------------------------------------------------------------------------

# 5. PAYROLL AND COMPENSATION ANALYSIS #
# 1. What is the total monthly payroll processed? #

select
    date_format(`date`, '%Y-%m') as payroll_month,
    sum(totalamount) as total_monthly_payroll
from payroll
group by date_format(`date`, '%Y-%m')
order by payroll_month;

# 2. What is the average bonus given per department? #

select
    j.jobdept,
    round(avg(s.bonus), 2) as average_bonus
from jobdepartment j
join salary_bonus s
on j.jobid = s.jobid
group by j.jobdept
order by average_bonus desc;


# 3. Which department receives the highest total bonuses? #
select
    j.jobdept,
    sum(s.bonus) as total_bonus
from jobdepartment j
join salary_bonus s
on j.jobid = s.jobid
group by j.jobdept
order by total_bonus desc;

# 4. What is the average value of total_amount after considering leave deductions? #
select round(avg(totalamount), 2) as average_payroll_amount from payroll;


