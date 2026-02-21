package com.tourist.model;

public class Package {
    private int id;
    private String name;
    private String description;
    private int days;
    private double price;

    public Package() {}

    public Package(String name, String description, int days, double price) {
        this.name = name;
        this.description = description;
        this.days = days;
        this.price = price;
    }

    // Getters and setters
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }
    public void setName(String name) {
        this.name = name;
    }

    public String getDescription() {
        return description;
    }
    public void setDescription(String description) {
        this.description = description;
    }

    public int getDays() {
        return days;
    }
    public void setDays(int days) {
        this.days = days;
    }

    public double getPrice() {
        return price;
    }
    public void setPrice(double price) {
        this.price = price;
    }
}
