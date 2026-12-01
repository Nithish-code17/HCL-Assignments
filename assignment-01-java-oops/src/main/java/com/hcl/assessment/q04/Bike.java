package com.hcl.assessment.q04;

public class Bike extends Vehicle {
    public Bike() {
        super(600.0);
    }

    @Override
    public String getVehicleType() {
        return "Bike";
    }
}
