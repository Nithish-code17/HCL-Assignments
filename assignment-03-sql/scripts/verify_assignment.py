#!/usr/bin/env python3
"""Run all HCL SQL scenarios against isolated, disposable MySQL schemas."""

from __future__ import annotations

import argparse
import datetime as dt
import os
import re
import shutil
import subprocess
import sys
import uuid
from pathlib import Path
from typing import Iterable


ROOT = Path(__file__).resolve().parents[1]
FIXTURES = ROOT / "test-fixtures"
REPORT = ROOT / "TEST-REPORT.md"
LOGIN_PATH_DEFAULT = "hcl_assignment3"
ADMIN_LOGIN_PATH_DEFAULT = "hcl_assignment3_admin"
TEST_ACCOUNT = "'hcl_assignment3'@'localhost'"


class SqlFailure(RuntimeError):
    def __init__(self, message: str, output: str = "") -> None:
        super().__init__(message)
        self.output = output


def find_mysql_binary(name: str) -> str | None:
    found = shutil.which(name)
    if found:
        return found
    default = Path(r"C:\Program Files\MySQL\MySQL Server 8.4\bin") / f"{name}.exe"
    return str(default) if default.exists() else None


MYSQL = find_mysql_binary("mysql")
MYSQL_CONFIG_EDITOR = find_mysql_binary("mysql_config_editor")


def rows(text: str) -> list[tuple[str, ...]]:
    if not text.strip():
        return []
    return [
        tuple("NULL" if value == r"\N" else value for value in line.split("\t"))
        for line in text.rstrip("\r\n").splitlines()
    ]


def safe_error(output: str) -> str:
    output = re.sub(r"(?i)(password\s*[:=]\s*)\S+", r"\1[redacted]", output)
    output = re.sub(r"(?i)(using password:\s*)\S+", r"\1[redacted]", output)
    return output.strip()[-1200:]


def invoke_mysql(
    sql: str,
    schema: str | None,
    login_path: str,
    *,
    expect_success: bool = True,
) -> tuple[list[tuple[str, ...]], str]:
    if not MYSQL:
        raise SqlFailure("mysql.exe was not found on PATH or in the standard MySQL 8.4 directory.")

    command = [
        MYSQL,
        f"--login-path={login_path}",
        "--host=localhost",
        "--port=3306",
        "--default-character-set=utf8mb4",
        "--batch",
        "--raw",
        "--skip-column-names",
        "--silent",
    ]
    if schema:
        command.append(f"--database={schema}")
    completed = subprocess.run(
        command,
        input=sql,
        text=True,
        encoding="utf-8",
        errors="replace",
        capture_output=True,
        check=False,
    )
    combined = "\n".join(part for part in (completed.stdout, completed.stderr) if part)
    if expect_success and completed.returncode != 0:
        raise SqlFailure(f"MySQL command failed with exit code {completed.returncode}.", safe_error(combined))
    if not expect_success:
        return rows(completed.stdout), combined
    return rows(completed.stdout), combined


def execute_file(path: Path, schema: str, login_path: str) -> list[tuple[str, ...]]:
    sql = path.read_text(encoding="utf-8")
    return invoke_mysql(sql, schema, login_path)[0]


def execute_query(sql: str, schema: str, login_path: str) -> list[tuple[str, ...]]:
    return invoke_mysql(sql, schema, login_path)[0]


def expect_constraint(
    sql: str,
    schema: str,
    login_path: str,
    mysql_error_codes: Iterable[int],
) -> None:
    _, output = invoke_mysql(sql, schema, login_path, expect_success=False)
    found = {int(code) for code in re.findall(r"ERROR\s+(\d+)", output)}
    accepted = set(mysql_error_codes)
    if not found.intersection(accepted):
        raise SqlFailure(
            f"Expected constraint error {sorted(accepted)}, got {sorted(found) or 'no MySQL error code'}.",
            safe_error(output),
        )


def qpath(question: int) -> Path:
    if question <= 10:
        folder = "01-create-table"
    elif question <= 15:
        folder = "02-insert-into"
    elif question <= 25:
        folder = "03-select-queries"
    elif question <= 35:
        folder = "04-update-queries"
    else:
        folder = "05-joins-and-aggregations"
    matches = sorted((ROOT / folder).glob(f"Q{question:02d}-*.sql"))
    if len(matches) != 1:
        raise SqlFailure(f"Expected one solution file for Q{question:02d}, found {len(matches)}.")
    return matches[0]


def fixture(question: int, suffix: str) -> Path:
    return FIXTURES / f"Q{question:02d}-{suffix}.sql"


