INSERT INTO Departments VALUES
(1, 'HR', 'Bangalore'),
(2, 'IT', 'Hyderabad'),
(3, 'Finance', 'Mumbai'),
(4, 'Sales', 'Delhi'),
(5, 'Marketing', 'Pune');
INSERT INTO Employees VALUES
(101, 'Amit', 'Sharma', 'Male', 90000, '2020-01-15', 2, NULL),
(102, 'Priya', 'Verma', 'Female', 85000, '2019-03-10', 1, NULL),
(103, 'Rahul', 'Mehta', 'Male', 70000, '2021-07-22', 2, 101),
(104, 'Sneha', 'Iyer', 'Female', 65000, '2022-05-18', 3, 102),
(105, 'Arjun', 'Reddy', 'Male', 72000, '2020-11-11', 4, 101),
(106, 'Neha', 'Kapoor', 'Female', 68000, '2021-09-09', 5, 102),
(107, 'Vikram', 'Singh', 'Male', 95000, '2018-12-01', 3, NULL),
(108, 'Pooja', 'Nair', 'Female', 60000, '2023-02-14', 4, 105),
(109, 'Karan', 'Patel', 'Male', 75000, '2019-06-25', 5, 106),
(110, 'Meera', 'Joshi', 'Female', 80000, '2020-08-30', 1, 102);
INSERT INTO Projects VALUES
(201, 'AI Chatbot', 500000, '2023-01-01'),
(202, 'ERP Migration', 750000, '2022-06-15'),
(203, 'Cloud Upgrade', 600000, '2023-03-10'),
(204, 'Marketing Campaign', 300000, '2023-04-01');
INSERT INTO EmployeeProjects VALUES
(101, 201, 120),
(103, 201, 90),
(105, 202, 100),
(107, 203, 150),
(108, 204, 80),
(109, 204, 70),
(110, 202, 95),
(104, 203, 60),
(106, 204, 85);
INSERT INTO Customers VALUES
(301, 'Rohan Enterprises', 'Mumbai', '2022-01-10'),
(302, 'Skyline Retail', 'Delhi', '2021-11-05'),
(303, 'TechNova', 'Bangalore', '2023-02-20'),
(304, 'Green Mart', 'Pune', '2022-08-18'),
(305, 'Urban Stores', 'Hyderabad', '2021-06-12');
INSERT INTO Products VALUES
(401, 'Laptop', 'Electronics', 75000),
(402, 'Phone', 'Electronics', 40000),
(403, 'Desk Chair', 'Furniture', 12000),
(404, 'Printer', 'Office Supplies', 15000),
(405, 'Tablet', 'Electronics', 30000);
INSERT INTO Orders VALUES
(501, 301, '2024-01-15', 115000),
(502, 302, '2024-02-20', 75000),
(503, 303, '2024-03-05', 40000),
(504, 304, '2024-03-18', 27000),
(505, 305, '2024-04-10', 90000);
INSERT INTO OrderDetails VALUES
(1, 501, 401, 1),
(2, 501, 404, 2),
(3, 502, 402, 1),
(4, 503, 402, 1),
(5, 504, 403, 2),
(6, 505, 405, 3);