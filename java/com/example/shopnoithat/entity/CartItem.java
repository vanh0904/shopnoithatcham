package com.example.shopnoithat.entity;

import java.io.Serializable;

public class CartItem implements Serializable {

    private static final long serialVersionUID = 1L;

    private Product product;
    private int quantity;
    private double subTotal;

    public CartItem() {
    }

    public CartItem(Product product, int quantity) {
        this.product = product;
        this.quantity = quantity;
        calculateSubTotal(); // ✅ tự tính
    }

    // ✅ PRODUCT
    public Product getProduct() {
        return product;
    }

    public void setProduct(Product product) {
        this.product = product;
        calculateSubTotal(); // ✅ update subtotal
    }

    // ✅ QUANTITY
    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
        calculateSubTotal(); // ✅ update subtotal
    }

    // ✅ SUBTOTAL
    public double getSubTotal() {
        return subTotal;
    }

    public void setSubTotal(double subTotal) {
        this.subTotal = subTotal;
    }

    // ✅ TÍNH TỰ ĐỘNG
    private void calculateSubTotal() {
        if (product != null && product.getPrice() != null) {
            this.subTotal = product.getPrice() * quantity;
        } else {
            this.subTotal = 0;
        }
    }
}