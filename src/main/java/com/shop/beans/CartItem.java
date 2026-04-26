package com.shop.beans;

import java.sql.Timestamp;

public class CartItem {
    private int id;
    private int userId;
    private Product product;
    private int quantity;
    private Timestamp addedAt;

    public CartItem() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public Product getProduct() { return product; }
    public void setProduct(Product product) { this.product = product; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public Timestamp getAddedAt() { return addedAt; }
    public void setAddedAt(Timestamp addedAt) { this.addedAt = addedAt; }

    public double getTotalPrice() {
        return product.getPrice() * quantity;
    }
}