package com.giftstore.dao.impl;

import com.giftstore.dao.UserDAO;
import com.giftstore.model.User;
import com.giftstore.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDAOImpl implements UserDAO {

    // ── Register New User ──────────────────────────────────────
    @Override
    public boolean registerUser(User user) {
        String sql = "INSERT INTO users (full_name, email, password, " +
                     "phone, gender, date_of_birth, address_line1, " +
                     "address_line2, city, state, pincode, country) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1,  user.getFullName());
            ps.setString(2,  user.getEmail());
            ps.setString(3,  user.getPassword());
            ps.setString(4,  user.getPhone());
            ps.setString(5,  user.getGender());
            ps.setDate(6,    user.getDateOfBirth());
            ps.setString(7,  user.getAddressLine1());
            ps.setString(8,  user.getAddressLine2());
            ps.setString(9,  user.getCity());
            ps.setString(10, user.getState());
            ps.setString(11, user.getPincode());
            ps.setString(12, user.getCountry());
            int rows = ps.executeUpdate();
            con.close();
            return rows > 0;
        } catch (SQLException e) {
            System.out.println("registerUser error: " + e.getMessage());
            return false;
        }
    }

    // ── Login User ─────────────────────────────────────────────
    @Override
    public User loginUser(String email, String password) {
        String sql = "SELECT * FROM users WHERE email=? " +
                     "AND password=? AND is_active=1";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                User user = mapUser(rs);
                con.close();
                return user;
            }
            con.close();
        } catch (SQLException e) {
            System.out.println("loginUser error: " + e.getMessage());
        }
        return null;
    }

    // ── Get User By ID ─────────────────────────────────────────
    @Override
    public User getUserById(int userId) {
        String sql = "SELECT * FROM users WHERE user_id=?";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                User user = mapUser(rs);
                con.close();
                return user;
            }
            con.close();
        } catch (SQLException e) {
            System.out.println("getUserById error: " + e.getMessage());
        }
        return null;
    }

    // ── Get All Users ──────────────────────────────────────────
    @Override
    public List<User> getAllUsers() {
        List<User> users = new ArrayList<>();
        String sql = "SELECT * FROM users ORDER BY created_at DESC";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                users.add(mapUser(rs));
            }
            con.close();
        } catch (SQLException e) {
            System.out.println("getAllUsers error: " + e.getMessage());
        }
        return users;
    }

    // ── Update User ────────────────────────────────────────────
    @Override
    public boolean updateUser(User user) {
        String sql = "UPDATE users SET full_name=?, phone=?, " +
                     "gender=?, date_of_birth=?, address_line1=?, " +
                     "address_line2=?, city=?, state=?, " +
                     "pincode=?, country=? WHERE user_id=?";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1,  user.getFullName());
            ps.setString(2,  user.getPhone());
            ps.setString(3,  user.getGender());
            ps.setDate(4,    user.getDateOfBirth());
            ps.setString(5,  user.getAddressLine1());
            ps.setString(6,  user.getAddressLine2());
            ps.setString(7,  user.getCity());
            ps.setString(8,  user.getState());
            ps.setString(9,  user.getPincode());
            ps.setString(10, user.getCountry());
            ps.setInt(11,    user.getUserId());
            int rows = ps.executeUpdate();
            con.close();
            return rows > 0;
        } catch (SQLException e) {
            System.out.println("updateUser error: " + e.getMessage());
            return false;
        }
    }

    // ── Delete User ────────────────────────────────────────────
    @Override
    public boolean deleteUser(int userId) {
        String sql = "UPDATE users SET is_active=0 WHERE user_id=?";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            int rows = ps.executeUpdate();
            con.close();
            return rows > 0;
        } catch (SQLException e) {
            System.out.println("deleteUser error: " + e.getMessage());
            return false;
        }
    }

    // ── Check Email Exists ─────────────────────────────────────
    @Override
    public boolean emailExists(String email) {
        String sql = "SELECT user_id FROM users WHERE email=?";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            boolean exists = rs.next();
            con.close();
            return exists;
        } catch (SQLException e) {
            System.out.println("emailExists error: " + e.getMessage());
            return false;
        }
    }

    // ── Helper: Map ResultSet to User Object ───────────────────
    private User mapUser(ResultSet rs) throws SQLException {
        User user = new User();
        user.setUserId(rs.getInt("user_id"));
        user.setFullName(rs.getString("full_name"));
        user.setEmail(rs.getString("email"));
        user.setPassword(rs.getString("password"));
        user.setPhone(rs.getString("phone"));
        user.setGender(rs.getString("gender"));
        user.setDateOfBirth(rs.getDate("date_of_birth"));
        user.setAddressLine1(rs.getString("address_line1"));
        user.setAddressLine2(rs.getString("address_line2"));
        user.setCity(rs.getString("city"));
        user.setState(rs.getString("state"));
        user.setPincode(rs.getString("pincode"));
        user.setCountry(rs.getString("country"));
        user.setAdmin(rs.getBoolean("is_admin"));
        user.setActive(rs.getBoolean("is_active"));
        user.setCreatedAt(rs.getTimestamp("created_at"));
        return user;
    }
}