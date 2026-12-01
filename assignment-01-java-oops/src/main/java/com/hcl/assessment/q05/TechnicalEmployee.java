package com.hcl.assessment.q05;

public class TechnicalEmployee extends Employee {
    private final double basicSalary;
    private final int rating;

    public TechnicalEmployee(String employeeName, double basicSalary, int rating) {
        super(employeeName);
        this.basicSalary = basicSalary;
        this.rating = rating;
    }

    public double getBasicSalary() {
        return basicSalary;
    }

    @Override
    public double calculateBonus() {
        return calculateBonus(basicSalary, rating);
    }

    @Override
    public double calculateBonus(double amount) {
        return calculateBonus(amount, rating);
    }

    public double calculateBonus(double salary, int employeeRating) {
        return salary * employeeRating * 2.0 / 100.0;
    }
}
