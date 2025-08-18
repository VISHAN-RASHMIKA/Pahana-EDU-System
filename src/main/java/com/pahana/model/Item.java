package com.pahana.model;

public class Item {
    private String itemId;
    private String name;
    private double unitPrice;

    public Item(String itemId, String name, double unitPrice) {
        this.itemId = itemId;
        this.name = name;
        this.unitPrice = unitPrice;
    }

    // Getters and Setters
    public String getItemId() {
        return itemId;
    }

    public void setItemId(String itemId) {
        this.itemId = itemId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public double getUnitPrice() {
        return unitPrice;
    }

    public void setUnitPrice(double unitPrice) {
        this.unitPrice = unitPrice;
    }
}