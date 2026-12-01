package com.hcl.assessment;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class Q05EmployeePerformanceBonusTest {
    @Test
    void sampleAndSalesInputMatchExactOutput() throws Exception {
        assertEquals(
                "Employee Name: Kumar\nBonus: 4000.00\nTotal Earnings: 54000.00\n",
                ConsoleRunner.runMain(com.hcl.assessment.q05.Main.class, "1\nKumar 50000.0 4\n"));
        assertEquals(
                "Employee Name: Mira\nBonus: 600.00\nTotal Earnings: 20600.00\n",
                ConsoleRunner.runMain(com.hcl.assessment.q05.Main.class, "2\nMira 20000.0\n"));
    }
}
