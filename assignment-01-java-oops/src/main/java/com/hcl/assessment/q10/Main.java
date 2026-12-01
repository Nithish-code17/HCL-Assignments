package com.hcl.assessment.q10;

import java.util.Locale;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in).useLocale(Locale.US);
        int productType = scanner.nextInt();
        int productId = scanner.nextInt();
        String productName = scanner.next();
        double price = scanner.nextDouble();
        // Product subclasses override the discount calculation for their category.
        Product product;

        switch (productType) {
            case 1 -> product = new ElectronicsProduct(productId, productName, price);
            case 2 -> product = new ClothingProduct(productId, productName, price);
            case 3 -> product = new GroceryProduct(productId, productName, price);
            default -> throw new IllegalArgumentException("Invalid product type: " + productType);
        }

        double discount = product.calculateDiscount();
        System.out.printf(Locale.US, "Product ID: %d%n", product.getProductId());
        System.out.printf(Locale.US, "Product Name: %s%n", product.getProductName());
        System.out.printf(Locale.US, "Discount: %.2f%n", discount);
        System.out.printf(Locale.US, "Final Price: %.2f%n", price - discount);
    }
}
