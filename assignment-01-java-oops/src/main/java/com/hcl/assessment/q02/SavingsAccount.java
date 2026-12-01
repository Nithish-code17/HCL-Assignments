package com.hcl.assessment.q02;

public class SavingsAccount extends BankAccount {
    private final double interestRate;

    public SavingsAccount(int accountNumber, double balance, double interestRate) {
        super(accountNumber, balance);
        this.interestRate = interestRate;
    }

    @Override
    public double calculateFinalBalance() {
        return balance + (balance * interestRate / 100.0);
    }
}
