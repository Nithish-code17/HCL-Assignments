package com.hcl.assessment.q05;

public abstract class Employee {
    private final String employeeName;

    protected Employee(String employeeName) {
        this.employeeName = employeeName;
    }

    public String getEmployeeName() {
        return employeeName;
    }

    public abstract double calculateBonus();

    public abstract double calculateBonus(double amount);
}
