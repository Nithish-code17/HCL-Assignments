package com.hcl.assessment.q08;

public class DataScienceCourse extends Course {
    public DataScienceCourse(double courseFee) {
        super(courseFee);
    }

    @Override
    public double calculateDiscount() {
        return courseFee * 0.15;
    }

    @Override
    public String getCourseType() {
        return "Data Science";
    }
}