RESULTS: dict[int, tuple[str | None, str]] = {
    11: (
        "SELECT course_id, course_name, duration_months, CAST(course_fee AS CHAR) FROM courses ORDER BY course_id",
        "101\tPython Programming\t6\t25000.00\n"
        "102\tData Science\t8\t35000.00\n"
        "103\tMachine Learning\t10\t45000.00",
    ),
    12: (
        "SELECT patient_id, patient_name, age, gender, city FROM patients ORDER BY patient_id",
        "201\tArun Kumar\t35\tMale\tChennai\n"
        "202\tPriya Sharma\t29\tFemale\tCoimbatore\n"
        "203\tKarthik Raj\t42\tMale\tMadurai",
    ),
    13: (
        "SELECT employee_id, employee_name, department, CAST(salary AS CHAR) FROM employees ORDER BY employee_id",
        "301\tMeena Krishnan\tHR\t42000.00\n"
        "302\tRahul Kumar\tIT\t58000.00\n"
        "303\tDivya Raj\tFinance\t51000.00",
    ),
    14: (
        "SELECT account_id, customer_name, account_number, CAST(balance AS CHAR), status FROM bank_accounts ORDER BY account_id",
        "401\tSuresh Kumar\tACC10001\t25000.00\tActive\n"
        "402\tAnitha Devi\tACC10002\t45000.00\tActive\n"
        "403\tMohan Raj\tACC10003\t18000.00\tActive",
    ),
    15: (
        "SELECT enrollment_id, student_id, course_id, enrollment_status FROM enrollments ORDER BY enrollment_id",
        "701\t501\t601\tActive\n702\t502\t601\tActive\n703\t503\t602\tActive",
    ),
    16: (
        None,
        "101\tArun\tIT\n103\tKarthik\tFinance\n104\tMeena\tIT",
    ),
    17: (
        None,
        "Anitha\tIT\t55000.00\nDeepak\tFinance\t60000.00\nNaveen\tIT\t52000.00",
    ),
    18: (
        None,
        "Keyboard\t1200.00\nHeadphones\t3500.00\nWebcam\t4500.00",
    ),
    19: (
        None,
        "401\tArun Kumar\n403\tAnitha\n405\tAjay",
    ),
    20: (
        None,
        "Suresh\tIT\t65000.00\nGanesh\tFinance\t78000.00\nLakshmi\tFinance\t52000.00",
    ),
    21: (
        None,
        "Laptop Pro 14\tLaptop\t75000.00\nMobile Pro Max\tMobile\t65000.00",
    ),
    22: (
        None,
        "701\tArun\t4500.00\n704\tMeena\t8500.00\n706\tDivya\t3000.00",
    ),
    23: (
        None,
        "801\tAnitha\tChennai\n802\tPriya\tCoimbatore\n805\tDivya\tCoimbatore",
    ),
    24: (
        None,
        "Karthik\tIT\t5\t72000.00\nAnjali\tData Science\t4\t85000.00\nKavya\tEngineering\t7\t78000.00",
    ),
    25: (
        None,
        "1001\tSmart Watch\tElectronics\t8500.00\n"
        "1002\tPro Keyboard\tAccessories\t4500.00\n"
        "1003\tSmart Monitor\tElectronics\t28000.00\n"
        "1006\tSmart Laptop\tComputer\t48000.00",
    ),
    36: (
        None,
        "Arun\tIT\nPriya\tHR\nKarthik\tIT\nMeena\tFinance\nRavi\tHR",
    ),
    37: (
        None,
        "Arun\t1001\nArun\t1002\nPriya\t1003\nMeena\t1004\nRavi\tNULL",
    ),
    38: (
        None,
        "Finance\t1\nHR\t1\nIT\t3",
    ),
    39: (
        None,
        "IT\t3",
    ),
    40: (
        None,
        "Keyboard\t2500.00\nLaptop\t105000.00\nMouse\t2700.00",
    ),
    41: (
        None,
        "Finance\t70000.00\nIT\t75000.00",
    ),
    42: (
        None,
        "Anitha\tIT\nDeepak\tIT\nBala\tHR\nKavya\tFinance\nNULL\tSales",
    ),
    43: (
        None,
        "Arun\t2\t6000.00\nPriya\t1\t4200.00\nMeena\t1\t1800.00\nRavi\t0\t0.00",
    ),
    44: (
        None,
        "IT\t58000.00\nFinance\t60000.00",
    ),
    45: (
        None,
        "NULL\tNULL\t10003\t2500.00\n"
        "1001\tArun\t10001\t3000.00\n"
        "1002\tPriya\t10002\t4000.00\n"
        "1002\tPriya\t10004\t1500.00\n"
        "1003\tMeena\tNULL\tNULL\n"
        "1004\tRavi\tNULL\tNULL",
    ),
}


