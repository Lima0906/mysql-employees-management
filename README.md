Overview

This project contains SQL scripts for managing an employee database with procedures for data retrieval and manipulation. The database stores employee information including their details, branches, and salaries.

Database Structure

Database Name
employee3

Tables

employee3 - Main employee table with the following columns:

e_id (INT, PRIMARY KEY): Employee ID

e_name (VARCHAR(50)): Employee name

branch (VARCHAR(50)): Department/branch name

branch_id (INT): Branch identifier

salary (INT): Employee salary

address (VARCHAR(100)): Employee address


Installation
bash
# Clone the repository
git clone https://github.com/Lima0906/mysql-employee-management.git

Sample Data

The database includes 15 sample employee records across various departments:

IT (4 employees)

HR (4 employees)

Finance (3 employees)

Marketing (3 employees)

Stored Procedures

1. getbranches()
sql
-- Retrieves all records from the employee3 table
CALL getbranches();

2. getdatas()
sql
-- Retrieves data from branch_table (requires branch_table to exist)
CALL getdatas();

3. employeecount() - Basic Version
sql
-- Demonstrates variable declaration and assignment
CALL employeecount();

4. employeecount() - Parameterized Version
sql
-- Counts employees by branch (IN parameter)
CALL employee('HR');
CALL employee('IT');

5. employeecount() - OUT Parameter Version
sql
-- Returns employee count for specific branch via OUT parameter
CALL employeecount('HR', @total);
SELECT @total;

6. IncrCounter() - INOUT Parameter Example
sql
-- Demonstrates INOUT parameter usage for counter increment
SET @counter = 5;
CALL IncrCounter(@counter, 2);
SELECT @counter; -- Returns 7
Usage Examples

Basic Queries
sql
-- Show all databases
SHOW DATABASES;

-- Use the employee database
USE employee3;

-- Show all tables
SHOW TABLES;

-- Select all employee records
SELECT * FROM employee3;

-- Count total employees
SELECT COUNT(e_id) FROM employee3;
Procedure Calls
sql
-- Get all employees
CALL getbranches();

-- Count IT department employees
CALL employee('IT');

-- Get HR count via OUT parameter
CALL employeecount('HR', @total);
SELECT @total;
Setup Instructions
Create the database:

sql

CREATE DATABASE employee3;
USE employee3;
Execute the table creation script

Insert sample data using the provided INSERT statements

Create the stored procedures as needed

Features


Employee data management across multiple branches

Parameterized stored procedures for data retrieval

Examples of IN, OUT, and INOUT parameters

Sample data for testing and demonstration


Requirements

MySQL database system

Appropriate permissions to create databases and procedures

Notes
Some procedures reference employee_data and branch_table which need to be created separately

Error handling included with DROP PROCEDURE IF EXISTS statements

Includes examples of variable declaration and parameter passing