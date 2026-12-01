package com.hcl.assessment.q02;

import java.util.Locale;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in).useLocale(Locale.US);
        int accountType = scanner.nextInt();
        int accountNumber = scanner.nextInt();
        double balance = scanner.nextDouble();
        // The account reference invokes the selected subclass implementation at runtime.
        BankAccount account;

        if (accountType == 1) {
            account = new SavingsAccount(accountNumber, balance, scanner.nextDouble());
        } else if (accountType == 2) {
            account = new CurrentAccount(accountNumber, balance, scanner.nextDouble());
        } else {
            throw new IllegalArgumentException("Invalid account type: " + accountType);
        }

        System.out.printf(Locale.US, "%.2f%n", account.calculateFinalBalance());
    }
}
