# Expected Outputs

The tables below are derived from the supplied assessment data. Select and join rows are ordered by the solution file to make comparison deterministic. Decimal values retain two fractional digits. `NULL` is shown where an outer join has no matching row.

## Q01–Q10 — CREATE TABLE

| Q | Expected table(s) and columns in order |
|---|---|
| Q01 | `courses`: `course_id INT`, `course_name VARCHAR(100)`, `duration_months INT`, `course_fee DECIMAL(10,2)`. No constraints are specified. |
| Q02 | `patients`: `patient_id INT`, `patient_name VARCHAR(100)`, `age INT`, `gender VARCHAR(20)`, `city VARCHAR(50)`. No constraints are specified. |
| Q03 | `employees`: `employee_id INT PRIMARY KEY`, `employee_name VARCHAR(100)`, `department VARCHAR(50)`, `salary DECIMAL(10,2)`. |
| Q04 | `products`: `product_id INT PRIMARY KEY`, `product_name VARCHAR(100) NOT NULL`, `category VARCHAR(50)`, `price DECIMAL(10,2)`. |
| Q05 | `library_members`: `member_id INT PRIMARY KEY`, `member_name VARCHAR(100) NOT NULL`, `email VARCHAR(150) NOT NULL UNIQUE`, `phone VARCHAR(15)` nullable. |
| Q06 | `bank_accounts`: `account_id INT PRIMARY KEY`, `customer_name VARCHAR(100) NOT NULL`, `account_number VARCHAR(20) NOT NULL UNIQUE`, `balance DECIMAL(12,2)` nullable, `status VARCHAR(20) DEFAULT 'Active'`. |
| Q07 | `attendance`: `attendance_id INT PRIMARY KEY`, `employee_id INT NOT NULL`, `attendance_percentage DECIMAL(5,2) CHECK 0–100`, `attendance_status VARCHAR(20) DEFAULT 'Present'`. |
| Q08 | `customers`: `customer_id INT PRIMARY KEY`, `customer_name VARCHAR(100) NOT NULL`, `email VARCHAR(150) NOT NULL UNIQUE`. `orders`: `order_id INT PRIMARY KEY`, `customer_id INT NOT NULL` referencing customers, `order_amount DECIMAL(10,2) CHECK >= 0`, `order_status VARCHAR(20) DEFAULT 'Pending'`. |
| Q09 | `departments`: `department_id INT PRIMARY KEY`, `department_name VARCHAR(100) NOT NULL UNIQUE`, `location VARCHAR(100)` nullable. `employees`: `employee_id INT PRIMARY KEY`, `employee_name VARCHAR(100) NOT NULL`, `email VARCHAR(150) NOT NULL UNIQUE`, `department_id INT NOT NULL` referencing departments, `salary DECIMAL(10,2) CHECK >= 0`, `employment_status VARCHAR(20) DEFAULT 'Active'`. |
| Q10 | `students`: `student_id INT PRIMARY KEY`, `student_name VARCHAR(100) NOT NULL`, `email VARCHAR(150) NOT NULL UNIQUE`, `age INT CHECK >= 17`. `courses`: `course_id INT PRIMARY KEY`, `course_name VARCHAR(100) NOT NULL UNIQUE`, `duration_months INT CHECK > 0`. `enrollments`: `enrollment_id INT PRIMARY KEY`, required student/course foreign keys, `enrollment_status VARCHAR(20) DEFAULT 'Active'`, and unique `(student_id, course_id)`. |

The Q01–Q10 verification checks column types, nullability, defaults, key/constraint metadata, expected duplicate/null/FK/CHECK failures, and required default values. No additional key, constraint, or column is expected.

## Q11–Q15 — INSERT INTO

### Q11 — College Course Registration

| course_id | course_name | duration_months | course_fee |
|---:|---|---:|---:|
| 101 | Python Programming | 6 | 25000.00 |
| 102 | Data Science | 8 | 35000.00 |
| 103 | Machine Learning | 10 | 45000.00 |

### Q12 — Hospital Patient Registration

