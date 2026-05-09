/* Question 1 — Basic SELECT + ORDER BY

From the Employees table:

Write a query to display:

employee_id
first_name
last_name
salary

Show the employees ordered by:

salary in descending order
first_name in ascending order *
 */

 SELECT  
	employee_id,
	first_name,
	last_name,
	salary
FROM Employees
ORDER BY salary DESC, first_name ASC

/* Question 2 — WHERE Clause + Filtering

From the Employees table:

Write a query to display:

first_name
last_name
salary
hire_date

Conditions:

salary greater than 70000
employees hired after '2020-01-01'

Order the results by hire_date ascending.*/

SELECT 
	first_name,
	last_name,
	salary,
	hire_date
FROM Employees
WHERE salary > 70000 AND hire_date >= '2020-01-01'
ORDER BY hire_date ASC

/* Question 3 — DISTINCT

From the Products table:

Write a query to display all unique product categories.

Requirements:

show only unique categories
sort alphabetically ascending */

SELECT DISTINCT category
FROM Products
ORDER BY  category ASC

/* Question 4 — Aggregate Function

From the Employees table:

Write a query to find:

highest salary
lowest salary
average salary

Output column names should be:

HighestSalary
LowestSalary
AverageSalary

Write the query.*/


SELECT 
	MAX(salary) as HigestSalary,
	Min(salary) as LowestSalary,
	AVG(salary) as AverageSalary
FROM Employees

/* Question 5 — GROUP BY

From the Employees table:

Write a query to display:

department_id
total number of employees
average salary

Group the results by department.

Output column names:

TotalEmployees
AverageSalary

Order by department_id ascending.*/

SELECT 
	department_id,
	count(employee_id) as TotalEmployees,
	AVG(salary) AS AverageSalary
FROM Employees
GROUP BY department_id
ORDER BY department_id ASC

/* Question 6 — HAVING Clause

From the Employees table:

Write a query to display:

department_id
average salary

Show only departments where:

average salary is greater than 75000

Order the results by average salary descending.

Write the query.*/

SELECT 
	department_id,
	AVG(salary) as AverageSalary
FROM Employees
GROUP BY department_id
HAVING AVG(salary) > 75000
ORDER BY AVG(salary) DESC

/* Question 7 — INNER JOIN

From the Employees and Departments tables:

Write a query to display:

employee first name
employee last name
department name
department location

Requirements:

use INNER JOIN
order by employee first name ascending

Write the query.*/

SELECT 
	e.first_name,
	e.last_name,
	d.department_name,
	d.location
FROM Employees AS e
INNER JOIN Departments AS d
	on e.department_id = d.department_id
ORDER BY e.first_name ASC

/* Question 8 — LEFT JOIN

From the Employees and EmployeeProjects tables:

Write a query to display:

employee_id
first_name
project_id
hours_worked

Requirements:

show ALL employees even if they are not assigned to projects
use LEFT JOIN
order by employee_id ascending

Write the query.*/

SELECT 
	e.employee_id,
	e.first_name,
	ep.project_id,
	ep.hours_worked
FROM Employees AS e 
LEFT JOIN EmployeeProjects AS ep
	ON e.employee_id = ep.employee_id
ORDER BY e.employee_id ASC

/* Question 9 — SELF JOIN

From the Employees table:

Write a query to display:

employee first name
employee last name
manager first name
manager last name

Requirements:

use SELF JOIN
employees without managers should also appear
order by employee first name ascending

Write the query. */

SELECT 
	e.first_name AS employee_first_name,
	e.last_name AS  employee_last_name,
	m.first_name AS manager_first_name,
	m.last_name AS  manager_last_name
FROM Employees AS e
LEFT join Employees AS m
on e.manager_id = m.employee_id
ORDER BY e.first_name

/* SELF JOIN Question 1 — Basic Manager Mapping

From the Employees table:

Write a query to display:

employee first name
employee last name
manager first name

Requirements:

show all employees
employees without managers should also appear
use SELF JOIN
order by employee first name ascending */

SELECT 
	e.first_name AS employee_first_name,
	e.last_name AS employee_last_name,
	m.first_name AS manager_first_name
FROM Employees AS e
LEFT JOIN Employees AS m
ON e.manager_id = m.employee_id
ORDER BY e.first_name

/* SELF JOIN Question 2

From the Employees table:

Write a query to display:

employee first name
employee salary
manager first name
manager salary

Requirements:

show only employees whose salary is greater than their manager's salary

This question is important because now you are comparing:

one employee row
with
another employee row

inside the same table.

Write the query. */

SELECT 
	e.first_name AS employee_first_name,
	e.salary AS employee_salary,
	m.first_name AS manager_first_name,
	m.salary AS  manager_salary
FROM Employees AS e
LEFT JOIN Employees m 
ON e.manager_id = m.employee_id
WHERE e.salary > m.salary

/* SELF JOIN Question 3

From the Employees table:

Write a query to display:

employee1 first name
employee2 first name
manager_id

Requirements:

both employees should report to the same manager
do not show duplicate pairs
do not compare employee with themselves

This is where SELF JOIN becomes real problem solving.

Hint:
You will join Employees table with itself again. */

SELECT 
	e1.first_name AS employee1,
	e2.first_name AS employee2,
	e1.manager_id
FROM Employees AS e1, Employees AS e2 
WHERE e1.manager_id = e2.manager_id
AND E1.employee_id < E2.employee_id


SELECT 
	e1.first_name AS employee1,
	e2.first_name AS employee2,
	e1.manager_id
FROM Employees AS e1
INNER JOIN Employees AS e2
	ON e1.manager_id = e2.manager_id
WHERE e1.employee_id < e2.employee_id