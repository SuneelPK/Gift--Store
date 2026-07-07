package com.giftstore.model;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.List;

public class Order {

    // ── Variables ──────────────────────────────────────────────
    private int orderId;
    private int userId;
    private String userFullName;
    private Timestamp orderDate;
    private BigDecimal totalAmount;

    // Delivery address
    private String deliveryName;
    private String deliveryPhone;
    private String deliveryAddress;
    private String deliveryCity;
    private String deliveryState;
    private String deliveryPincode;

    // Status
    private String status;
    private String paymentMethod;
    private String paymentStatus;

    // Items in this order
    private List<OrderItem> orderItems;

    // ── Empty Constructor ──────────────────────────────────────
    public Order() {}

    // ── Full Constructor ───────────────────────────────────────
    public Order(int orderId, int userId,
                 Timestamp orderDate,
                 BigDecimal totalAmount,
                 String deliveryName,
                 String deliveryPhone,
                 String deliveryAddress,
                 String deliveryCity,
                 String deliveryState,
                 String deliveryPincode,
                 String status,
                 String paymentMethod,
                 String paymentStatus) {
        this.orderId         = orderId;
        this.userId          = userId;
        this.orderDate       = orderDate;
        this.totalAmount     = totalAmount;
        this.deliveryName    = deliveryName;
        this.deliveryPhone   = deliveryPhone;
        this.deliveryAddress = deliveryAddress;
        this.deliveryCity    = deliveryCity;
        this.deliveryState   = deliveryState;
        this.deliveryPincode = deliveryPincode;
        this.status          = status;
        this.paymentMethod   = paymentMethod;
        this.paymentStatus   = paymentStatus;
    }

    // ── Getters and Setters ────────────────────────────────────

    public int getOrderId() {
        return orderId;
    }
    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }

    public int getUserId() {
        return userId;
    }
    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getUserFullName() {
        return userFullName;
    }
    public void setUserFullName(String userFullName) {
        this.userFullName = userFullName;
    }

    public Timestamp getOrderDate() {
        return orderDate;
    }
    public void setOrderDate(Timestamp orderDate) {
        this.orderDate = orderDate;
    }

    public BigDecimal getTotalAmount() {
        return totalAmount;
    }
    public void setTotalAmount(BigDecimal totalAmount) {
        this.totalAmount = totalAmount;
    }

    public String getDeliveryName() {
        return deliveryName;
    }
    public void setDeliveryName(String deliveryName) {
        this.deliveryName = deliveryName;
    }

    public String getDeliveryPhone() {
        return deliveryPhone;
    }
    public void setDeliveryPhone(String deliveryPhone) {
        this.deliveryPhone = deliveryPhone;
    }

    public String getDeliveryAddress() {
        return deliveryAddress;
    }
    public void setDeliveryAddress(String deliveryAddress) {
        this.deliveryAddress = deliveryAddress;
    }

    public String getDeliveryCity() {
        return deliveryCity;
    }
    public void setDeliveryCity(String deliveryCity) {
        this.deliveryCity = deliveryCity;
    }

    public String getDeliveryState() {
        return deliveryState;
    }
    public void setDeliveryState(String deliveryState) {
        this.deliveryState = deliveryState;
    }

    public String getDeliveryPincode() {
        return deliveryPincode;
    }
    public void setDeliveryPincode(String deliveryPincode) {
        this.deliveryPincode = deliveryPincode;
    }

    public String getStatus() {
        return status;
    }
    public void setStatus(String status) {
        this.status = status;
    }

    public String getPaymentMethod() {
        return paymentMethod;
    }
    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }

    public String getPaymentStatus() {
        return paymentStatus;
    }
    public void setPaymentStatus(String paymentStatus) {
        this.paymentStatus = paymentStatus;
    }

    public List<OrderItem> getOrderItems() {
        return orderItems;
    }
    public void setOrderItems(List<OrderItem> orderItems) {
        this.orderItems = orderItems;
    }

    // ── toString ───────────────────────────────────────────────
    @Override
    public String toString() {
        return "Order{orderId=" + orderId +
               ", userId=" + userId +
               ", totalAmount=" + totalAmount +
               ", status='" + status + "'}";
    }
}