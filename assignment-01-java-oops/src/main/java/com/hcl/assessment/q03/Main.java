package com.hcl.assessment.q03;

import java.util.Locale;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in).useLocale(Locale.US);
        int paymentType = scanner.nextInt();
        double paymentAmount = scanner.nextDouble();
        // Each payment implementation fulfills the same interface contract.
        Payment payment;

        switch (paymentType) {
            case 1 -> payment = new CreditCardPayment();
            case 2 -> payment = new UpiPayment();
            case 3 -> payment = new WalletPayment();
            default -> throw new IllegalArgumentException("Invalid payment type: " + paymentType);
        }

        double fee = payment.calculateFee(paymentAmount);
        System.out.printf(Locale.US, "Payment Amount: %.2f%n", paymentAmount);
        System.out.printf(Locale.US, "Transaction Fee: %.2f%n", fee);
        System.out.printf(Locale.US, "Final Amount: %.2f%n", paymentAmount + fee);
    }
}