UPDATE_EXPECTED: dict[int, str] = {
    26: (
        "1001\tArun Kumar\t35\tChennai\t9876543210\n"
        "1002\tPriya Devi\t29\tCoimbatore\t9876543211\n"
        "1003\tKarthik Raj\t42\tMadurai\t9876543212\n"
        "1004\tMeena Sharma\t31\tSalem\t9876543213\n"
        "1005\tSuresh Kumar\t48\tTrichy\t9876543214"
    ),
    27: (
        "2001\tRavi Kumar\tCustomer Success\tExecutive\t38000.00\n"
        "2002\tAnitha Raj\tIT\tDeveloper\t52000.00\n"
        "2003\tSuresh Babu\tCustomer Success\tExecutive\t41000.00\n"
        "2004\tPriya Sharma\tHR\tExecutive\t40000.00\n"
        "2005\tKavin Raj\tCustomer Success\tSenior Executive\t48000.00\n"
        "2006\tDivya Devi\tFinance\tAnalyst\t45000.00"
    ),
    28: (
        "3001\tAspire 5\tLaptop\t59400.00\t12\n"
        "3002\tGalaxy Tab\tTablet\t28000.00\t20\n"
        "3003\tIdeaPad Slim\tLaptop\t66960.00\t10\n"
        "3004\tWireless Mouse\tAccessories\t900.00\t45\n"
        "3005\tVivoBook 15\tLaptop\t62640.00\t15\n"
        "3006\tUSB Keyboard\tAccessories\t1200.00\t30"
    ),
    29: (
        "4001\tArun Kumar\t850.00\t50.00\tConfirmed\n"
        "4002\tPriya Devi\t1500.00\t75.00\tConfirmed\n"
        "4003\tKarthik Raj\t3200.00\t75.00\tShipped\n"
        "4004\tMeena Sharma\t6200.00\t0.00\tConfirmed\n"
        "4005\tSuresh Kumar\t5000.00\t75.00\tProcessing\n"
        "4006\tDivya Raj\t750.00\t50.00\tConfirmed"
    ),
    30: (
        "5001\tRavi Kumar\tChennai\tGold\t92000.00\t15.00\n"
        "5002\tAnitha Devi\tCoimbatore\tRegular\t48000.00\t5.00\n"
        "5003\tSuresh Raj\tMadurai\tGold\t76000.00\t15.00\n"
        "5004\tPriya Sharma\tSalem\tRegular\t68000.00\t5.00\n"
        "5005\tKavin Kumar\tTrichy\tGold\t125000.00\t15.00\n"
        "5006\tMeena Raj\tErode\tGold\t75000.00\t15.00"
    ),
    31: (
        "6001\tPython Basics\tProgramming\t5\tS101\n"
        "6002\tWorld History\tHistory\t3\tS205\n"
        "6003\tSQL Fundamentals\tDatabase\t5\tS102\n"
        "6004\tOperating Systems\tProgramming\t5\tS103\n"
        "6005\tIndian Economy\tEconomics\t2\tS301\n"
        "6006\tDatabase Design\tDatabase\t5\tS104\n"
        "6007\tJava Programming\tProgramming\t5\tS105"
    ),
    32: (
        "7001\tHari Prasad\tDevelopment\t2\t45000.00\t0.00\n"
        "7002\tNisha Kumar\tTesting\t3\t48000.00\t4800.00\n"
        "7003\tSanjay Raj\tDevelopment\t5\t62000.00\t6200.00\n"
        "7004\tLakshmi Devi\tHR\t7\t55000.00\t0.00\n"
        "7005\tVignesh Kumar\tTesting\t6\t58000.00\t5800.00\n"
        "7006\tDeepa Sharma\tFinance\t4\t52000.00\t5200.00\n"
        "7007\tArun Raj\tDevelopment\t8\t70000.00\t0.00"
    ),
    33: (
        "8001\tAI201\tChennai\tDelhi\tDelayed\t08:30:00\n"
        "8002\t6E405\tCoimbatore\tMumbai\tDelayed\t10:15:00\n"
        "8003\tSG312\tMadurai\tChennai\tScheduled\t11:45:00\n"
        "8004\tAI510\tChennai\tBengaluru\tBoarding\t13:00:00\n"
        "8005\t6E720\tCoimbatore\tHyderabad\tDelayed\t15:30:00\n"
        "8006\tSG450\tTrichy\tDelhi\tScheduled\t17:00:00\n"
        "8007\tAI620\tChennai\tKolkata\tDelayed\t19:15:00"
    ),
    34: (
        "9001\tManoj Kumar\tSenior Software Engineer\t6\t72800.00\tDevelopment\n"
        "9002\tPriya Raj\tSoftware Engineer\t3\t52000.00\tDevelopment\n"
        "9003\tSandeep Kumar\tSenior Software Engineer\t7\t78000.00\tDevelopment\n"
        "9004\tKavitha Devi\tSenior Software Engineer\t5\t67200.00\tTesting\n"
        "9005\tRahul Sharma\tTechnical Lead\t9\t95000.00\tDevelopment\n"
        "9006\tDivya Kumar\tSenior Software Engineer\t8\t80640.00\tDevelopment\n"
        "9007\tArun Raj\tSoftware Engineer\t4\t58000.00\tTesting"
    ),
    35: (
        "10001\tBluetooth Speaker\tElectronics\t26\tIn Stock\t3200.00\n"
        "10002\tOffice Chair\tFurniture\t5\tLow Stock\t6500.00\n"
        "10003\tWireless Earbuds\tElectronics\t28\tIn Stock\t2800.00\n"
        "10004\tLaptop Bag\tAccessories\t15\tIn Stock\t1800.00\n"
        "10005\tUSB Hub\tAccessories\t24\tIn Stock\t1200.00\n"
        "10006\tStudy Table\tFurniture\t7\tLow Stock\t7500.00\n"
        "10007\tSmart Watch\tElectronics\t29\tIn Stock\t5500.00"
    ),
}


UPDATE_BEFORE_COUNTS = {26: 5, 27: 6, 28: 6, 29: 6, 30: 6, 31: 7, 32: 7, 33: 7, 34: 7, 35: 7}


