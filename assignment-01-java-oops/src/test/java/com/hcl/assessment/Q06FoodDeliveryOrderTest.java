package com.hcl.assessment;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class Q06FoodDeliveryOrderTest {
    @Test
    void sampleAndRegularInputMatchExactOutput() throws Exception {
        assertEquals("1130.00\n", ConsoleRunner.runMain(com.hcl.assessment.q06.Main.class, "2\n1000.0\n"));
        assertEquals("129.50\n", ConsoleRunner.runMain(com.hcl.assessment.q06.Main.class, "1\n89.5\n"));
    }
}
