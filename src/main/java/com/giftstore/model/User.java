package com.giftstore.model;

import java.sql.Date;
import java.sql.Timestamp;

public class User {

    // ── Variables (one for each column in users table) ────────
    private int userId;
    private String fullName;
    private String email;
    private String password;
    private String phone;
    private String gender;
    private Date dateOfBirth;

    // Address
    private String addressLine1;
    private String addressLine2;
    private String city;
    private String state;
    private String pincode;
    private String country;

    // Role and status
    private boolean isAdmin;
    private boolean isActive;
    private Timestamp createdAt;

    // ── Empty Constructor ──────────────────────────────────────
    public User() {}

    // ── Full Constructor ───────────────────────────────────────
    public User(int userId, String fullName, String email,
                String password, String phone, String gender,
                Date dateOfBirth, String addressLine1,
                String addressLine2, String city, String state,
                String pincode, String country,
                boolean isAdmin, boolean isActive,
                Timestamp createdAt) {
        this.userId       = userId;
        this.fullName     = fullName;
        this.email        = email;
        this.password     = password;
        this.phone        = phone;
        this.gender       = gender;
        this.dateOfBirth  = dateOfBirth;
        this.addressLine1 = addressLine1;
        this.addressLine2 = addressLine2;
        this.city         = city;
        this.state        = state;
        this.pincode      = pincode;
        this.country      = country;
        this.isAdmin      = isAdmin;
        this.isActive     = isActive;
        this.createdAt    = createdAt;
    }

    // ── Getters and Setters ────────────────────────────────────

    public int getUserId() {
        return userId;
    }
    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getFullName() {
        return fullName;
    }
    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getEmail() {
        return email;
    }
    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }
    public void setPassword(String password) {
        this.password = password;
    }

    public String getPhone() {
        return phone;
    }
    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getGender() {
        return gender;
    }
    public void setGender(String gender) {
        this.gender = gender;
    }

    public Date getDateOfBirth() {
        return dateOfBirth;
    }
    public void setDateOfBirth(Date dateOfBirth) {
        this.dateOfBirth = dateOfBirth;
    }

    public String getAddressLine1() {
        return addressLine1;
    }
    public void setAddressLine1(String addressLine1) {
        this.addressLine1 = addressLine1;
    }

    public String getAddressLine2() {
        return addressLine2;
    }
    public void setAddressLine2(String addressLine2) {
        this.addressLine2 = addressLine2;
    }

    public String getCity() {
        return city;
    }
    public void setCity(String city) {
        this.city = city;
    }

    public String getState() {
        return state;
    }
    public void setState(String state) {
        this.state = state;
    }

    public String getPincode() {
        return pincode;
    }
    public void setPincode(String pincode) {
        this.pincode = pincode;
    }

    public String getCountry() {
        return country;
    }
    public void setCountry(String country) {
        this.country = country;
    }

    public boolean isAdmin() {
        return isAdmin;
    }
    public void setAdmin(boolean isAdmin) {
        this.isAdmin = isAdmin;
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
        return "User{userId=" + userId +
               ", fullName='" + fullName + "'" +
               ", email='" + email + "'" +
               ", city='" + city + "'}";
    }
}