package com.hcl.assessment.q02;

public class CurrentAccount extends BankAccount {
    private final double overdraftLimit;

    public CurrentAccount(int accountNumber, double balance, double overdraftLimit) {
        super(accountNumber, balance);
        this.overdraftLimit = overdraftLimit;
    }

    @Override
    public double calculateFinalBalance() {
        return balance + overdraftLimit;
    }
}
