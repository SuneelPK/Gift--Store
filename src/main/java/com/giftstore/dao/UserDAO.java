package com.giftstore.dao;

import com.giftstore.model.User;
import java.util.List;

public interface UserDAO {

    // Register new user
    boolean registerUser(User user);

    // Login user
    User loginUser(String email, String password);

    // Get user by ID
    User getUserById(int userId);

    // Get all users (admin)
    List<User> getAllUsers();

    // Update user profile
    boolean updateUser(User user);

    // Delete user
    boolean deleteUser(int userId);

    // Check if email already exists
    boolean emailExists(String email);
}