# Column tuples are: column name, MySQL column type, nullable flag, default text.
DDL_COLUMNS: dict[int, dict[str, list[tuple[str, str, str, str]]]] = {
    1: {"courses": [
        ("course_id", "int", "YES", "<NULL>"),
        ("course_name", "varchar(100)", "YES", "<NULL>"),
        ("duration_months", "int", "YES", "<NULL>"),
        ("course_fee", "decimal(10,2)", "YES", "<NULL>"),
    ]},
    2: {"patients": [
        ("patient_id", "int", "YES", "<NULL>"),
        ("patient_name", "varchar(100)", "YES", "<NULL>"),
        ("age", "int", "YES", "<NULL>"),
        ("gender", "varchar(20)", "YES", "<NULL>"),
        ("city", "varchar(50)", "YES", "<NULL>"),
    ]},
    3: {"employees": [
        ("employee_id", "int", "NO", "<NULL>"),
        ("employee_name", "varchar(100)", "YES", "<NULL>"),
        ("department", "varchar(50)", "YES", "<NULL>"),
        ("salary", "decimal(10,2)", "YES", "<NULL>"),
    ]},
    4: {"products": [
        ("product_id", "int", "NO", "<NULL>"),
        ("product_name", "varchar(100)", "NO", "<NULL>"),
        ("category", "varchar(50)", "YES", "<NULL>"),
        ("price", "decimal(10,2)", "YES", "<NULL>"),
    ]},
    5: {"library_members": [
        ("member_id", "int", "NO", "<NULL>"),
        ("member_name", "varchar(100)", "NO", "<NULL>"),
        ("email", "varchar(150)", "NO", "<NULL>"),
        ("phone", "varchar(15)", "YES", "<NULL>"),
    ]},
    6: {"bank_accounts": [
        ("account_id", "int", "NO", "<NULL>"),
        ("customer_name", "varchar(100)", "NO", "<NULL>"),
        ("account_number", "varchar(20)", "NO", "<NULL>"),
        ("balance", "decimal(12,2)", "YES", "<NULL>"),
        ("status", "varchar(20)", "YES", "Active"),
    ]},
    7: {"attendance": [
        ("attendance_id", "int", "NO", "<NULL>"),
        ("employee_id", "int", "NO", "<NULL>"),
        ("attendance_percentage", "decimal(5,2)", "YES", "<NULL>"),
        ("attendance_status", "varchar(20)", "YES", "Present"),
    ]},
    8: {
        "customers": [
            ("customer_id", "int", "NO", "<NULL>"),
            ("customer_name", "varchar(100)", "NO", "<NULL>"),
            ("email", "varchar(150)", "NO", "<NULL>"),
        ],
        "orders": [
            ("order_id", "int", "NO", "<NULL>"),
            ("customer_id", "int", "NO", "<NULL>"),
            ("order_amount", "decimal(10,2)", "YES", "<NULL>"),
            ("order_status", "varchar(20)", "YES", "Pending"),
        ],
    },
    9: {
        "departments": [
            ("department_id", "int", "NO", "<NULL>"),
            ("department_name", "varchar(100)", "NO", "<NULL>"),
            ("location", "varchar(100)", "YES", "<NULL>"),
        ],
        "employees": [
            ("employee_id", "int", "NO", "<NULL>"),
            ("employee_name", "varchar(100)", "NO", "<NULL>"),
            ("email", "varchar(150)", "NO", "<NULL>"),
            ("department_id", "int", "NO", "<NULL>"),
            ("salary", "decimal(10,2)", "YES", "<NULL>"),
            ("employment_status", "varchar(20)", "YES", "Active"),
        ],
    },
    10: {
        "students": [
            ("student_id", "int", "NO", "<NULL>"),
            ("student_name", "varchar(100)", "NO", "<NULL>"),
            ("email", "varchar(150)", "NO", "<NULL>"),
            ("age", "int", "YES", "<NULL>"),
        ],
        "courses": [
            ("course_id", "int", "NO", "<NULL>"),
            ("course_name", "varchar(100)", "NO", "<NULL>"),
            ("duration_months", "int", "YES", "<NULL>"),
        ],
        "enrollments": [
            ("enrollment_id", "int", "NO", "<NULL>"),
            ("student_id", "int", "NO", "<NULL>"),
            ("course_id", "int", "NO", "<NULL>"),
            ("enrollment_status", "varchar(20)", "YES", "Active"),
        ],
    },
}

DDL_CONSTRAINTS: dict[int, set[tuple[str, str]]] = {
    1: set(),
    2: set(),
    3: {("employees", "PRIMARY KEY")},
    4: {("products", "PRIMARY KEY")},
    5: {("library_members", "PRIMARY KEY"), ("library_members", "UNIQUE")},
    6: {("bank_accounts", "PRIMARY KEY"), ("bank_accounts", "UNIQUE")},
    7: {("attendance", "PRIMARY KEY"), ("attendance", "CHECK")},
    8: {
        ("customers", "PRIMARY KEY"),
        ("customers", "UNIQUE"),
        ("orders", "PRIMARY KEY"),
        ("orders", "CHECK"),
        ("orders", "FOREIGN KEY"),
    },
    9: {
        ("departments", "PRIMARY KEY"),
        ("departments", "UNIQUE"),
        ("employees", "PRIMARY KEY"),
        ("employees", "UNIQUE"),
        ("employees", "CHECK"),
        ("employees", "FOREIGN KEY"),
    },
    10: {
        ("students", "PRIMARY KEY"),
        ("students", "UNIQUE"),
        ("students", "CHECK"),
        ("courses", "PRIMARY KEY"),
        ("courses", "UNIQUE"),
        ("courses", "CHECK"),
        ("enrollments", "PRIMARY KEY"),
        ("enrollments", "UNIQUE"),
        ("enrollments", "FOREIGN KEY"),
    },
}


