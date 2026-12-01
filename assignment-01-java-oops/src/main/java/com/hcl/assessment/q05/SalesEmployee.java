package com.hcl.assessment.q05;

public class SalesEmployee extends Employee {
    private final double salesAmount;

    public SalesEmployee(String employeeName, double salesAmount) {
        super(employeeName);
        this.salesAmount = salesAmount;
    }

    public double getSalesAmount() {
        return salesAmount;
    }

    @Override
    public double calculateBonus() {
        return calculateBonus(salesAmount);
    }

    @Override
    public double calculateBonus(double amount) {
        return amount * 3.0 / 100.0;
    }
}
