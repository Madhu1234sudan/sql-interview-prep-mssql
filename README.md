# Enterprise Workforce and Sales Database

A structured Microsoft SQL Server project focused on mastering SQL concepts through real-world business scenarios, interview-oriented query practice, and enterprise-style relational database design.

This project simulates an enterprise environment involving:

- employees
- departments
- projects
- customers
- products
- orders
- sales analytics

The primary goal of this project is to strengthen SQL problem-solving skills for technical interviews and real-world data analysis.

## Project Objectives

- Practice SQL from beginner to advanced level
- Build strong understanding of relational database design
- Improve query writing and optimization skills
- Solve real-world business SQL problems
- Prepare for SQL technical interviews
- Learn analytical SQL thinking instead of syntax memorization

## Technologies Used

- Microsoft SQL Server (MSSQL)
- SQL Server Management Studio (SSMS)
- Visual Studio Code
- Git & GitHub

## Database Schema Overview

The project contains multiple related tables designed to simulate enterprise business operations.

### Tables Included

**HR & Workforce Management**
- Employees
- Departments
- Projects
- EmployeeProjects

**Sales & Customer Management**
- Customers
- Products
- Orders
- OrderDetails

## Key SQL Concepts Covered

### Fundamental SQL
- SELECT
- WHERE
- ORDER BY
- DISTINCT
- TOP

### Aggregate Functions

### Grouping & Filtering
- GROUP BY
- HAVING

### Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL JOIN
- SELF JOIN

### Intermediate SQL
- Subqueries
- Correlated Subqueries
- CASE Statements
- EXISTS
- UNION

### Advanced SQL
- Common Table Expressions (CTEs)
- Window Functions
  - ROW_NUMBER()
  - RANK()
  - DENSE_RANK()
  - LEAD() / LAG()

### Database Concepts
- Primary Keys
- Foreign Keys
- Relationship Mapping
- Normalization Basics
- Views
- Index Basics

## Database Relationships

The database demonstrates:

- One-to-Many Relationships
- Many-to-Many Relationships
- Self-Referencing Relationships

Examples:

- Employees belong to departments
- Employees work on multiple projects
- Customers place multiple orders
- Employees report to managers using SELF JOIN relationships

## Real-World Business Scenarios Practiced

- Employee hierarchy analysis
- Department salary reports
- Project allocation tracking
- Customer purchase analysis
- Sales reporting
- Product performance analysis
- Manager-employee relationships
- Business aggregation queries
- Analytical ranking problems
