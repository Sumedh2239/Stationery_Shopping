package com.shop.model;

import java.util.List;

public class Order {
    private int id;
    private String customerEmail;
    private List<OrderItem> items;
    private double totalAmount;

    public Order(String customerEmail, List<OrderItem> items, double totalAmount) {
        this.customerEmail = customerEmail;
        this.items = items;
        this.totalAmount = totalAmount;
    }

    // Getters
    public String getCustomerEmail() { return customerEmail; }
    public List<OrderItem> getItems() { return items; }
    public double getTotalAmount() { return totalAmount; }
}
