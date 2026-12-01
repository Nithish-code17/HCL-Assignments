package com.hcl.assessment;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class Q04VehicleRentalSystemTest {
    @Test
    void sampleAndAllVehicleTypesMatchExactOutput() throws Exception {
        assertEquals(
                "Vehicle Type: Car\nRental Charge: 7500.00\n",
                ConsoleRunner.runMain(com.hcl.assessment.q04.Main.class, "1\n5\n"));
        assertEquals(
                "Vehicle Type: Bike\nRental Charge: 1800.00\n",
                ConsoleRunner.runMain(com.hcl.assessment.q04.Main.class, "2\n3\n"));
        assertEquals(
                "Vehicle Type: Truck\nRental Charge: 6000.00\n",
                ConsoleRunner.runMain(com.hcl.assessment.q04.Main.class, "3\n2\n"));
    }
}
