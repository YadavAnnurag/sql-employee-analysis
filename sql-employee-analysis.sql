Create table departments (
 dept_id serial primary key,
 dept_name varchar(100) not null,
 location varchar(50)
);
Create table employees (
 emp_id serial primary key,
 emp_name varchar(100) not null,
 dept_id int REFERENCES departments(dept_id),
 salary numeric(10,2),
 city varchar(50),
 hire_date date,
 gender char(1)
 )
 insert into departments(dept_name, location) values
 ('Engineering','Bengaluru'),
 ('Sales','Mumbai'),
 ('Marketing','Delhi'),
 ('HR','Delhi'),
 ('Finance','Mumbai')
 
INSERT INTO employees(emp_name, dept_id, salary, city, hire_date, gender) VALUES
('Arjun Mehta',        1, 140000, 'Bengaluru', '2019-03-15', 'M'),
('Rohan Das',          1, 125000, 'Bengaluru', '2020-07-01', 'M'),
('Sneha Kapoor',       1, 115000, 'Delhi',     '2018-11-20', 'F'),
('Prateek Sharma',     1, 108000, 'Bengaluru', '2021-01-10', 'M'),
('Divya Nair',         1, 102000, 'Hyderabad', '2020-04-25', 'F'),
('Karan Verma',        1,  98000, 'Bengaluru', '2019-09-30', 'M'),
('Anjali Rao',         1,  95000, 'Pune',      '2022-02-14', 'F'),
('Nikhil Joshi',       1,  91000, 'Bengaluru', '2021-06-17', 'M'),
('Pooja Iyer',         1,  87000, 'Chennai',   '2020-08-05', 'F'),
('Siddharth Menon',    1,  85000, 'Hyderabad', '2022-05-22', 'M'),
('Tanya Singh',        1,  80000, 'Bengaluru', '2021-11-03', 'F'),
('Rahul Bose',         1,  76000, 'Delhi',     '2023-01-16', 'M'),
('Meera Pillai',       1,  72000, 'Bengaluru', '2022-09-08', 'F'),
('Aditya Kumar',       1,  42000, 'Pune',      '2023-07-01', 'M'),
('Kavita Singh',       2,  82000, 'Mumbai',    '2018-06-10', 'F'),
('Ravi Chandran',      2,  77000, 'Chennai',   '2019-04-18', 'M'),
('Nisha Patel',        2,  72000, 'Delhi',     '2020-10-25', 'F'),
('Suresh Gupta',       2,  68000, 'Mumbai',    '2021-03-07', 'M'),
('Lalita Desai',       2,  64000, 'Hyderabad', '2019-08-14', 'F'),
('Manish Tiwari',      2,  60000, 'Pune',      '2022-01-20', 'M'),
('Deepa Krishnan',     2,  57000, 'Mumbai',    '2020-12-02', 'F'),
('Vijay Sharma',       2,  54000, 'Delhi',     '2021-07-19', 'M'),
('Anita Jain',         2,  50000, 'Mumbai',    '2022-06-30', 'F'),
('Rajesh Nair',        2,  46000, 'Bengaluru', '2023-02-11', 'M'),
('Swetha Reddy',       2,  34000, 'Hyderabad', '2023-08-01', 'F'),
('Tarun Joshi',        3,  90000, 'Delhi',     '2018-09-05', 'M'),
('Pallavi Mehta',      3,  82000, 'Mumbai',    '2019-05-23', 'F'),
('Gaurav Saxena',      3,  78000, 'Delhi',     '2020-03-11', 'M'),
('Ritika Batra',       3,  74000, 'Bengaluru', '2021-08-28', 'F'),
('Sameer Khan',        3,  70000, 'Mumbai',    '2019-11-15', 'M'),
('Priya Agarwal',      3,  65000, 'Delhi',     '2022-04-04', 'F'),
('Harish Malhotra',    3,  61000, 'Hyderabad', '2021-01-27', 'M'),
('Sunita Yadav',       3,  56000, 'Pune',      '2022-10-13', 'F'),
('Amit Chauhan',       3,  29000, 'Delhi',     '2023-06-19', 'M'),
('Rahul Gupta',        4,  68000, 'Delhi',     '2018-07-22', 'M'),
('Shweta Bansal',      4,  62000, 'Mumbai',    '2019-02-17', 'F'),
('Deepak Mishra',      4,  58000, 'Delhi',     '2020-09-09', 'M'),
('Ankita Sharma',      4,  55000, 'Bengaluru', '2021-05-30', 'F'),
('Pankaj Dubey',       4,  52000, 'Mumbai',    '2019-12-25', 'M'),
('Rekha Pillai',       4,  50000, 'Hyderabad', '2022-03-15', 'F'),
('Vivek Srivastava',   4,  46000, 'Delhi',     '2022-08-07', 'M'),
('Nandini Ghosh',      4,  38000, 'Pune',      '2023-04-01', 'F'),
('Priya Sharma',       5, 130000, 'Mumbai',    '2017-10-12', 'F'),
('Vikram Rao',         5, 110000, 'Mumbai',    '2018-04-20', 'M'),
('Leena Kulkarni',     5,  95000, 'Pune',      '2019-06-08', 'F'),
('Sandeep Ahluwalia',  5,  88000, 'Delhi',     '2020-02-29', 'M'),
('Asha Mathur',        5,  82000, 'Mumbai',    '2019-09-17', 'F'),
('Rishi Kapoor',       5,  75000, 'Bengaluru', '2021-04-12', 'M'),
('Madhuri Desai',      5,  68000, 'Mumbai',    '2022-07-25', 'F'),
('Chetan Bhatt',       5,  58000, 'Delhi',     '2023-03-10', 'M');

