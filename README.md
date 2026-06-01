🗃️ SQL Employee Database Analysis
A structured SQL project analyzing employee data across departments and cities using PostgreSQL. This project demonstrates core SQL skills including joins, aggregations, subqueries, filtering, and data summarization to extract real business insights from a relational dataset.

🛠️ Tools & Technologies
ToolPurposePostgreSQL 15Relational database enginepgAdmin 4GUI for writing and running SQL queriesSQLData querying and analysis

📁 Project Structure
├── screenshots/
│   ├── q1_dept_analysis.png
│   ├── q2_city_analysis.png
│   ├── q3_top5_earners.png
│   ├── q4_above_dept_avg.png
│   └── q5_salary_range_having.png
├── employee_insert_script.sql
└── README.md

🗂️ Database Schema
Table 1: departments
ColumnData TypeDescriptiondept_idSERIAL (PK)Unique department IDdept_nameVARCHAR(100)Department namelocationVARCHAR(50)City of department
Table 2: employees
ColumnData TypeDescriptionemp_idSERIAL (PK)Unique employee IDemp_nameVARCHAR(100)Full name of employeedept_idINT (FK)References departments(dept_id)salaryNUMERIC(10,2)Monthly salary in INRcityVARCHAR(50)City where employee is basedhire_dateDATEDate of joininggenderCHAR(1)M / F
Relationship: employees.dept_id → departments.dept_id

📊 Dataset Overview

Total Employees: 50
Departments: 5 (Engineering, Sales, Marketing, HR, Finance)
Cities: 6 (Bengaluru, Mumbai, Delhi, Hyderabad, Pune, Chennai)
Salary Range: ₹29,000 – ₹1,40,000
Hire Date Range: 2017 – 2023


🔍 SQL Queries & Descriptions
Query 1 — Department-wise Employee & Salary Analysis
File: queries/q1_dept_analysis.sql
Concepts used: JOIN, GROUP BY, COUNT, AVG, MIN, MAX, ORDER BY
Analyzes each department's headcount and salary statistics. Helps identify which departments are largest and best compensated.
sqlSELECT 
    d.dept_name,
    COUNT(e.emp_id)         AS total_employees,
    ROUND(AVG(e.salary), 2) AS avg_salary,
    MIN(e.salary)           AS min_salary,
    MAX(e.salary)           AS max_salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name
ORDER BY total_employees DESC;

Query 2 — City-wise Salary & Payroll Breakdown
File: queries/q2_city_analysis.sql
Concepts used: GROUP BY, COUNT, SUM, MIN, MAX, AVG, ORDER BY
Summarizes employee distribution and total payroll cost across all 6 cities. Useful for understanding geographic salary trends.
sqlSELECT 
    city,
    COUNT(*)              AS total_employees,
    MIN(salary)           AS min_salary,
    MAX(salary)           AS max_salary,
    SUM(salary)           AS total_payroll,
    ROUND(AVG(salary), 2) AS avg_salary
FROM employees
GROUP BY city
ORDER BY total_payroll DESC;

Query 3 — Top 5 Highest Paid Employees
File: queries/q3_top5_earners.sql
Concepts used: JOIN, ORDER BY DESC, LIMIT
Retrieves the 5 highest-earning employees with their department and city. Helps identify where top talent is concentrated.
sqlSELECT 
    e.emp_name,
    d.dept_name,
    e.city,
    e.salary,
    e.hire_date
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
ORDER BY e.salary DESC
LIMIT 5;

Query 4 — Employees Earning Above Their Department Average
File: queries/q4_above_dept_avg.sql
Concepts used: Correlated Subquery, WHERE, JOIN, ORDER BY
Uses a correlated subquery to compare each employee's salary against the average of their own department. A classic SQL interview pattern.
sqlSELECT 
    e.emp_name,
    d.dept_name,
    e.salary AS employee_salary,
    ROUND((SELECT AVG(e2.salary) FROM employees e2
           WHERE e2.dept_id = e.dept_id), 2) AS dept_avg_salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
WHERE e.salary > (
    SELECT AVG(e2.salary) FROM employees e2
    WHERE e2.dept_id = e.dept_id
)
ORDER BY d.dept_name, e.salary DESC;

Query 5 — Salary Range & Disparity by Department
File: queries/q5_salary_range_having.sql
Concepts used: GROUP BY, HAVING, MAX - MIN, COUNT, ORDER BY
Calculates the salary spread within each department. Uses HAVING to filter only departments with more than 5 employees — demonstrating the difference between WHERE and HAVING.
sqlSELECT 
    d.dept_name,
    COUNT(e.emp_id)                   AS headcount,
    MIN(e.salary)                     AS min_salary,
    MAX(e.salary)                     AS max_salary,
    (MAX(e.salary) - MIN(e.salary))   AS salary_range,
    ROUND(AVG(e.salary), 2)           AS avg_salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name
HAVING COUNT(e.emp_id) > 5
ORDER BY salary_range DESC;

💡 Key Business Insights
#Insight1Engineering is the largest department (14 employees) with the highest average salary (₹92,500)2Bengaluru has the highest total payroll (₹12,80,000) — driven by the Engineering concentration there3Finance holds 2 of the top 5 highest-paid positions despite being one of the smaller departments4Engineering has the widest salary range (₹98,000 gap) — indicating a big difference between juniors and seniors5HR has the lowest average salary (₹55,800) across all departments6Chennai has the fewest employees (2) but both earn above ₹55,000 — competitive pay in a small team

▶️ How to Run This Project
Prerequisites

PostgreSQL 15+ installed
pgAdmin 4 installed

Steps
1. Create the database
sqlCREATE DATABASE employee_db;
2. Create the tables
Run the two CREATE TABLE statements (for departments first, then employees) in pgAdmin's Query Tool.
3. Insert the data
Open employee_insert_script.sql in pgAdmin → press F5 to run. This inserts 5 departments and 50 employees.
4. Verify the data
sqlSELECT COUNT(*) FROM employees;    -- should return 50
SELECT COUNT(*) FROM departments;  -- should return 5
5. Run the analysis queries
Open each file in the queries/ folder in pgAdmin → press F5 to run.

📸 Query Results
Screenshots of all query outputs are available in the screenshots/ folder.

👤 Author
Your Name

GitHub: @YadavAnnurag
LinkedIn: [your-linkedin](https://www.linkedin.com/in/anurag-yadav-58530825a/)
