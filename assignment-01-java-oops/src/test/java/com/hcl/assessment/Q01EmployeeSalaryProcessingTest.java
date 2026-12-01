package com.hcl.assessment;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class Q01EmployeeSalaryProcessingTest {
    @Test
    void sampleAndFullTimeInputMatchExactOutput() throws Exception {
        assertEquals(
                "Employee ID: 105\nEmployee Name: Arun\nSalary: 36000.00\n",
                ConsoleRunner.runMain(com.hcl.assessment.q01.Main.class, "2\n105 Arun\n24 1500.0\n"));
        assertEquals(
                "Employee ID: 77\nEmployee Name: Neha\nSalary: 4200.25\n",
                ConsoleRunner.runMain(com.hcl.assessment.q01.Main.class, "1\n77 Neha\n4200.25\n"));
    }
}