| patient_id | patient_name | age | gender | city |
|---:|---|---:|---|---|
| 201 | Arun Kumar | 35 | Male | Chennai |
| 202 | Priya Sharma | 29 | Female | Coimbatore |
| 203 | Karthik Raj | 42 | Male | Madurai |

### Q13 — Employee Salary Records

| employee_id | employee_name | department | salary |
|---:|---|---|---:|
| 301 | Meena Krishnan | HR | 42000.00 |
| 302 | Rahul Kumar | IT | 58000.00 |
| 303 | Divya Raj | Finance | 51000.00 |

### Q14 — Bank Account Registration

| account_id | customer_name | account_number | balance | status (default) |
|---:|---|---|---:|---|
| 401 | Suresh Kumar | ACC10001 | 25000.00 | Active |
| 402 | Anitha Devi | ACC10002 | 45000.00 | Active |
| 403 | Mohan Raj | ACC10003 | 18000.00 | Active |

### Q15 — Student Course Enrollment

**Students**

| student_id | student_name | email | age |
|---:|---|---|---:|
| 501 | Arun Prakash | arun@example.com | 20 |
| 502 | Kavya Devi | kavya@example.com | 19 |
| 503 | Rohit Kumar | rohit@example.com | 21 |

**Courses**

| course_id | course_name | duration_months |
|---:|---|---:|
| 601 | Python Programming | 6 |
| 602 | Data Science | 8 |

**Enrollments**

| enrollment_id | student_id | course_id | enrollment_status (default) |
|---:|---:|---:|---|
| 701 | 501 | 601 | Active |
| 702 | 502 | 601 | Active |
| 703 | 503 | 602 | Active |

## Q16–Q25 — SELECT

### Q16 — Find Active Employees

| employee_id | employee_name | department |
|---:|---|---|
| 101 | Arun | IT |
| 103 | Karthik | Finance |
| 104 | Meena | IT |

### Q17 — Find Employees from Selected Departments

| employee_name | department | salary |
|---|---|---:|
| Anitha | IT | 55000.00 |
| Deepak | Finance | 60000.00 |
| Naveen | IT | 52000.00 |

### Q18 — Find Products Within a Price Range

| product_name | price |
|---|---:|
| Keyboard | 1200.00 |
| Headphones | 3500.00 |
| Webcam | 4500.00 |

### Q19 — Find Customers by Name Pattern

| customer_id | customer_name |
|---:|---|
| 401 | Arun Kumar |
| 403 | Anitha |
| 405 | Ajay |

### Q20 — Find Employees Within Salary Range and Department

| employee_name | department | salary |
|---|---|---:|
| Suresh | IT | 65000.00 |
| Ganesh | Finance | 78000.00 |
| Lakshmi | Finance | 52000.00 |

### Q21 — Find Products by Category and Name Pattern

| product_name | category | price |
|---|---|---:|
| Laptop Pro 14 | Laptop | 75000.00 |
| Mobile Pro Max | Mobile | 65000.00 |

### Q22 — Find Orders Within Amount Range

| order_id | customer_name | total_amount |
|---:|---|---:|
| 701 | Arun | 4500.00 |
| 704 | Meena | 8500.00 |
| 706 | Divya | 3000.00 |

### Q23 — Find Customers by City and Name Pattern

| customer_id | customer_name | city |
|---:|---|---|
| 801 | Anitha | Chennai |
| 802 | Priya | Coimbatore |
| 805 | Divya | Coimbatore |

### Q24 — Find Employees Using Multiple Conditions

| employee_name | department | experience | salary |
|---|---|---:|---:|
| Karthik | IT | 5 | 72000.00 |
| Anjali | Data Science | 4 | 85000.00 |
| Kavya | Engineering | 7 | 78000.00 |

### Q25 — Find Suitable Products for a Promotion

| product_id | product_name | category | price |
|---:|---|---|---:|
| 1001 | Smart Watch | Electronics | 8500.00 |
| 1002 | Pro Keyboard | Accessories | 4500.00 |
| 1003 | Smart Monitor | Electronics | 28000.00 |
| 1006 | Smart Laptop | Computer | 48000.00 |

