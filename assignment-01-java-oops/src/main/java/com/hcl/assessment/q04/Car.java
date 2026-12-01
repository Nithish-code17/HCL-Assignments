package com.hcl.assessment.q04;

public class Car extends Vehicle {
    public Car() {
        super(1500.0);
    }

    @Override
    public String getVehicleType() {
        return "Car";
    }
}
