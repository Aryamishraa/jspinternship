package com.tcet;

public class Student {

    private String name;
    private String roll;
    private int m1;
    private int m2;
    private int m3;

    private int total;
    private double percentage;
    private String result;

    // Constructor
    public Student(String name, String roll,
                   int m1, int m2, int m3) {

        this.name = name;
        this.roll = roll;
        this.m1 = m1;
        this.m2 = m2;
        this.m3 = m3;

        calculateResult();
    }

    // Calculate total, percentage and result
    public void calculateResult() {

        total = m1 + m2 + m3;

        percentage = total / 3.0;

        if (percentage >= 40) {
            result = "PASS";
        } else {
            result = "FAIL";
        }
    }

    // Getter methods
    public String getName() {
        return name;
    }

    public String getRoll() {
        return roll;
    }

    public int getM1() {
        return m1;
    }

    public int getM2() {
        return m2;
    }

    public int getM3() {
        return m3;
    }

    public int getTotal() {
        return total;
    }

    public double getPercentage() {
        return percentage;
    }

    public String getResult() {
        return result;
    }
}
