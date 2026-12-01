package com.hcl.assessment.q01;

public abstract class Employee {
    // Private state is exposed through getters to demonstrate encapsulation.
    private final int employeeId;
    private final String employeeName;

    protected Employee(int employeeId, String employeeName) {
        this.employeeId = employeeId;
        this.employeeName = employeeName;
    }

    public int getEmployeeId() {
        return employeeId;
    }

    public String getEmployeeName() {
        return employeeName;
    }

    public abstract double calculateSalary();
}
