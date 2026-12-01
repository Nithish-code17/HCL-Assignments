package com.hcl.assessment;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class Q10ECommerceProductPricingTest {
    @Test
    void sampleAndOtherProductTypesMatchExactOutput() throws Exception {
        assertEquals(
                "Product ID: 501\nProduct Name: Laptop\nDiscount: 9000.00\nFinal Price: 66000.00\n",
                ConsoleRunner.runMain(com.hcl.assessment.q10.Main.class, "1\n501 Laptop 75000.0\n"));
        assertEquals(
                "Product ID: 88\nProduct Name: Coat\nDiscount: 200.00\nFinal Price: 800.00\n",
                ConsoleRunner.runMain(com.hcl.assessment.q10.Main.class, "2\n88 Coat 1000.0\n"));
        assertEquals(
                "Product ID: 99\nProduct Name: Rice\nDiscount: 50.00\nFinal Price: 950.00\n",
                ConsoleRunner.runMain(com.hcl.assessment.q10.Main.class, "3\n99 Rice 1000.0\n"));
    }
}
