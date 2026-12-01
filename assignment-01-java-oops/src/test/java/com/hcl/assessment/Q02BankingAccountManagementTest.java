package com.hcl.assessment;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class Q02BankingAccountManagementTest {
    @Test
    void sampleAndCurrentAccountInputMatchExactOutput() throws Exception {
        assertEquals(
                "106000.00\n",
                ConsoleRunner.runMain(com.hcl.assessment.q02.Main.class, "1\n50021 100000.0\n6.0\n"));
        assertEquals(
                "145.75\n",
                ConsoleRunner.runMain(com.hcl.assessment.q02.Main.class, "2\n7 125.5\n20.25\n"));
    }
}