## Q26–Q35 — UPDATE

The following are complete expected **after** snapshots. Rows not eligible for an update retain their original values.

### Q26 — Correct Patient Contact Number

| patient_id | patient_name | age | city | contact_number |
|---:|---|---:|---|---|
| 1001 | Arun Kumar | 35 | Chennai | 9876543210 |
| 1002 | Priya Devi | 29 | Coimbatore | 9876543211 |
| 1003 | Karthik Raj | 42 | Madurai | 9876543212 |
| 1004 | Meena Sharma | 31 | Salem | 9876543213 |
| 1005 | Suresh Kumar | 48 | Trichy | 9876543214 |

### Q27 — Update Employee Department

| employee_id | employee_name | department |
|---:|---|---|
| 2001 | Ravi Kumar | Customer Success |
| 2002 | Anitha Raj | IT |
| 2003 | Suresh Babu | Customer Success |
| 2004 | Priya Sharma | HR |
| 2005 | Kavin Raj | Customer Success |
| 2006 | Divya Devi | Finance |

### Q28 — Increase Product Price

| product_id | product_name | category | price | stock |
|---:|---|---|---:|---:|
| 3001 | Aspire 5 | Laptop | 59400.00 | 12 |
| 3002 | Galaxy Tab | Tablet | 28000.00 | 20 |
| 3003 | IdeaPad Slim | Laptop | 66960.00 | 10 |
| 3004 | Wireless Mouse | Accessories | 900.00 | 45 |
| 3005 | VivoBook 15 | Laptop | 62640.00 | 15 |
| 3006 | USB Keyboard | Accessories | 1200.00 | 30 |

### Q29 — Update Delivery Charges

| order_id | total_amount | delivery_charge |
|---:|---:|---:|
| 4001 | 850.00 | 50.00 |
| 4002 | 1500.00 | 75.00 |
| 4003 | 3200.00 | 75.00 |
| 4004 | 6200.00 | 0.00 |
| 4005 | 5000.00 | 75.00 |
| 4006 | 750.00 | 50.00 |

### Q30 — Upgrade Customer Membership

| customer_id | customer_name | total_spent | membership | discount |
|---:|---|---:|---|---:|
| 5001 | Ravi Kumar | 92000.00 | Gold | 15.00 |
| 5002 | Anitha Devi | 48000.00 | Regular | 5.00 |
| 5003 | Suresh Raj | 76000.00 | Gold | 15.00 |
| 5004 | Priya Sharma | 68000.00 | Regular | 5.00 |
| 5005 | Kavin Kumar | 125000.00 | Gold | 15.00 |
| 5006 | Meena Raj | 75000.00 | Gold | 15.00 |

### Q31 — Update Library Book Availability

| book_id | book_title | category | available_copies |
|---:|---|---|---:|
| 6001 | Python Basics | Programming | 5 |
| 6002 | World History | History | 3 |
| 6003 | SQL Fundamentals | Database | 5 |
| 6004 | Operating Systems | Programming | 5 |
| 6005 | Indian Economy | Economics | 2 |
| 6006 | Database Design | Database | 5 |
| 6007 | Java Programming | Programming | 5 |

### Q32 — Update Employee Bonus

| employee_id | experience_years | salary | bonus |
|---:|---:|---:|---:|
| 7001 | 2 | 45000.00 | 0.00 |
| 7002 | 3 | 48000.00 | 4800.00 |
| 7003 | 5 | 62000.00 | 6200.00 |
| 7004 | 7 | 55000.00 | 0.00 |
| 7005 | 6 | 58000.00 | 5800.00 |
| 7006 | 4 | 52000.00 | 5200.00 |
| 7007 | 8 | 70000.00 | 0.00 |

### Q33 — Update Flight Status

