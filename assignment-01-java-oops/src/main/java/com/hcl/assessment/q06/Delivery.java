package com.hcl.assessment.q06;

public abstract class Delivery {
    protected final double orderAmount;

    protected Delivery(double orderAmount) {
        this.orderAmount = orderAmount;
    }

    public abstract double calculateDeliveryCharge();
}
