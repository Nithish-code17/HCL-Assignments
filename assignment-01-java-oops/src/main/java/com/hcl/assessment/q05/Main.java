package com.hcl.assessment.q05;

import java.util.Locale;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in).useLocale(Locale.US);
        int employeeType = scanner.nextInt();
        // Bonus calculation is overridden and dispatched through the Employee reference.
        Employee employee;
        double earnings;

        if (employeeType == 1) {
            TechnicalEmployee technicalEmployee =
                    new TechnicalEmployee(scanner.next(), scanner.nextDouble(), scanner.nextInt());
            employee = technicalEmployee;
            earnings = technicalEmployee.getBasicSalary();
        } else if (employeeType == 2) {
            SalesEmployee salesEmployee = new SalesEmployee(scanner.next(), scanner.nextDouble());
            employee = salesEmployee;
            earnings = salesEmployee.getSalesAmount();
        } else {
            throw new IllegalArgumentException("Invalid employee type: " + employeeType);
        }

        double bonus = employee.calculateBonus();
        System.out.printf(Locale.US, "Employee Name: %s%n", employee.getEmployeeName());
        System.out.printf(Locale.US, "Bonus: %.2f%n", bonus);
        System.out.printf(Locale.US, "Total Earnings: %.2f%n", earnings + bonus);
    }
}
