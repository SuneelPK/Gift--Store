package com.giftstore.servlet;

public class AddProductServlet {

    private int id;

    private String name;

    private String description;

    private double price;

    private String imageUrl;

    private int categoryId;

    // Default Constructor
    public AddProductServlet() {

    }

    // Parameterized Constructor
    public AddProductServlet(
            int id,
            String name,
            String description,
            double price,
            String imageUrl,
            int categoryId) {

        this.id = id;
        this.name = name;
        this.description = description;
        this.price = price;
        this.imageUrl = imageUrl;
        this.categoryId = categoryId;
    }

    // Getter and Setter for id
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    // Getter and Setter for name
    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    // Getter and Setter for description
    public String getDescription() {
        return description;
    }

    public void setDescription(
            String description) {

        this.description = description;
    }

    // Getter and Setter for price
    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    // Getter and Setter for imageUrl
    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(
            String imageUrl) {

        this.imageUrl = imageUrl;
    }

    // Getter and Setter for categoryId
    public int getCategoryId() {
        return categoryId;
    }

    public void setCategoryId(
            int categoryId) {

        this.categoryId = categoryId;
    }
}