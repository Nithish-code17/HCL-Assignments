package com.hcl.assessment.q04;

import java.util.Locale;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int vehicleType = scanner.nextInt();
        int rentalDays = scanner.nextInt();
        // The Vehicle reference uses each concrete type's overridden vehicle name.
        Vehicle vehicle;

        switch (vehicleType) {
            case 1 -> vehicle = new Car();
            case 2 -> vehicle = new Bike();
            case 3 -> vehicle = new Truck();
            default -> throw new IllegalArgumentException("Invalid vehicle type: " + vehicleType);
        }

        System.out.printf(Locale.US, "Vehicle Type: %s%n", vehicle.getVehicleType());
        System.out.printf(Locale.US, "Rental Charge: %.2f%n", vehicle.calculateRentalCharge(rentalDays));
    }
}
