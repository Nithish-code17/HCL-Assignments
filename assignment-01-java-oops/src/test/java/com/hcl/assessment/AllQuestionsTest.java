package com.hcl.assessment;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import org.junit.jupiter.api.Test;

class AllQuestionsTest {
    @Test
    void everyDerivedTypeUsesItsRequiredCalculation() {
        assertEquals(50000.0, new com.hcl.assessment.q01.FullTimeEmployee(1, "A", 50000.0)
                .calculateSalary(), 1e-9);
        assertEquals(36000.0, new com.hcl.assessment.q01.ContractEmployee(2, "B", 24, 1500.0)
                .calculateSalary(), 1e-9);

        assertEquals(106000.0, new com.hcl.assessment.q02.SavingsAccount(1, 100000.0, 6.0)
                .calculateFinalBalance(), 1e-9);
        assertEquals(102500.0, new com.hcl.assessment.q02.CurrentAccount(2, 100000.0, 2500.0)
                .calculateFinalBalance(), 1e-9);

        assertEquals(200.0, new com.hcl.assessment.q03.CreditCardPayment().calculateFee(10000.0), 1e-9);
        assertEquals(50.0, new com.hcl.assessment.q03.UpiPayment().calculateFee(10000.0), 1e-9);
        assertEquals(100.0, new com.hcl.assessment.q03.WalletPayment().calculateFee(10000.0), 1e-9);

        assertEquals("Car", new com.hcl.assessment.q04.Car().getVehicleType());
        assertEquals(7500.0, new com.hcl.assessment.q04.Car().calculateRentalCharge(5), 1e-9);
        assertEquals("Bike", new com.hcl.assessment.q04.Bike().getVehicleType());
        assertEquals(3000.0, new com.hcl.assessment.q04.Bike().calculateRentalCharge(5), 1e-9);
        assertEquals("Truck", new com.hcl.assessment.q04.Truck().getVehicleType());
        assertEquals(15000.0, new com.hcl.assessment.q04.Truck().calculateRentalCharge(5), 1e-9);

        com.hcl.assessment.q05.TechnicalEmployee technical =
                new com.hcl.assessment.q05.TechnicalEmployee("Kumar", 50000.0, 4);
        com.hcl.assessment.q05.Employee sales = new com.hcl.assessment.q05.SalesEmployee("Mira", 20000.0);
        assertEquals(4000.0, technical.calculateBonus(), 1e-9);
        assertEquals(2000.0, technical.calculateBonus(25000.0, 4), 1e-9);
        assertEquals(600.0, sales.calculateBonus(), 1e-9);
        assertEquals(300.0, sales.calculateBonus(10000.0), 1e-9);

        assertEquals(1040.0, new com.hcl.assessment.q06.RegularDelivery(1000.0)
                .calculateDeliveryCharge(), 1e-9);
        assertEquals(1130.0, new com.hcl.assessment.q06.ExpressDelivery(1000.0)
                .calculateDeliveryCharge(), 1e-9);

        assertAccess(new com.hcl.assessment.q07.Developer(), "Developer", 1, 1);
        assertAccess(new com.hcl.assessment.q07.Manager(), "Manager", 2, 2);
        assertAccess(new com.hcl.assessment.q07.Administrator(), "Administrator", 3, 3);

        assertCourse(new com.hcl.assessment.q08.ProgrammingCourse(1000.0), "Programming", 100.0, 900.0);
        assertCourse(new com.hcl.assessment.q08.DataScienceCourse(1000.0), "Data Science", 150.0, 850.0);
        assertCourse(new com.hcl.assessment.q08.CloudCourse(1000.0), "Cloud", 50.0, 950.0);

        assertDoctor(new com.hcl.assessment.q09.GeneralPhysician(), "General Physician", 500.0, 500.0);
        assertDoctor(new com.hcl.assessment.q09.Specialist(), "Specialist", 1000.0, 1000.0);
        assertDoctor(new com.hcl.assessment.q09.EmergencyDoctor(), "Emergency Doctor", 1500.0, 4000.0);

        assertProduct(new com.hcl.assessment.q10.ElectronicsProduct(1, "Phone", 1000.0), 120.0);
        assertProduct(new com.hcl.assessment.q10.ClothingProduct(2, "Shirt", 1000.0), 200.0);
        assertProduct(new com.hcl.assessment.q10.GroceryProduct(3, "Rice", 1000.0), 50.0);
    }

