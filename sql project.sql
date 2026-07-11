#Employee and Salary Management System

create database management_system;

use management_system;

CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    job VARCHAR(30),
    dept VARCHAR(30),
    hire_date DATE);
    
INSERT INTO employee VALUES
(101,'Arun','Manager','HR','2021-05-10'),
(102,'Priya','Clerk','Finance','2022-01-15'),
(103,'Karthik','Analyst','IT','2020-08-20'),
(104,'Divya','Salesman','Sales','2023-02-11'),
(105,'Rahul','Analyst','IT','2021-11-25'),
(106,'Meena','Clerk','HR','2022-06-18'),
(107,'Vijay','Manager','Finance','2019-04-12'),
(108,'Anitha','Salesman','Sales','2023-01-05'),
(109,'Suresh','Analyst','IT','2020-09-30'),
(110,'Lakshmi','Clerk','HR','2022-10-14');

CREATE TABLE salary (
    emp_id INT,
    basic_salary INT,
    bonus INT,
    total_salary INT);
    
INSERT INTO salary VALUES
(101,60000,10000,70000),
(102,25000,3000,28000),
(103,45000,5000,50000),
(104,30000,4000,34000),
(105,47000,5000,52000),
(106,26000,2000,28000),
(107,65000,12000,77000),
(108,32000,3000,35000),
(109,48000,4000,52000),
(110,27000,3000,30000);    

desc employee;

desc salary;

select * from employee;

select * from salary;

SELECT emp_name, job FROM Employee;

SELECT * FROM employee WHERE emp_id= 110;

SELECT * FROM employee WHERE hire_date > '2023-01-01';

SELECT * FROM Salary WHERE basic_salary > 50000;

SELECT emp_id,basic_salary + total_salary + bonus AS grand_total FROM Salary;

SELECT * FROM Salary WHERE bonus > 2000;

select * from employee join salary;

select emp_name, total_salary from employee join salary;

select emp_name from employee join salary where total_salary>60000;

SELECT max(basic_salary) AS highest_salary FROM Salary;

SELECT MIN(basic_salary) AS lowest_salary FROM Salary;

SELECT AVG(basic_salary) AS average_salary FROM Salary;

SELECT COUNT(*) AS total_employees FROM Employee;

select total_salary as total_salary_paid_by_company from salary;

SELECT dept, COUNT(*) AS employee_count FROM Employee GROUP BY dept;

UPDATE salary SET basic_salary = basic_salary * 10/100;

UPDATE salary SET bonus = bonus + 1000;

DELETE FROM employee WHERE emp_id = 105;

DELETE FROM Salary WHERE emp_id = 105;