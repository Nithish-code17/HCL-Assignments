package com.hcl.assessment.q10;

public class Product {
    private final int productId;
    private final String productName;
    protected final double price;

    public Product(int productId, String productName, double price) {
        this.productId = productId;
        this.productName = productName;
        this.price = price;
    }

    public int getProductId() {
        return productId;
    }

    public String getProductName() {
        return productName;
    }

    public double calculateDiscount() {
        return 0.0;
    }
}