    @Test
    void boundaryValuesAreHandledAcrossAllQuestions() {
        assertEquals(0.01, new com.hcl.assessment.q01.FullTimeEmployee(1, "A", 0.01)
                .calculateSalary(), 1e-9);
        assertEquals(1000000.0, new com.hcl.assessment.q01.FullTimeEmployee(1, "A", 1000000.0)
                .calculateSalary(), 1e-9);
        assertEquals(0.01, new com.hcl.assessment.q01.ContractEmployee(1, "A", 1, 0.01)
                .calculateSalary(), 1e-9);
        assertEquals(3100000.0, new com.hcl.assessment.q01.ContractEmployee(1, "A", 31, 100000.0)
                .calculateSalary(), 1e-9);

        assertEquals(10000000.0, new com.hcl.assessment.q02.SavingsAccount(1, 10000000.0, 0.0)
                .calculateFinalBalance(), 1e-9);
        assertEquals(12000000.0, new com.hcl.assessment.q02.SavingsAccount(1, 10000000.0, 20.0)
                .calculateFinalBalance(), 1e-9);
        assertEquals(0.01, new com.hcl.assessment.q02.CurrentAccount(1, 0.01, 0.0)
                .calculateFinalBalance(), 1e-9);
        assertEquals(10500000.0, new com.hcl.assessment.q02.CurrentAccount(1, 10000000.0, 500000.0)
                .calculateFinalBalance(), 1e-9);

        assertEquals(0.0002, new com.hcl.assessment.q03.CreditCardPayment().calculateFee(0.01), 1e-12);
        assertEquals(20000.0, new com.hcl.assessment.q03.CreditCardPayment().calculateFee(1000000.0), 1e-9);
        assertEquals(0.00005, new com.hcl.assessment.q03.UpiPayment().calculateFee(0.01), 1e-12);
        assertEquals(5000.0, new com.hcl.assessment.q03.UpiPayment().calculateFee(1000000.0), 1e-9);
        assertEquals(0.0001, new com.hcl.assessment.q03.WalletPayment().calculateFee(0.01), 1e-12);
        assertEquals(10000.0, new com.hcl.assessment.q03.WalletPayment().calculateFee(1000000.0), 1e-9);

        assertEquals(1500.0, new com.hcl.assessment.q04.Car().calculateRentalCharge(1), 1e-9);
        assertEquals(45000.0, new com.hcl.assessment.q04.Car().calculateRentalCharge(30), 1e-9);
        assertEquals(600.0, new com.hcl.assessment.q04.Bike().calculateRentalCharge(1), 1e-9);
        assertEquals(18000.0, new com.hcl.assessment.q04.Bike().calculateRentalCharge(30), 1e-9);
        assertEquals(3000.0, new com.hcl.assessment.q04.Truck().calculateRentalCharge(1), 1e-9);
        assertEquals(90000.0, new com.hcl.assessment.q04.Truck().calculateRentalCharge(30), 1e-9);

        assertEquals(0.0002, new com.hcl.assessment.q05.TechnicalEmployee("A", 0.01, 1)
                .calculateBonus(), 1e-12);
        assertEquals(100000.0, new com.hcl.assessment.q05.TechnicalEmployee("A", 1000000.0, 5)
                .calculateBonus(), 1e-9);
        assertEquals(0.0003, new com.hcl.assessment.q05.SalesEmployee("A", 0.01)
                .calculateBonus(), 1e-12);
        assertEquals(150000.0, new com.hcl.assessment.q05.SalesEmployee("A", 5000000.0)
                .calculateBonus(), 1e-9);

        assertEquals(40.01, new com.hcl.assessment.q06.RegularDelivery(0.01)
                .calculateDeliveryCharge(), 1e-9);
        assertEquals(500040.0, new com.hcl.assessment.q06.RegularDelivery(500000.0)
                .calculateDeliveryCharge(), 1e-9);
        assertEquals(80.0105, new com.hcl.assessment.q06.ExpressDelivery(0.01)
                .calculateDeliveryCharge(), 1e-9);
        assertEquals(525080.0, new com.hcl.assessment.q06.ExpressDelivery(500000.0)
                .calculateDeliveryCharge(), 1e-9);

        assertTrue(new com.hcl.assessment.q07.Developer().canAccess(1));
        assertFalse(new com.hcl.assessment.q07.Developer().canAccess(3));
        assertTrue(new com.hcl.assessment.q07.Administrator().canAccess(3));
        assertFalse(new com.hcl.assessment.q07.Manager().canAccess(3));

        assertCourseBoundaries(new com.hcl.assessment.q08.ProgrammingCourse(0.01), 0.001, 0.009);
        assertCourseBoundaries(new com.hcl.assessment.q08.ProgrammingCourse(1000000.0), 100000.0, 900000.0);
        assertCourseBoundaries(new com.hcl.assessment.q08.DataScienceCourse(0.01), 0.0015, 0.0085);
        assertCourseBoundaries(new com.hcl.assessment.q08.DataScienceCourse(1000000.0), 150000.0, 850000.0);
        assertCourseBoundaries(new com.hcl.assessment.q08.CloudCourse(0.01), 0.0005, 0.0095);
        assertCourseBoundaries(new com.hcl.assessment.q08.CloudCourse(1000000.0), 50000.0, 950000.0);

        assertEquals(500.0, new com.hcl.assessment.q09.GeneralPhysician().calculateTotalBill(0.0), 1e-9);
        assertEquals(500.0, new com.hcl.assessment.q09.GeneralPhysician().calculateTotalBill(100000.0), 1e-9);
        assertEquals(1000.0, new com.hcl.assessment.q09.Specialist().calculateTotalBill(0.0), 1e-9);
        assertEquals(1000.0, new com.hcl.assessment.q09.Specialist().calculateTotalBill(100000.0), 1e-9);
        assertEquals(1500.0, new com.hcl.assessment.q09.EmergencyDoctor().calculateTotalBill(0.0), 1e-9);
        assertEquals(101500.0, new com.hcl.assessment.q09.EmergencyDoctor().calculateTotalBill(100000.0), 1e-9);

        assertProductBoundaries(new com.hcl.assessment.q10.ElectronicsProduct(1, "A", 0.01), 0.0012);
        assertProductBoundaries(new com.hcl.assessment.q10.ElectronicsProduct(1, "A", 10000000.0), 1200000.0);
        assertProductBoundaries(new com.hcl.assessment.q10.ClothingProduct(1, "A", 0.01), 0.002);
        assertProductBoundaries(new com.hcl.assessment.q10.ClothingProduct(1, "A", 10000000.0), 2000000.0);
        assertProductBoundaries(new com.hcl.assessment.q10.GroceryProduct(1, "A", 0.01), 0.0005);
        assertProductBoundaries(new com.hcl.assessment.q10.GroceryProduct(1, "A", 10000000.0), 500000.0);
    }

