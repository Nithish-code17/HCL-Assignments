package com.hcl.assessment;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class Q08OnlineCourseFeeCalculationTest {
    @Test
    void sampleAndAllCourseTypesMatchExactOutput() throws Exception {
        assertEquals(
                "Course Type: Data Science\nDiscount: 7500.00\nFinal Fee: 42500.00\n",
                ConsoleRunner.runMain(com.hcl.assessment.q08.Main.class, "2\n50000.0\n"));
        assertEquals(
                "Course Type: Programming\nDiscount: 10.00\nFinal Fee: 90.00\n",
                ConsoleRunner.runMain(com.hcl.assessment.q08.Main.class, "1\n100.0\n"));
        assertEquals(
                "Course Type: Cloud\nDiscount: 10.00\nFinal Fee: 190.00\n",
                ConsoleRunner.runMain(com.hcl.assessment.q08.Main.class, "3\n200.0\n"));
    }
}
