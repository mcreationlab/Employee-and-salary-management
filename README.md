# Employee and Salary Management System

A simple SQL project demonstrating core relational database concepts using two related tables: **Employee** and **Salary**. Built with MySQL syntax, this project covers table creation, data insertion, joins, aggregate functions, and DML operations.

## 📋 Overview

This project simulates a basic HR/payroll system for a company with departments like HR, Finance, IT, and Sales. It's designed as a hands-on SQL practice project covering everything from schema design to querying and data manipulation.

## 🗂️ Database Structure

**Database:** `management_system`

### `employee` table

| Column     | Type        | Description              |
|------------|-------------|---------------------------|
| emp_id     | INT (PK)    | Unique employee ID         |
| emp_name   | VARCHAR(50) | Employee name               |
| job        | VARCHAR(30) | Job title (Manager, Clerk, Analyst, Salesman) |
| dept       | VARCHAR(30) | Department (HR, Finance, IT, Sales) |
| hire_date  | DATE        | Date of joining            |

### `salary` table

| Column        | Type | Description                    |
|---------------|------|--------------------------------|
| emp_id        | INT  | References `employee.emp_id`   |
| basic_salary  | INT  | Base salary                     |
| bonus         | INT  | Bonus amount                    |
| total_salary  | INT  | Basic + allowances (pre-computed) |

Both tables are pre-populated with 10 sample employee records.

## 🔍 What's Included

The script (`sql_project.sql`) walks through:

- **Schema creation** — `CREATE DATABASE`, `CREATE TABLE`, `INSERT INTO`
- **Basic retrieval** — `SELECT *`, column-specific selects, `WHERE` filtering (by ID, date, salary threshold)
- **Computed columns** — calculating a grand total from salary components
- **Joins** — combining `employee` and `salary` data
- **Aggregate functions** — `MAX`, `MIN`, `AVG`, `COUNT`
- **Grouping** — employee count per department using `GROUP BY`
- **Data modification** — `UPDATE` statements (adjusting basic salary and bonus)
- **Data deletion** — `DELETE` statements (removing an employee record)

## ▶️ How to Run

1. Open MySQL Workbench, phpMyAdmin, or your preferred MySQL client.
2. Run the script top to bottom:
   ```bash
   mysql -u your_username -p < sql_project.sql
   ```
3. Explore the queries individually to see each concept in action.

## ⚠️ Notes

- The join queries (`employee join salary`) are unqualified joins without an `ON` condition — they produce a cross join. For a proper relational join, add `ON employee.emp_id = salary.emp_id`.
- The `UPDATE salary SET basic_salary = basic_salary * 10/100;` line reduces every basic salary to 10% of its original value — this looks like it may be intended as a 10% *raise* (`* 1.10`) rather than a reduction. Worth double-checking before running on real data.
- `DELETE FROM employee WHERE emp_id = 105;` and the matching `salary` delete will remove Rahul's records entirely — re-run the `INSERT` statements if you want to reset the sample data.

## 🛠️ Tech

- **SQL Dialect:** MySQL
- **Concepts covered:** DDL, DML, joins, aggregate functions, grouping

## 📄 License

Feel free to use and adapt this project for learning purposes.