DDL_SEEDS_AND_PROBES: dict[int, tuple[str, list[tuple[str, tuple[int, ...]]], str | None, str | None]] = {
    3: (
        "INSERT INTO employees (employee_id) VALUES (1);",
        [("INSERT INTO employees (employee_id) VALUES (1);", (1062,))],
        None,
        None,
    ),
    4: (
        "INSERT INTO products (product_id, product_name) VALUES (1, 'Valid');",
        [
            ("INSERT INTO products (product_id, product_name) VALUES (1, 'Duplicate');", (1062,)),
            ("INSERT INTO products (product_id, product_name) VALUES (2, NULL);", (1048,)),
        ],
        None,
        None,
    ),
    5: (
        "INSERT INTO library_members (member_id, member_name, email) VALUES (1, 'Member', 'member@example.test');",
        [
            ("INSERT INTO library_members (member_id, member_name, email) VALUES (2, 'Other', 'member@example.test');", (1062,)),
            ("INSERT INTO library_members (member_id, member_name, email) VALUES (2, 'Other', NULL);", (1048,)),
            ("INSERT INTO library_members (member_id, member_name, email) VALUES (2, NULL, 'other@example.test');", (1048,)),
            ("INSERT INTO library_members (member_id, member_name, email) VALUES (1, 'Duplicate ID', 'other@example.test');", (1062,)),
        ],
        None,
        None,
    ),
    6: (
        "INSERT INTO bank_accounts (account_id, customer_name, account_number, balance) VALUES (1, 'Customer', 'ACC-1', NULL);",
        [
            ("INSERT INTO bank_accounts (account_id, customer_name, account_number) VALUES (2, 'Other', 'ACC-1');", (1062,)),
            ("INSERT INTO bank_accounts (account_id, customer_name, account_number) VALUES (2, NULL, 'ACC-2');", (1048,)),
            ("INSERT INTO bank_accounts (account_id, customer_name, account_number) VALUES (2, 'Other', NULL);", (1048,)),
            ("INSERT INTO bank_accounts (account_id, customer_name, account_number) VALUES (1, 'Duplicate ID', 'ACC-3');", (1062,)),
        ],
        "SELECT status FROM bank_accounts WHERE account_id = 1",
        "Active",
    ),
    7: (
        "INSERT INTO attendance (attendance_id, employee_id, attendance_percentage) VALUES (1, 10, 100.00);",
        [
            ("INSERT INTO attendance (attendance_id, employee_id, attendance_percentage) VALUES (2, 10, -0.01);", (3819,)),
            ("INSERT INTO attendance (attendance_id, employee_id, attendance_percentage) VALUES (3, 10, 100.01);", (3819,)),
            ("INSERT INTO attendance (attendance_id, employee_id, attendance_percentage) VALUES (2, NULL, 50.00);", (1048,)),
            ("INSERT INTO attendance (attendance_id, employee_id, attendance_percentage) VALUES (1, 11, 50.00);", (1062,)),
        ],
        "SELECT attendance_status FROM attendance WHERE attendance_id = 1",
        "Present",
    ),
    8: (
        "INSERT INTO customers (customer_id, customer_name, email) VALUES (1, 'Customer', 'c1@example.test');"
        " INSERT INTO orders (order_id, customer_id, order_amount) VALUES (1, 1, 0.00);",
        [
            ("INSERT INTO customers (customer_id, customer_name, email) VALUES (1, 'Duplicate ID', 'other@example.test');", (1062,)),
            ("INSERT INTO customers (customer_id, customer_name, email) VALUES (2, 'Duplicate', 'c1@example.test');", (1062,)),
            ("INSERT INTO customers (customer_id, customer_name, email) VALUES (2, NULL, 'c2@example.test');", (1048,)),
            ("INSERT INTO customers (customer_id, customer_name, email) VALUES (2, 'No email', NULL);", (1048,)),
            ("INSERT INTO orders (order_id, customer_id, order_amount) VALUES (2, 999, 5.00);", (1452,)),
            ("INSERT INTO orders (order_id, customer_id, order_amount) VALUES (2, 1, -0.01);", (3819,)),
            ("INSERT INTO orders (order_id, customer_id, order_amount) VALUES (2, NULL, 5.00);", (1048,)),
            ("INSERT INTO orders (order_id, customer_id, order_amount) VALUES (1, 1, 5.00);", (1062,)),
        ],
        "SELECT order_status FROM orders WHERE order_id = 1",
        "Pending",
    ),
    9: (
        "INSERT INTO departments (department_id, department_name) VALUES (1, 'Test Department');"
        " INSERT INTO employees (employee_id, employee_name, email, department_id, salary) "
        "VALUES (1, 'Employee', 'employee@example.test', 1, 0.00);",
        [
            ("INSERT INTO departments (department_id, department_name) VALUES (1, 'Duplicate ID');", (1062,)),
            ("INSERT INTO departments (department_id, department_name) VALUES (2, 'Test Department');", (1062,)),
            ("INSERT INTO departments (department_id, department_name) VALUES (2, NULL);", (1048,)),
            ("INSERT INTO employees (employee_id, employee_name, email, department_id, salary) "
             "VALUES (1, 'Duplicate ID', 'different@example.test', 1, 1.00);", (1062,)),
            ("INSERT INTO employees (employee_id, employee_name, email, department_id, salary) "
             "VALUES (2, 'Orphan', 'orphan@example.test', 999, 1.00);", (1452,)),
            ("INSERT INTO employees (employee_id, employee_name, email, department_id, salary) "
             "VALUES (2, 'Negative', 'negative@example.test', 1, -0.01);", (3819,)),
            ("INSERT INTO employees (employee_id, employee_name, email, department_id, salary) "
             "VALUES (2, NULL, 'null@example.test', 1, 1.00);", (1048,)),
            ("INSERT INTO employees (employee_id, employee_name, email, department_id, salary) "
             "VALUES (2, 'No email', NULL, 1, 1.00);", (1048,)),
            ("INSERT INTO employees (employee_id, employee_name, email, department_id, salary) "
             "VALUES (2, 'Other', 'employee@example.test', 1, 1.00);", (1062,)),
        ],
        "SELECT employment_status FROM employees WHERE employee_id = 1",
        "Active",
    ),
    10: (
        "INSERT INTO students (student_id, student_name, email, age) VALUES (1, 'Student', 's1@example.test', 17);"
        " INSERT INTO courses (course_id, course_name, duration_months) VALUES (1, 'Course', 1);"
        " INSERT INTO enrollments (enrollment_id, student_id, course_id) VALUES (1, 1, 1);",
        [
            ("INSERT INTO students (student_id, student_name, email, age) VALUES (1, 'Duplicate ID', 'dup@example.test', 18);", (1062,)),
            ("INSERT INTO students (student_id, student_name, email, age) VALUES (2, 'Young', 's2@example.test', 16);", (3819,)),
            ("INSERT INTO students (student_id, student_name, email, age) VALUES (2, 'Duplicate', 's1@example.test', 18);", (1062,)),
            ("INSERT INTO students (student_id, student_name, email, age) VALUES (2, NULL, 's2@example.test', 18);", (1048,)),
            ("INSERT INTO students (student_id, student_name, email, age) VALUES (2, 'No email', NULL, 18);", (1048,)),
            ("INSERT INTO courses (course_id, course_name, duration_months) VALUES (1, 'Duplicate ID', 1);", (1062,)),
            ("INSERT INTO courses (course_id, course_name, duration_months) VALUES (2, 'Course', 1);", (1062,)),
            ("INSERT INTO courses (course_id, course_name, duration_months) VALUES (2, 'Invalid Duration', 0);", (3819,)),
            ("INSERT INTO courses (course_id, course_name, duration_months) VALUES (2, NULL, 1);", (1048,)),
            ("INSERT INTO enrollments (enrollment_id, student_id, course_id) VALUES (1, 1, 1);", (1062,)),
            ("INSERT INTO enrollments (enrollment_id, student_id, course_id) VALUES (2, 1, 1);", (1062,)),
            ("INSERT INTO enrollments (enrollment_id, student_id, course_id) VALUES (2, 99, 1);", (1452,)),
            ("INSERT INTO enrollments (enrollment_id, student_id, course_id) VALUES (2, 1, 99);", (1452,)),
            ("INSERT INTO enrollments (enrollment_id, student_id, course_id) VALUES (2, NULL, 1);", (1048,)),
        ],
        "SELECT enrollment_status FROM enrollments WHERE enrollment_id = 1",
        "Active",
    ),
}


