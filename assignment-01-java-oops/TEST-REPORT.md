# Assignment 1 QA Report

Scope: `assignment-01-java-oops`, checked against `references/java-oops.md`. No reference or other assignment files were changed.

## Implementation audit

| Q | Title | Implementation package and files |
|---|---|---|
| 1 | Employee Salary Processing | `src\main\java\com\hcl\assessment\q01\` — `Employee.java`, `FullTimeEmployee.java`, `ContractEmployee.java`, `Main.java` |
| 2 | Banking Account Management | `src\main\java\com\hcl\assessment\q02\` — `BankAccount.java`, `SavingsAccount.java`, `CurrentAccount.java`, `Main.java` |
| 3 | Online Payment Processing | `src\main\java\com\hcl\assessment\q03\` — `Payment.java`, `CreditCardPayment.java`, `UpiPayment.java`, `WalletPayment.java`, `Main.java` |
| 4 | Vehicle Rental System | `src\main\java\com\hcl\assessment\q04\` — `Vehicle.java`, `Car.java`, `Bike.java`, `Truck.java`, `Main.java` |
| 5 | Employee Performance Bonus | `src\main\java\com\hcl\assessment\q05\` — `Employee.java`, `TechnicalEmployee.java`, `SalesEmployee.java`, `Main.java` |
| 6 | Food Delivery Order | `src\main\java\com\hcl\assessment\q06\` — `Delivery.java`, `RegularDelivery.java`, `ExpressDelivery.java`, `Main.java` |
| 7 | Employee Access and Permission System | `src\main\java\com\hcl\assessment\q07\` — `AccessControl.java`, `Developer.java`, `Manager.java`, `Administrator.java`, `Main.java` |
| 8 | Online Course Fee Calculation | `src\main\java\com\hcl\assessment\q08\` — `Course.java`, `ProgrammingCourse.java`, `DataScienceCourse.java`, `CloudCourse.java`, `Main.java` |
| 9 | Hospital Billing System | `src\main\java\com\hcl\assessment\q09\` — `Doctor.java`, `GeneralPhysician.java`, `Specialist.java`, `EmergencyDoctor.java`, `Main.java` |
| 10 | E-Commerce Product Pricing | `src\main\java\com\hcl\assessment\q10\` — `Product.java`, `ElectronicsProduct.java`, `ClothingProduct.java`, `GroceryProduct.java`, `Main.java` |

All required names, inheritance/interface/abstract-class structures, overrides, overloads, polymorphic base references, and formulas were checked. Each sample input produces the reference's exact output. The ten question-specific test classes also exercise alternate inputs (including all type branches), so hard-coded sample answers fail. Exact output assertions detect prompts or extra output. Tests run under a German default locale; decimal outputs still match the required `Locale.US` two-decimal format. Boundary and derived-type calculation coverage remains in `AllQuestionsTest`.

The project compiles with Maven Compiler `--release 17`; class files have major version 61 (Java 17). The available runtime used for these builds was OpenJDK 25.0.3, so execution on a Java 17 runtime was not directly performed.

## Actual Maven results

Command run from `C:\HCL-Assignments\assignment-01-java-oops`:

```text
mvn clean test
```

```text
[INFO] Compiling 46 source files with javac [debug release 17] to target\classes
[INFO] Compiling 12 source files with javac [debug release 17] to target\test-classes
[INFO] Running com.hcl.assessment.AllQuestionsTest
[INFO] Tests run: 2, Failures: 0, Errors: 0, Skipped: 0
[INFO] Running com.hcl.assessment.Q01EmployeeSalaryProcessingTest
[INFO] Tests run: 1, Failures: 0, Errors: 0, Skipped: 0
[INFO] Running com.hcl.assessment.Q02BankingAccountManagementTest
[INFO] Tests run: 1, Failures: 0, Errors: 0, Skipped: 0
[INFO] Running com.hcl.assessment.Q03OnlinePaymentProcessingTest
[INFO] Tests run: 1, Failures: 0, Errors: 0, Skipped: 0
[INFO] Running com.hcl.assessment.Q04VehicleRentalSystemTest
[INFO] Tests run: 1, Failures: 0, Errors: 0, Skipped: 0
[INFO] Running com.hcl.assessment.Q05EmployeePerformanceBonusTest
[INFO] Tests run: 1, Failures: 0, Errors: 0, Skipped: 0
[INFO] Running com.hcl.assessment.Q06FoodDeliveryOrderTest
[INFO] Tests run: 1, Failures: 0, Errors: 0, Skipped: 0
[INFO] Running com.hcl.assessment.Q07EmployeeAccessPermissionsTest
[INFO] Tests run: 1, Failures: 0, Errors: 0, Skipped: 0
[INFO] Running com.hcl.assessment.Q08OnlineCourseFeeCalculationTest
[INFO] Tests run: 1, Failures: 0, Errors: 0, Skipped: 0
[INFO] Running com.hcl.assessment.Q09HospitalBillingTest
[INFO] Tests run: 1, Failures: 0, Errors: 0, Skipped: 0
[INFO] Running com.hcl.assessment.Q10ECommerceProductPricingTest
[INFO] Tests run: 1, Failures: 0, Errors: 0, Skipped: 0
[INFO] Tests run: 12, Failures: 0, Errors: 0, Skipped: 0
[INFO] BUILD SUCCESS
[INFO] Total time: 20.504 s
[INFO] Finished at: 2026-11-30T18:37:29+05:30
```

Command run from the same directory:

```text
mvn clean package
```

```text
[INFO] Compiling 46 source files with javac [debug release 17] to target\classes
[INFO] Compiling 12 source files with javac [debug release 17] to target\test-classes
[INFO] Tests run: 12, Failures: 0, Errors: 0, Skipped: 0
[INFO] Building jar: C:\HCL-Assignments\assignment-01-java-oops\target\core-java-oops-1.0.0.jar
[INFO] BUILD SUCCESS
[INFO] Total time: 11.539 s
[INFO] Finished at: 2026-11-30T18:37:46+05:30
```

## Changes made

- Split exact-sample and alternate-input console checks into ten question-specific test classes so Maven output names each question.
- Added a shared console-test runner that sets a non-US default locale; retained formula, derived-type, and boundary tests.
- Updated the assignment README's test description and added this QA report.

Residual limitation: the installed Java runtime is 25 rather than 17. Java 17 source/API compatibility and Java 17 bytecode level were verified using `--release 17`, but a Java 17 runtime test could not be run.
