package com.hcl.assessment.q07;

public interface AccessControl {
    String getRole();

    int getAccessLevel();

    boolean canAccess(int requiredLevel);
}
