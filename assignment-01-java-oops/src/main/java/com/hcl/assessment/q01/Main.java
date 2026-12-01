package com.hcl.assessment.q01;

import java.util.Locale;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in).useLocale(Locale.US);
        int employeeType = scanner.nextInt();
        int employeeId = scanner.nextInt();
        String employeeName = scanner.next();
        // The overridden salary method is selected at runtime through this base reference.
        Employee employee;

        if (employeeType == 1) {
            employee = new FullTimeEmployee(employeeId, employeeName, scanner.nextDouble());
        } else if (employeeType == 2) {
            employee = new ContractEmployee(employeeId, employeeName, scanner.nextInt(), scanner.nextDouble());
        } else {
            throw new IllegalArgumentException("Invalid employee type: " + employeeType);
        }

        System.out.printf(Locale.US, "Employee ID: %d%n", employee.getEmployeeId());
        System.out.printf(Locale.US, "Employee Name: %s%n", employee.getEmployeeName());
        System.out.printf(Locale.US, "Salary: %.2f%n", employee.calculateSalary());
    }
}
