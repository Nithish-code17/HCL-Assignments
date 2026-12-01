package com.hcl.assessment.q06;

import java.util.Locale;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in).useLocale(Locale.US);
        int deliveryType = scanner.nextInt();
        double orderAmount = scanner.nextDouble();
        // Delivery subclasses provide their own implementation of the charge calculation.
        Delivery delivery;

        if (deliveryType == 1) {
            delivery = new RegularDelivery(orderAmount);
        } else if (deliveryType == 2) {
            delivery = new ExpressDelivery(orderAmount);
        } else {
            throw new IllegalArgumentException("Invalid delivery type: " + deliveryType);
        }

        System.out.printf(Locale.US, "%.2f%n", delivery.calculateDeliveryCharge());
    }
}
