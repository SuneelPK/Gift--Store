package com.giftstore.model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class Product {

    // ── Variables (one for each column in products table) ─────
    private int productId;
    private int categoryId;
    private String categoryName;  // extra field for display
    private String name;
    private String description;
    private BigDecimal price;
    private BigDecimal discountPct;
    private int stockQuantity;
    private String imageUrl;
    private boolean isActive;
    private Timestamp createdAt;

    // ── Empty Constructor ──────────────────────────────────────
    public Product() {}

    // ── Full Constructor ───────────────────────────────────────
    public Product(int productId, int categoryId, String name,
                   String description, BigDecimal price,
                   BigDecimal discountPct, int stockQuantity,
                   String imageUrl, boolean isActive,
                   Timestamp createdAt) {
        this.productId     = productId;
        this.categoryId    = categoryId;
        this.name          = name;
        this.description   = description;
        this.price         = price;
        this.discountPct   = discountPct;
        this.stockQuantity = stockQuantity;
        this.imageUrl      = imageUrl;
        this.isActive      = isActive;
        this.createdAt     = createdAt;
    }

    // ── Special Method: Calculate Discounted Price ─────────────
    // Example: price=500, discount=10% → returns 450
    public BigDecimal getDiscountedPrice() {
        if (discountPct == null ||
            discountPct.compareTo(BigDecimal.ZERO) == 0) {
            return price;
        }
        BigDecimal multiplier = BigDecimal.ONE
                .subtract(discountPct.divide(new BigDecimal("100")));
        return price.multiply(multiplier)
                    .setScale(2, java.math.RoundingMode.HALF_UP);
    }

    // ── Getters and Setters ────────────────────────────────────

    public int getProductId() {
        return productId;
    }
    public void setProductId(int productId) {
        this.productId = productId;
    }

    public int getCategoryId() {
        return categoryId;
    }
    public void setCategoryId(int categoryId) {
        this.categoryId = categoryId;
    }

    public String getCategoryName() {
        return categoryName;
    }
    public void setCategoryName(String categoryName) {
        this.categoryName = categoryName;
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

    public BigDecimal getPrice() {
        return price;
    }
    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public BigDecimal getDiscountPct() {
        return discountPct;
    }
    public void setDiscountPct(BigDecimal discountPct) {
        this.discountPct = discountPct;
    }

    public int getStockQuantity() {
        return stockQuantity;
    }
    public void setStockQuantity(int stockQuantity) {
        this.stockQuantity = stockQuantity;
    }

    public String getImageUrl() {
        return imageUrl;
    }
    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public boolean isActive() {
        return isActive;
    }
    public void setActive(boolean isActive) {
        this.isActive = isActive;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }
    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    // ── toString (for testing/debugging) ──────────────────────
    @Override
    public String toString() {
        return "Product{productId=" + productId +
               ", name='" + name + "'" +
               ", price=" + price +
               ", stock=" + stockQuantity + "}";
    }
}