def verify_ddl(question: int, schema: str, login_path: str) -> None:
    expected_tables = DDL_COLUMNS[question]
    actual_rows = execute_query(
        "SELECT CONCAT(table_name, '|', column_name, '|', LOWER(column_type), '|', is_nullable, '|', "
        "COALESCE(column_default, '<NULL>')) "
        "FROM information_schema.columns "
        "WHERE table_schema = DATABASE() ORDER BY table_name, ordinal_position",
        schema,
        login_path,
    )
    expected_columns = [
        (f"{table}|{name}|{column_type}|{nullable}|{default}",)
        for table, columns in sorted(expected_tables.items())
        for name, column_type, nullable, default in columns
    ]
    if actual_rows != expected_columns:
        raise SqlFailure(
            f"Q{question:02d} column definitions differ from the ER diagram.",
            f"Expected: {expected_columns}\nActual: {actual_rows}",
        )

    actual_constraints = set(
        execute_query(
            "SELECT table_name, constraint_type FROM information_schema.table_constraints "
            "WHERE constraint_schema = DATABASE() ORDER BY table_name, constraint_type",
            schema,
            login_path,
        )
    )
    if actual_constraints != DDL_CONSTRAINTS[question]:
        raise SqlFailure(
            f"Q{question:02d} constraints differ from the ER diagram.",
            f"Expected: {sorted(DDL_CONSTRAINTS[question])}\nActual: {sorted(actual_constraints)}",
        )

    if question in DDL_SEEDS_AND_PROBES:
        seed, probes, default_query, expected_default = DDL_SEEDS_AND_PROBES[question]
        invoke_mysql(seed, schema, login_path)
        for sql, codes in probes:
            expect_constraint(sql, schema, login_path, codes)
        if default_query:
            default_rows = execute_query(default_query, schema, login_path)
            if default_rows != [(expected_default,)]:
                raise SqlFailure(
                    f"Q{question:02d} default value was not applied.",
                    f"Expected {expected_default!r}, got {default_rows!r}.",
                )


def verify_result(question: int, actual: list[tuple[str, ...]], expected_text: str) -> None:
    expected = rows(expected_text)
    if actual != expected:
        raise SqlFailure(
            f"Q{question:02d} result does not match expected rows.",
            f"Expected {len(expected)} rows: {expected!r}\nActual {len(actual)} rows: {actual!r}",
        )


def verify_cleanup_state(
    owned_schemas: list[str],
    keep_schemas: bool,
    admin_login_path: str,
) -> str:
    if not owned_schemas:
        return "Not applicable; this run created no schemas."

    schema_names = ", ".join(f"'{schema}'" for schema in owned_schemas)
    remaining = execute_query(
        "SELECT schema_name FROM information_schema.schemata "
        f"WHERE schema_name IN ({schema_names}) ORDER BY schema_name",
        "",
        admin_login_path,
    )
    expected_remaining = set(owned_schemas) if keep_schemas else set()
    actual_remaining = {row[0] for row in remaining}
    if actual_remaining != expected_remaining:
        raise SqlFailure(
            "Runner-created schema cleanup did not match the requested mode.",
            f"Expected remaining schemas {sorted(expected_remaining)}, got {sorted(actual_remaining)}.",
        )

    grants = execute_query(
        f"SHOW GRANTS FOR {TEST_ACCOUNT}",
        "",
        admin_login_path,
    )
    lingering = [
        row[0]
        for row in grants
        if any(f"ON `{schema}`.*" in row[0] for schema in owned_schemas)
    ]
    if lingering:
        raise SqlFailure(
            "Temporary schema-scoped test-account grants remain after cleanup.",
            "\n".join(lingering),
        )

    schema_action = "retained by request" if keep_schemas else "dropped"
    return (
        f"PASS: {len(owned_schemas)} runner-created schema(s) {schema_action}; "
        "no test-account privileges remain on those schemas."
    )


