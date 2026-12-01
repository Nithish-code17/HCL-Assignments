package com.hcl.assessment;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class Q09HospitalBillingTest {
    @Test
    void sampleAndNonEmergencyInputsMatchExactOutput() throws Exception {
        assertEquals(
                "Doctor Type: Emergency Doctor\nConsultation Charge: 1500.00\n"
                        + "Test Charges: 2500.00\nTotal Bill: 4000.00\n",
                ConsoleRunner.runMain(com.hcl.assessment.q09.Main.class, "3\n2500.0\n"));
        assertEquals(
                "Doctor Type: General Physician\nConsultation Charge: 500.00\n"
                        + "Test Charges: 2500.00\nTotal Bill: 500.00\n",
                ConsoleRunner.runMain(com.hcl.assessment.q09.Main.class, "1\n2500.0\n"));
        assertEquals(
                "Doctor Type: Specialist\nConsultation Charge: 1000.00\n"
                        + "Test Charges: 0.00\nTotal Bill: 1000.00\n",
                ConsoleRunner.runMain(com.hcl.assessment.q09.Main.class, "2\n0.0\n"));
    }
}
