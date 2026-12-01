package com.hcl.assessment.q04;

public abstract class Vehicle {
    private final double dailyRate;

    protected Vehicle(double dailyRate) {
        this.dailyRate = dailyRate;
    }

    public double calculateRentalCharge(int rentalDays) {
        return dailyRate * rentalDays;
    }

    public abstract String getVehicleType();
}