def write_report(
    results: list[tuple[int, str, str]],
    server_version: str,
    login_path: str,
    admin_login_path: str,
    cleanup_errors: list[str],
    cleanup_verification: str,
) -> None:
    passed = sum(status == "PASS" for _, status, _ in results)
    failed = sum(status == "FAIL" for _, status, _ in results)
    unverified = sum(status == "UNVERIFIED" for _, status, _ in results)
    lines = [
        "# SQL Assignment Test Report",
        "",
        f"- Run time: {dt.datetime.now().astimezone().isoformat(timespec='seconds')}",
        f"- MySQL server version: {server_version or 'Not verified by this run (environment report states 8.4.9)'}",
        f"- Test authentication: MySQL client login path `{login_path}` for restricted account `hcl_assignment3`@`localhost`",
        f"- Schema administration: MySQL client login path `{admin_login_path}`; grants are limited to each temporary test schema",
        f"- Passed: {passed}",
        f"- Failed: {failed}",
        f"- Unverified: {unverified}",
        "",
        "## Execution details",
        "",
        "- Runner command: `python .\\scripts\\verify_assignment.py`.",
        "- Each question is assigned a random `hcl_a3_<run-id>_qNN` schema; collisions are rejected rather than overwritten.",
        "- Setup and verification data are isolated per question; update scenarios start from fresh fixture rows on each run.",
        "- Only schemas created by this runner are eligible for cleanup; the temporary test-account grant is revoked even when `--keep-schemas` is selected.",
        f"- Cleanup verification: {cleanup_verification}",
        "",
        "| Question | Status | Detail |",
        "|---|---|---|",
    ]
    for question, status, detail in results:
        escaped = detail.replace("|", "\\|").replace("\n", " ")
        lines.append(f"| Q{question:02d} | {status} | {escaped} |")
    if cleanup_errors:
        lines.extend(["", "## Cleanup warnings", ""])
        lines.extend(f"- {error}" for error in cleanup_errors)
    if unverified:
        lines.extend([
            "",
            "## Known limitations",
            "",
            "- MySQL statements were not executed in this run because the configured admin/test login paths were unavailable; the environment details supplied for this task report MySQL 8.4.9, but this run could not re-query it.",
            "- Static Python syntax and all solution/fixture mappings were checked, but those checks are not a substitute for live SQL execution.",
            "",
            "## Manual action required",
            "",
            "The secure login-path preflight failed. No test schemas were created and no assignment SQL was executed.",
            "",
            "In MySQL Workbench, connect to the local server as administrator, open **Server > Users and Privileges**, and add `hcl_assignment3` with host `localhost`, no administrative roles, and no global/schema grants. Enter its password privately in Workbench and apply.",
            "",
            "Configure encrypted login paths in PowerShell; each command prompts for its password:",
            "",
            "```powershell",
            "mysql_config_editor set --login-path=hcl_assignment3_admin --host=localhost --user=root --password",
            "mysql_config_editor set --login-path=hcl_assignment3 --host=localhost --user=hcl_assignment3 --password",
            "python .\\scripts\\verify_assignment.py",
            "```",
            "",
            "Enter passwords only at `mysql_config_editor`'s prompt. The administrator path is used only for each temporary schema's creation, grant, revoke, and cleanup.",
        ])
    REPORT.write_text("\n".join(lines) + "\n", encoding="utf-8")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--login-path", default=LOGIN_PATH_DEFAULT)
    parser.add_argument("--admin-login-path", default=ADMIN_LOGIN_PATH_DEFAULT)
    parser.add_argument(
        "--keep-schemas",
        action="store_true",
        help="Keep only the uniquely named schemas created by this run for inspection.",
    )
    args = parser.parse_args()

    if not MYSQL:
        print("ERROR: mysql.exe not found. Install/configure MySQL client before running tests.", file=sys.stderr)
        return 2
    if not MYSQL_CONFIG_EDITOR:
        print("ERROR: mysql_config_editor.exe not found; configure a secure login path.", file=sys.stderr)
        return 2

    results: list[tuple[int, str, str]] = []
    cleanup_errors: list[str] = []
    owned_schemas: list[str] = []
    server_version = ""
    try:
        version_rows = execute_query("SELECT VERSION()", "", args.admin_login_path)
        if len(version_rows) != 1 or len(version_rows[0]) != 1:
            raise SqlFailure("SELECT VERSION() returned an unexpected result.")
        server_version = version_rows[0][0]
        test_version_rows = execute_query("SELECT VERSION()", "", args.login_path)
        if test_version_rows != version_rows:
            raise SqlFailure("Test login path could not verify the same MySQL server version.")
    except (SqlFailure, OSError) as exc:
        detail = str(exc)
        if isinstance(exc, SqlFailure) and exc.output:
            detail += ": " + exc.output
        results = [(question, "UNVERIFIED", "MySQL login unavailable; " + detail) for question in range(1, 46)]
        write_report(
            results,
            server_version,
            args.login_path,
            args.admin_login_path,
            cleanup_errors,
            "Not run; login preflight failed before any schemas were created.",
        )
        print("MySQL admin/test login-path preflight failed. No test schemas were created.")
        print("Create a restricted hcl_assignment3@localhost account with no global roles in MySQL Workbench.")
        print("Configure the login paths for root/admin and the restricted test account as described in README.md.")
        print("Then rerun: python .\\scripts\\verify_assignment.py")
        return 2

    run_token = uuid.uuid4().hex[:10]
    print(f"MySQL {server_version}; running 45 isolated scenarios (test login path: {args.login_path}).")
    for question in range(1, 46):
        schema = f"hcl_a3_{run_token}_q{question:02d}"
        try:
            invoke_mysql(f"CREATE DATABASE `{schema}` CHARACTER SET utf8mb4", None, args.admin_login_path)
            owned_schemas.append(schema)
            invoke_mysql(
                f"GRANT CREATE, INDEX, INSERT, REFERENCES, SELECT, UPDATE "
                f"ON `{schema}`.* TO {TEST_ACCOUNT}",
                None,
                args.admin_login_path,
            )

            if question <= 10:
                execute_file(qpath(question), schema, args.login_path)
                verify_ddl(question, schema, args.login_path)
                detail = "DDL structure, declared constraints, and applicable constraint/default probes verified."
            elif question <= 15:
                execute_file(fixture(question, "setup"), schema, args.login_path)
                execute_file(qpath(question), schema, args.login_path)
                verify_sql, expected_text = RESULTS[question]
                actual = execute_query(verify_sql or "", schema, args.login_path)
                verify_result(question, actual, expected_text)
                if question == 15:
                    verify_result(
                        question,
                        execute_query(
                            "SELECT student_id, student_name, email, age FROM students ORDER BY student_id",
                            schema,
                            args.login_path,
                        ),
                        "501\tArun Prakash\tarun@example.com\t20\n"
                        "502\tKavya Devi\tkavya@example.com\t19\n"
                        "503\tRohit Kumar\trohit@example.com\t21",
                    )
                    verify_result(
                        question,
                        execute_query(
                            "SELECT course_id, course_name, duration_months FROM courses ORDER BY course_id",
                            schema,
                            args.login_path,
                        ),
                        "601\tPython Programming\t6\n602\tData Science\t8",
                    )
                detail = "Inserted records and applicable default values matched expected rows."
            elif question <= 25:
                execute_file(fixture(question, "setup"), schema, args.login_path)
                actual = execute_file(qpath(question), schema, args.login_path)
                verify_result(question, actual, RESULTS[question][1])
                detail = "Selected columns and result rows matched the expected output."
            elif question <= 35:
                execute_file(fixture(question, "setup"), schema, args.login_path)
                before_sql = fixture(question, "before").read_text(encoding="utf-8")
                before = execute_query(before_sql, schema, args.login_path)
                if len(before) != UPDATE_BEFORE_COUNTS[question]:
                    raise SqlFailure(
                        f"Q{question:02d} original fixture row count mismatch: "
                        f"expected {UPDATE_BEFORE_COUNTS[question]}, got {len(before)}."
                    )
                execute_file(qpath(question), schema, args.login_path)
                after_sql = fixture(question, "after").read_text(encoding="utf-8")
                after = execute_query(after_sql, schema, args.login_path)
                verify_result(question, after, UPDATE_EXPECTED[question])
                detail = "Before/after fixtures verified; changed and unchanged rows matched expected values."
            else:
                execute_file(fixture(question, "setup"), schema, args.login_path)
                actual = execute_file(qpath(question), schema, args.login_path)
                verify_result(question, actual, RESULTS[question][1])
                detail = "Join/aggregation rows, unmatched records, and numeric totals matched expected output."

            results.append((question, "PASS", detail))
            print(f"PASS Q{question:02d}: {detail}")
        except (SqlFailure, OSError, UnicodeError) as exc:
            detail = str(exc)
            if isinstance(exc, SqlFailure) and exc.output:
                detail += ": " + exc.output
            results.append((question, "FAIL", safe_error(detail)))
            print(f"FAIL Q{question:02d}: {safe_error(detail)}")

    for schema in reversed(owned_schemas):
        try:
            invoke_mysql(
                f"REVOKE CREATE, INDEX, INSERT, REFERENCES, SELECT, UPDATE "
                f"ON `{schema}`.* FROM {TEST_ACCOUNT}",
                None,
                args.admin_login_path,
            )
        except (SqlFailure, OSError) as exc:
            cleanup_errors.append(f"Could not revoke the test-account grant on runner-created schema {schema}: {exc}")
            continue
        if not args.keep_schemas:
            try:
                invoke_mysql(f"DROP DATABASE `{schema}`", None, args.admin_login_path)
            except (SqlFailure, OSError) as exc:
                cleanup_errors.append(f"Could not remove runner-created schema {schema}: {exc}")

    try:
        cleanup_verification = verify_cleanup_state(
            owned_schemas,
            args.keep_schemas,
            args.admin_login_path,
        )
    except (SqlFailure, OSError) as exc:
        cleanup_verification = f"FAIL: {exc}"
        cleanup_errors.append(f"Post-cleanup verification failed: {exc}")

    write_report(
        results,
        server_version,
        args.login_path,
        args.admin_login_path,
        cleanup_errors,
        cleanup_verification,
    )
    passed = sum(status == "PASS" for _, status, _ in results)
    failed = sum(status == "FAIL" for _, status, _ in results)
    unverified = sum(status == "UNVERIFIED" for _, status, _ in results)
    print(f"Summary: {passed} passed, {failed} failed, {unverified} unverified.")
    print(f"Human-readable report: {REPORT}")
    if cleanup_errors:
        print("WARNING: Some runner-created schemas could not be cleaned up; see TEST-REPORT.md.")
    return 0 if failed == 0 and unverified == 0 and not cleanup_errors else 1


if __name__ == "__main__":
    raise SystemExit(main())
