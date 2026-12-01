package com.hcl.assessment.q08;

import java.util.Locale;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in).useLocale(Locale.US);
        int courseType = scanner.nextInt();
        double courseFee = scanner.nextDouble();
        // The abstract Course type lets each concrete course define its discount.
        Course course;

        switch (courseType) {
            case 1 -> course = new ProgrammingCourse(courseFee);
            case 2 -> course = new DataScienceCourse(courseFee);
            case 3 -> course = new CloudCourse(courseFee);
            default -> throw new IllegalArgumentException("Invalid course type: " + courseType);
        }

        System.out.printf(Locale.US, "Course Type: %s%n", course.getCourseType());
        System.out.printf(Locale.US, "Discount: %.2f%n", course.calculateDiscount());
        System.out.printf(Locale.US, "Final Fee: %.2f%n", course.calculateFinalFee());
    }
}
