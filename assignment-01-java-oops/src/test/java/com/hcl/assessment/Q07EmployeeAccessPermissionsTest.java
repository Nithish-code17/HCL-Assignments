package com.hcl.assessment;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class Q07EmployeeAccessPermissionsTest {
    @Test
    void sampleAndAllowedRolesMatchExactOutput() throws Exception {
        assertEquals(
                "Role: Manager\nAccess Level: 2\nCan Access: false\n",
                ConsoleRunner.runMain(com.hcl.assessment.q07.Main.class, "2\n3\n"));
        assertEquals(
                "Role: Developer\nAccess Level: 1\nCan Access: true\n",
                ConsoleRunner.runMain(com.hcl.assessment.q07.Main.class, "1\n1\n"));
        assertEquals(
                "Role: Administrator\nAccess Level: 3\nCan Access: true\n",
                ConsoleRunner.runMain(com.hcl.assessment.q07.Main.class, "3\n2\n"));
    }
}