| flight_id | flight_number | source_city | status |
|---:|---|---|---|
| 8001 | AI201 | Chennai | Delayed |
| 8002 | 6E405 | Coimbatore | Delayed |
| 8003 | SG312 | Madurai | Scheduled |
| 8004 | AI510 | Chennai | Boarding |
| 8005 | 6E720 | Coimbatore | Delayed |
| 8006 | SG450 | Trichy | Scheduled |
| 8007 | AI620 | Chennai | Delayed |

### Q34 — Update Employee Designation and Salary

| employee_id | employee_name | designation | experience_years | salary |
|---:|---|---|---:|---:|
| 9001 | Manoj Kumar | Senior Software Engineer | 6 | 72800.00 |
| 9002 | Priya Raj | Software Engineer | 3 | 52000.00 |
| 9003 | Sandeep Kumar | Senior Software Engineer | 7 | 78000.00 |
| 9004 | Kavitha Devi | Senior Software Engineer | 5 | 67200.00 |
| 9005 | Rahul Sharma | Technical Lead | 9 | 95000.00 |
| 9006 | Divya Kumar | Senior Software Engineer | 8 | 80640.00 |
| 9007 | Arun Raj | Software Engineer | 4 | 58000.00 |

### Q35 — Update Product Stock and Status

| product_id | product_name | category | stock_quantity | status |
|---:|---|---|---:|---|
| 10001 | Bluetooth Speaker | Electronics | 26 | In Stock |
| 10002 | Office Chair | Furniture | 5 | Low Stock |
| 10003 | Wireless Earbuds | Electronics | 28 | In Stock |
| 10004 | Laptop Bag | Accessories | 15 | In Stock |
| 10005 | USB Hub | Accessories | 24 | In Stock |
| 10006 | Study Table | Furniture | 7 | Low Stock |
| 10007 | Smart Watch | Electronics | 29 | In Stock |

## Q36–Q45 — Joins and Aggregations

### Q36 — INNER JOIN

| employee_name | department_name |
|---|---|
| Arun | IT |
| Priya | HR |
| Karthik | IT |
| Meena | Finance |
| Ravi | HR |

### Q37 — LEFT JOIN

| customer_name | order_id |
|---|---:|
| Arun | 1001 |
| Arun | 1002 |
| Priya | 1003 |
| Meena | 1004 |
| Ravi | NULL |

### Q38 — GROUP BY and COUNT

| department | employee_count |
|---|---:|
| Finance | 1 |
| HR | 1 |
| IT | 3 |

### Q39 — GROUP BY, COUNT and HAVING

| department | employee_count |
|---|---:|
| IT | 3 |

### Q40 — GROUP BY and SUM

| product_name | total_sales_amount |
|---|---:|
| Keyboard | 2500.00 |
| Laptop | 105000.00 |
| Mouse | 2700.00 |

### Q41 — GROUP BY, AVG and HAVING

| department | average_salary |
|---|---:|
| Finance | 70000.00 |
| IT | 75000.00 |

### Q42 — RIGHT JOIN

| employee_name | department_name |
|---|---|
| Anitha | IT |
| Deepak | IT |
| Bala | HR |
| Kavya | Finance |
| NULL | Sales |

### Q43 — LEFT JOIN, COUNT and SUM

| customer_name | order_count | total_spending |
|---|---:|---:|
| Arun | 2 | 6000.00 |
| Priya | 1 | 4200.00 |
| Meena | 1 | 1800.00 |
| Ravi | 0 | 0.00 |

### Q44 — INNER JOIN, GROUP BY, SUM and HAVING

| department_name | total_sales_amount |
|---|---:|
| IT | 58000.00 |
| Finance | 60000.00 |

### Q45 — FULL OUTER JOIN Equivalent

| customer_id | customer_name | order_id | order_amount |
|---:|---|---:|---:|
| NULL | NULL | 10003 | 2500.00 |
| 1001 | Arun | 10001 | 3000.00 |
| 1002 | Priya | 10002 | 4000.00 |
| 1002 | Priya | 10004 | 1500.00 |
| 1003 | Meena | NULL | NULL |
| 1004 | Ravi | NULL | NULL |
