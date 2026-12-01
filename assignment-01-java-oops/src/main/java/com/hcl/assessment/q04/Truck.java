package com.hcl.assessment.q04;

public class Truck extends Vehicle {
    public Truck() {
        super(3000.0);
    }

    @Override
    public String getVehicleType() {
        return "Truck";
    }
}