select * from employees
select count(*) from employees
select * from employees limit 10;

-- q1_dept_analysis.sql
select d.dept_name,
count(e.emp_id) AS total_employees,
Round(Avg(e.salary),2)As avg_salary,
max(e.salary) As max_salary
from employees e 
join departments d On e.dept_id = d.dept_id
group by d.dept_name
order by total_employees DESC;

-- q2_city_analysis.sql
SELECT city,
       COUNT(*)          AS employees,
       MIN(salary)       AS min_sal,
       MAX(salary)       AS max_sal,
       SUM(salary)       AS total_payroll
FROM employees
GROUP BY city
ORDER BY total_payroll DESC;


SELECT 
    d.dept_name                        AS department,
    COUNT(e.emp_id)                    AS total_employees,
    ROUND(AVG(e.salary), 2)            AS avg_salary,
    MIN(e.salary)                      AS min_salary,
    MAX(e.salary)                      AS max_salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name
ORDER BY total_employees DESC;


SELECT 
    city,
    COUNT(*)                           AS total_employees,
    MIN(salary)                        AS min_salary,
    MAX(salary)                        AS max_salary,
    SUM(salary)                        AS total_payroll,
    ROUND(AVG(salary), 2)              AS avg_salary
FROM employees
GROUP BY city
ORDER BY total_payroll DESC;



SELECT 
    e.emp_name                         AS employee_name,
    d.dept_name                        AS department,
    e.city,
    e.salary,
    e.gender,
    e.hire_date
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
ORDER BY e.salary DESC
LIMIT 5;

SELECT 
    e.emp_name                                      AS employee_name,
    d.dept_name                                     AS department,
    e.city,
    e.salary                                        AS employee_salary,
    ROUND((
        SELECT AVG(e2.salary)
        FROM employees e2
        WHERE e2.dept_id = e.dept_id
    ), 2)                                           AS dept_avg_salary,
    (e.salary - ROUND((
        SELECT AVG(e2.salary)
        FROM employees e2
        WHERE e2.dept_id = e.dept_id
    ), 2))                                          AS above_avg_by
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.dept_id = e.dept_id
)
ORDER BY d.dept_name, e.salary DESC;


SELECT 
    d.dept_name                                     AS department,
    COUNT(e.emp_id)                                 AS headcount,
    MIN(e.salary)                                   AS min_salary,
    MAX(e.salary)                                   AS max_salary,
    (MAX(e.salary) - MIN(e.salary))                 AS salary_range,
    ROUND(AVG(e.salary), 2)                         AS avg_salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name
HAVING COUNT(e.emp_id) > 5
ORDER BY salary_range DESC;