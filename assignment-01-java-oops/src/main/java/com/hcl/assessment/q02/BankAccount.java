package com.hcl.assessment.q02;

public class BankAccount {
    private final int accountNumber;
    protected final double balance;

    public BankAccount(int accountNumber, double balance) {
        this.accountNumber = accountNumber;
        this.balance = balance;
    }

    public int getAccountNumber() {
        return accountNumber;
    }

    public double calculateFinalBalance() {
        return balance;
    }
}
