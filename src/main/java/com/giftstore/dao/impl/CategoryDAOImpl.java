package com.giftstore.dao.impl;

import com.giftstore.dao.CategoryDAO;
import com.giftstore.model.Category;
import com.giftstore.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CategoryDAOImpl implements CategoryDAO {

    // ── Get All Categories ─────────────────────────────────────
    @Override
    public List<Category> getAllCategories() {
        List<Category> categories = new ArrayList<>();
        String sql = "SELECT * FROM categories " +
                     "WHERE is_active=1 ORDER BY name";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                categories.add(mapCategory(rs));
            }
            con.close();
        } catch (SQLException e) {
            System.out.println("getAllCategories error: "
                               + e.getMessage());
        }
        return categories;
    }

    // ── Get Category By ID ─────────────────────────────────────
    @Override
    public Category getCategoryById(int categoryId) {
        String sql = "SELECT * FROM categories " +
                     "WHERE category_id=?";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, categoryId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Category category = mapCategory(rs);
                con.close();
                return category;
            }
            con.close();
        } catch (SQLException e) {
            System.out.println("getCategoryById error: "
                               + e.getMessage());
        }
        return null;
    }

    // ── Add New Category ───────────────────────────────────────
    @Override
    public boolean addCategory(Category category) {
        String sql = "INSERT INTO categories " +
                     "(name, description, image_url) " +
                     "VALUES (?, ?, ?)";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, category.getName());
            ps.setString(2, category.getDescription());
            ps.setString(3, category.getImageUrl());
            int rows = ps.executeUpdate();
            con.close();
            return rows > 0;
        } catch (SQLException e) {
            System.out.println("addCategory error: "
                               + e.getMessage());
            return false;
        }
    }

    // ── Update Category ────────────────────────────────────────
    @Override
    public boolean updateCategory(Category category) {
        String sql = "UPDATE categories SET name=?, " +
                     "description=?, image_url=? " +
                     "WHERE category_id=?";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, category.getName());
            ps.setString(2, category.getDescription());
            ps.setString(3, category.getImageUrl());
            ps.setInt(4,    category.getCategoryId());
            int rows = ps.executeUpdate();
            con.close();
            return rows > 0;
        } catch (SQLException e) {
            System.out.println("updateCategory error: "
                               + e.getMessage());
            return false;
        }
    }

    // ── Delete Category ────────────────────────────────────────
    @Override
    public boolean deleteCategory(int categoryId) {
        String sql = "UPDATE categories SET is_active=0 " +
                     "WHERE category_id=?";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, categoryId);
            int rows = ps.executeUpdate();
            con.close();
            return rows > 0;
        } catch (SQLException e) {
            System.out.println("deleteCategory error: "
                               + e.getMessage());
            return false;
        }
    }

    // ── Helper: Map ResultSet to Category Object ───────────────
    private Category mapCategory(ResultSet rs)
                                 throws SQLException {
        Category category = new Category();
        category.setCategoryId(rs.getInt("category_id"));
        category.setName(rs.getString("name"));
        category.setDescription(rs.getString("description"));
        category.setImageUrl(rs.getString("image_url"));
        category.setActive(rs.getBoolean("is_active"));
        category.setCreatedAt(rs.getTimestamp("created_at"));
        return category;
    }
}