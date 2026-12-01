package com.hcl.assessment;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class Q03OnlinePaymentProcessingTest {
    @Test
    void sampleAndAllPaymentTypesMatchExactOutput() throws Exception {
        assertEquals(
                "Payment Amount: 10000.00\nTransaction Fee: 50.00\nFinal Amount: 10050.00\n",
                ConsoleRunner.runMain(com.hcl.assessment.q03.Main.class, "2\n10000.0\n"));
        assertEquals(
                "Payment Amount: 1200.00\nTransaction Fee: 24.00\nFinal Amount: 1224.00\n",
                ConsoleRunner.runMain(com.hcl.assessment.q03.Main.class, "1\n1200.0\n"));
        assertEquals(
                "Payment Amount: 200.00\nTransaction Fee: 2.00\nFinal Amount: 202.00\n",
                ConsoleRunner.runMain(com.hcl.assessment.q03.Main.class, "3\n200.0\n"));
    }
}
