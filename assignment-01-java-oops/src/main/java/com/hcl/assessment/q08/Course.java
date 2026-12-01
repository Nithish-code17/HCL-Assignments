package com.hcl.assessment.q08;

public abstract class Course {
    protected final double courseFee;

    protected Course(double courseFee) {
        this.courseFee = courseFee;
    }

    public abstract double calculateDiscount();

    public abstract String getCourseType();

    public double calculateFinalFee() {
        return courseFee - calculateDiscount();
    }
}
