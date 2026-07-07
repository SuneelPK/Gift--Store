package com.giftstore.dao.impl;

import com.giftstore.dao.ProductDAO;
import com.giftstore.model.Product;
import com.giftstore.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProductDAOImpl implements ProductDAO {

    // ── Get All Products ───────────────────────────────────────
    @Override
    public List<Product> getAllProducts() {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT p.*, c.name AS category_name " +
                     "FROM products p " +
                     "JOIN categories c " +
                     "ON p.category_id = c.category_id " +
                     "WHERE p.is_active=1 " +
                     "ORDER BY p.created_at DESC";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                products.add(mapProduct(rs));
            }
            con.close();
        } catch (SQLException e) {
            System.out.println("getAllProducts error: "
                               + e.getMessage());
        }
        return products;
    }

    // ── Get Products By Category ───────────────────────────────
    @Override
    public List<Product> getProductsByCategory(int categoryId) {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT p.*, c.name AS category_name " +
                     "FROM products p " +
                     "JOIN categories c " +
                     "ON p.category_id = c.category_id " +
                     "WHERE p.category_id=? " +
                     "AND p.is_active=1";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, categoryId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                products.add(mapProduct(rs));
            }
            con.close();
        } catch (SQLException e) {
            System.out.println("getProductsByCategory error: "
                               + e.getMessage());
        }
        return products;
    }

    // ── Get Product By ID ──────────────────────────────────────
    @Override
    public Product getProductById(int productId) {
        String sql = "SELECT p.*, c.name AS category_name " +
                     "FROM products p " +
                     "JOIN categories c " +
                     "ON p.category_id = c.category_id " +
                     "WHERE p.product_id=?";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, productId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Product product = mapProduct(rs);
                con.close();
                return product;
            }
            con.close();
        } catch (SQLException e) {
            System.out.println("getProductById error: "
                               + e.getMessage());
        }
        return null;
    }

    // ── Search Products ────────────────────────────────────────
    @Override
    public List<Product> searchProducts(String keyword) {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT p.*, c.name AS category_name " +
                     "FROM products p " +
                     "JOIN categories c " +
                     "ON p.category_id = c.category_id " +
                     "WHERE p.is_active=1 " +
                     "AND (p.name LIKE ? OR p.description LIKE ?)";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, "%" + keyword + "%");
            ps.setString(2, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                products.add(mapProduct(rs));
            }
            con.close();
        } catch (SQLException e) {
            System.out.println("searchProducts error: "
                               + e.getMessage());
        }
        return products;
    }

    // ── Add New Product ────────────────────────────────────────
    @Override
    public boolean addProduct(Product product) {
        String sql = "INSERT INTO products " +
                     "(category_id, name, description, " +
                     "price, discount_pct, " +
                     "stock_quantity, image_url) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?)";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1,        product.getCategoryId());
            ps.setString(2,     product.getName());
            ps.setString(3,     product.getDescription());
            ps.setBigDecimal(4, product.getPrice());
            ps.setBigDecimal(5, product.getDiscountPct());
            ps.setInt(6,        product.getStockQuantity());
            ps.setString(7,     product.getImageUrl());
            int rows = ps.executeUpdate();
            con.close();
            return rows > 0;
        } catch (SQLException e) {
            System.out.println("addProduct error: "
                               + e.getMessage());
            return false;
        }
    }

    // ── Update Product ─────────────────────────────────────────
    @Override
    public boolean updateProduct(Product product) {
        String sql = "UPDATE products SET category_id=?, " +
                     "name=?, description=?, price=?, " +
                     "discount_pct=?, stock_quantity=?, " +
                     "image_url=? WHERE product_id=?";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1,        product.getCategoryId());
            ps.setString(2,     product.getName());
            ps.setString(3,     product.getDescription());
            ps.setBigDecimal(4, product.getPrice());
            ps.setBigDecimal(5, product.getDiscountPct());
            ps.setInt(6,        product.getStockQuantity());
            ps.setString(7,     product.getImageUrl());
            ps.setInt(8,        product.getProductId());
            int rows = ps.executeUpdate();
            con.close();
            return rows > 0;
        } catch (SQLException e) {
            System.out.println("updateProduct error: "
                               + e.getMessage());
            return false;
        }
    }

    // ── Delete Product ─────────────────────────────────────────
    @Override
    public boolean deleteProduct(int productId) {
        String sql = "UPDATE products SET is_active=0 " +
                     "WHERE product_id=?";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, productId);
            int rows = ps.executeUpdate();
            con.close();
            return rows > 0;
        } catch (SQLException e) {
            System.out.println("deleteProduct error: "
                               + e.getMessage());
            return false;
        }
    }

    // ── Update Stock ───────────────────────────────────────────
    @Override
    public boolean updateStock(int productId, int quantity) {
        String sql = "UPDATE products SET stock_quantity=? " +
                     "WHERE product_id=?";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, quantity);
            ps.setInt(2, productId);
            int rows = ps.executeUpdate();
            con.close();
            return rows > 0;
        } catch (SQLException e) {
            System.out.println("updateStock error: "
                               + e.getMessage());
            return false;
        }
    }

    // ── Helper: Map ResultSet to Product Object ────────────────
    private Product mapProduct(ResultSet rs)
                               throws SQLException {
        Product product = new Product();
        product.setProductId(rs.getInt("product_id"));
        product.setCategoryId(rs.getInt("category_id"));
        product.setCategoryName(rs.getString("category_name"));
        product.setName(rs.getString("name"));
        product.setDescription(rs.getString("description"));
        product.setPrice(rs.getBigDecimal("price"));
        product.setDiscountPct(rs.getBigDecimal("discount_pct"));
        product.setStockQuantity(rs.getInt("stock_quantity"));
        product.setImageUrl(rs.getString("image_url"));
        product.setActive(rs.getBoolean("is_active"));
        product.setCreatedAt(rs.getTimestamp("created_at"));
        return product;
    }
}