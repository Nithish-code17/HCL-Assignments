package com.hcl.assessment.q03;

public class CreditCardPayment implements Payment {
    @Override
    public double calculateFee(double amount) {
        return amount * 0.02;
    }
}