    private static void assertAccess(
            com.hcl.assessment.q07.AccessControl accessControl,
            String role,
            int level,
            int requiredLevel) {
        assertEquals(role, accessControl.getRole());
        assertEquals(level, accessControl.getAccessLevel());
        assertTrue(accessControl.canAccess(requiredLevel));
    }

    private static void assertCourse(
            com.hcl.assessment.q08.Course course, String type, double discount, double finalFee) {
        assertEquals(type, course.getCourseType());
        assertEquals(discount, course.calculateDiscount(), 1e-9);
        assertEquals(finalFee, course.calculateFinalFee(), 1e-9);
    }

    private static void assertCourseBoundaries(
            com.hcl.assessment.q08.Course course, double discount, double finalFee) {
        assertEquals(discount, course.calculateDiscount(), 1e-9);
        assertEquals(finalFee, course.calculateFinalFee(), 1e-9);
    }

    private static void assertDoctor(
            com.hcl.assessment.q09.Doctor doctor, String type, double charge, double totalWithTests) {
        assertEquals(type, doctor.getDoctorType());
        assertEquals(charge, doctor.getConsultationCharge(), 1e-9);
        assertEquals(totalWithTests, doctor.calculateTotalBill(2500.0), 1e-9);
    }

    private static void assertProduct(com.hcl.assessment.q10.Product product, double discount) {
        assertEquals(discount, product.calculateDiscount(), 1e-9);
    }

    private static void assertProductBoundaries(com.hcl.assessment.q10.Product product, double discount) {
        assertEquals(discount, product.calculateDiscount(), 1e-9);
    }

}
