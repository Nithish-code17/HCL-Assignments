package com.hcl.assessment.q07;

import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        int roleType = scanner.nextInt();
        int requiredLevel = scanner.nextInt();
        // All roles can be handled through the shared AccessControl interface.
        AccessControl accessControl;

        switch (roleType) {
            case 1 -> accessControl = new Developer();
            case 2 -> accessControl = new Manager();
            case 3 -> accessControl = new Administrator();
            default -> throw new IllegalArgumentException("Invalid role type: " + roleType);
        }

        System.out.printf("Role: %s%n", accessControl.getRole());
        System.out.printf("Access Level: %d%n", accessControl.getAccessLevel());
        System.out.printf("Can Access: %s%n", accessControl.canAccess(requiredLevel));
    }
}
