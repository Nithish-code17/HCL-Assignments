# Core Java OOPS Assessment

## Project overview

This Maven project implements all ten Core Java OOPS questions from the HCL assessment. Each question is isolated in its own package, has its own `Main` class, and can be run independently. The code targets Java 17 and is tested with JUnit 5.

## Build and test

Run these commands from `assignment-01-java-oops` in PowerShell:

```powershell
mvn clean test
mvn clean package
```

After building, run an individual question with:

```powershell
java -cp target\classes com.hcl.assessment.q01.Main
```

Replace `q01` with `q02` through `q10` to run a different question. Enter the input shown in that question's section below. The programs do not print input prompts.

## Class structure

Each package contains the question's parent type, its child types, and an independent `Main.java`:

| Package | Parent / contract | Child types |
|---|---|---|
| `com.hcl.assessment.q01` | Abstract `Employee` | `FullTimeEmployee`, `ContractEmployee` |
| `com.hcl.assessment.q02` | `BankAccount` | `SavingsAccount`, `CurrentAccount` |
| `com.hcl.assessment.q03` | `Payment` interface | `CreditCardPayment`, `UpiPayment`, `WalletPayment` |
| `com.hcl.assessment.q04` | Abstract `Vehicle` | `Car`, `Bike`, `Truck` |
| `com.hcl.assessment.q05` | Abstract `Employee` | `TechnicalEmployee`, `SalesEmployee` |
| `com.hcl.assessment.q06` | Abstract `Delivery` | `RegularDelivery`, `ExpressDelivery` |
| `com.hcl.assessment.q07` | `AccessControl` interface | `Developer`, `Manager`, `Administrator` |
| `com.hcl.assessment.q08` | Abstract `Course` | `ProgrammingCourse`, `DataScienceCourse`, `CloudCourse` |
| `com.hcl.assessment.q09` | Abstract `Doctor` | `GeneralPhysician`, `Specialist`, `EmergencyDoctor` |
| `com.hcl.assessment.q10` | `Product` | `ElectronicsProduct`, `ClothingProduct`, `GroceryProduct` |

## Questions, OOPS concepts, formulas, and examples

### 1. Employee Salary Processing

**OOPS concepts:** class, object, constructor, encapsulation, inheritance, abstract class, overriding, runtime polymorphism.

`Employee` keeps its ID and name private and exposes getters. Its subclasses calculate the salary differently through the overridden `calculateSalary()` method.

**Formula:** Full-time salary = monthly salary. Contract salary = working days × daily rate.

Sample input:

```text
2
105 Arun
24 1500.0
```

Sample output:

```text
Employee ID: 105
Employee Name: Arun
Salary: 36000.00
```

### 2. Banking Account Management

**OOPS concepts:** class, object, constructor, inheritance, overriding, runtime polymorphism.

**Formulas:** Savings final balance = balance + (balance × interest rate / 100). Current available amount = balance + overdraft limit.

Sample input:

```text
1
50021 100000.0
6.0
```

Sample output:

```text
106000.00
```

### 3. Online Payment Processing

**OOPS concepts:** interface, implementation, overriding, runtime polymorphism.

**Formulas:** Credit-card fee = amount × 2%; UPI fee = amount × 0.5%; wallet fee = amount × 1%. Final amount = payment amount + fee.

Sample input:

```text
2
10000.0
```

Sample output:

```text
Payment Amount: 10000.00
Transaction Fee: 50.00
Final Amount: 10050.00
```

### 4. Vehicle Rental System

**OOPS concepts:** class, constructor, inheritance, `super()`, overriding, runtime polymorphism.

**Formula:** Rental charge = daily rate × rental days. Rates: car 1500.0, bike 600.0, truck 3000.0.

Sample input:

```text
1
5
```

Sample output:

```text
Vehicle Type: Car
Rental Charge: 7500.00
```

### 5. Employee Performance Bonus

**OOPS concepts:** class, constructor, inheritance, overriding, overloading, runtime polymorphism.

**Formulas:** Technical bonus = basic salary × rating × 2 / 100. Sales bonus = sales amount × 3 / 100. Total earnings = base salary or sales amount + bonus. The technical overload accepts a supplied salary and rating; the single-amount overload calculates 3% for sales.

Sample input:

```text
1
Kumar 50000.0 4
```

Sample output:

```text
Employee Name: Kumar
Bonus: 4000.00
Total Earnings: 54000.00
```

### 6. Food Delivery Order

**OOPS concepts:** class, constructor, inheritance, overriding, runtime polymorphism.

**Formulas:** Regular charge = order amount + 40.0. Express charge = order amount + 80.0 + (order amount × 5 / 100).

Sample input:

```text
2
1000.0
```

Sample output:

```text
1130.00
```

### 7. Employee Access and Permission System

**OOPS concepts:** interface, multiple implementations, overriding, runtime polymorphism.

**Rule:** Developer has level 1, Manager level 2, Administrator level 3. Access is granted when the role's level is greater than or equal to the required level.

Sample input:

```text
2
3
```

Sample output:

```text
Role: Manager
Access Level: 2
Can Access: false
```

### 8. Online Course Fee Calculation

**OOPS concepts:** abstract class, abstraction, constructor, inheritance, overriding, runtime polymorphism.

**Formulas:** Final fee = course fee − discount. Discounts: Programming 10%, Data Science 15%, Cloud 5%.

Sample input:

```text
2
50000.0
```

Sample output:

```text
Course Type: Data Science
Discount: 7500.00
Final Fee: 42500.00
```

### 9. Hospital Billing System

**OOPS concepts:** abstract class, abstraction, constructor, inheritance, overriding, runtime polymorphism.

**Formulas:** General Physician consultation charge = 500.0; Specialist = 1000.0; Emergency Doctor = 1500.0. General and specialist bills equal their consultation charge. Emergency bill = consultation charge + test charges.

Sample input:

```text
3
2500.0
```

Sample output:

```text
Doctor Type: Emergency Doctor
Consultation Charge: 1500.00
Test Charges: 2500.00
Total Bill: 4000.00
```

### 10. E-Commerce Product Pricing

**OOPS concepts:** class, constructor, inheritance, overriding, runtime polymorphism.

**Formulas:** Final price = price − discount. Discounts: Electronics 12%, Clothing 20%, Grocery 5%.

Sample input:

```text
1
501 Laptop 75000.0
```

Sample output:

```text
Product ID: 501
Product Name: Laptop
Discount: 9000.00
Final Price: 66000.00
```

## Automated tests

The `Q01...Q10` test classes each verify their question's exact sample output and additional console inputs. `AllQuestionsTest` exercises every derived type and checks boundary values for the question-specific calculations. Console tests run with a German default locale to verify that monetary output remains formatted with `Locale.US` and exactly two fractional digits.
