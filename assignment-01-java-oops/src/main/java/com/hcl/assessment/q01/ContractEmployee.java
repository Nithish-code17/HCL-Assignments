package com.hcl.assessment.q01;

public class ContractEmployee extends Employee {
    private final int workingDays;
    private final double dailyRate;

    public ContractEmployee(int employeeId, String employeeName, int workingDays, double dailyRate) {
        super(employeeId, employeeName);
        this.workingDays = workingDays;
        this.dailyRate = dailyRate;
    }

    @Override
    public double calculateSalary() {
        return workingDays * dailyRate;
    }
}
