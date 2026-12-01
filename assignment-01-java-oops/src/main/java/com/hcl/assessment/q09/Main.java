package com.hcl.assessment.q09;

import java.util.Locale;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in).useLocale(Locale.US);
        int doctorType = scanner.nextInt();
        double testCharges = scanner.nextDouble();
        // EmergencyDoctor overrides the base bill calculation; other doctors inherit it.
        Doctor doctor;

        switch (doctorType) {
            case 1 -> doctor = new GeneralPhysician();
            case 2 -> doctor = new Specialist();
            case 3 -> doctor = new EmergencyDoctor();
            default -> throw new IllegalArgumentException("Invalid doctor type: " + doctorType);
        }

        System.out.printf(Locale.US, "Doctor Type: %s%n", doctor.getDoctorType());
        System.out.printf(Locale.US, "Consultation Charge: %.2f%n", doctor.getConsultationCharge());
        System.out.printf(Locale.US, "Test Charges: %.2f%n", testCharges);
        System.out.printf(Locale.US, "Total Bill: %.2f%n", doctor.calculateTotalBill(testCharges));
    }
}
