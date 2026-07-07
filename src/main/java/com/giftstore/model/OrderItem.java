package com.giftstore.model;

import java.math.BigDecimal;

public class OrderItem {

    // ── Variables (one for each column in order_items table) ──
    private int orderItemId;
    private int orderId;
    private int productId;
    private String productName;   // extra field for display
    private String productImage;  // extra field for display
    private int quantity;
    private BigDecimal unitPrice;
    private BigDecimal subtotal;

    // ── Empty Constructor ──────────────────────────────────────
    public OrderItem() {}

    // ── Full Constructor ───────────────────────────────────────
    public OrderItem(int orderItemId, int orderId, int productId,
                     int quantity, BigDecimal unitPrice,
                     BigDecimal subtotal) {
        this.orderItemId = orderItemId;
        this.orderId     = orderId;
        this.productId   = productId;
        this.quantity    = quantity;
        this.unitPrice   = unitPrice;
        this.subtotal    = subtotal;
    }

    // ── Getters and Setters ────────────────────────────────────

    public int getOrderItemId() {
        return orderItemId;
    }
    public void setOrderItemId(int orderItemId) {
        this.orderItemId = orderItemId;
    }

    public int getOrderId() {
        return orderId;
    }
    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }

    public int getProductId() {
        return productId;
    }
    public void setProductId(int productId) {
        this.productId = productId;
    }

    public String getProductName() {
        return productName;
    }
    public void setProductName(String productName) {
        this.productName = productName;
    }

    public String getProductImage() {
        return productImage;
    }
    public void setProductImage(String productImage) {
        this.productImage = productImage;
    }

    public int getQuantity() {
        return quantity;
    }
    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public BigDecimal getUnitPrice() {
        return unitPrice;
    }
    public void setUnitPrice(BigDecimal unitPrice) {
        this.unitPrice = unitPrice;
    }

    public BigDecimal getSubtotal() {
        return subtotal;
    }
    public void setSubtotal(BigDecimal subtotal) {
        this.subtotal = subtotal;
    }

    // ── toString (for testing/debugging) ──────────────────────
    @Override
    public String toString() {
        return "OrderItem{orderItemId=" + orderItemId +
               ", productId=" + productId +
               ", quantity=" + quantity +
               ", subtotal=" + subtotal + "}";
    }
}