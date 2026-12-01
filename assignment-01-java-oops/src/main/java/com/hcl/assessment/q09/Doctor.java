package com.hcl.assessment.q09;

public abstract class Doctor {
    private final double consultationCharge;

    protected Doctor(double consultationCharge) {
        this.consultationCharge = consultationCharge;
    }

    public double getConsultationCharge() {
        return consultationCharge;
    }

    public abstract String getDoctorType();

    public double calculateTotalBill(double testCharges) {
        return consultationCharge;
    }
}
