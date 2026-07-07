package com.giftstore.model;

import java.sql.Timestamp;

public class Category {

    // ── Variables (one for each column in categories table) ──
    private int categoryId;
    private String name;
    private String description;
    private String imageUrl;
    private boolean isActive;
    private Timestamp createdAt;

    // ── Empty Constructor ─────────────────────────────────────
    public Category() {}

    // ── Full Constructor ──────────────────────────────────────
    public Category(int categoryId, String name, String description,
                    String imageUrl, boolean isActive, Timestamp createdAt) {
        this.categoryId  = categoryId;
        this.name        = name;
        this.description = description;
        this.imageUrl    = imageUrl;
        this.isActive    = isActive;
        this.createdAt   = createdAt;
    }

    // ── Getters and Setters ───────────────────────────────────

    public int getCategoryId() {
        return categoryId;
    }
    public void setCategoryId(int categoryId) {
        this.categoryId = categoryId;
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

    // ── toString (for testing/debugging) ─────────────────────
    @Override
    public String toString() {
        return "Category{categoryId=" + categoryId + ", name='" + name + "'}";
    }
}