package com.giftstore.dao;

import com.giftstore.model.Category;
import java.util.List;

public interface CategoryDAO {

    // Get all active categories
    List<Category> getAllCategories();

    // Get category by ID
    Category getCategoryById(int categoryId);

    // Add new category (admin)
    boolean addCategory(Category category);

    // Update category (admin)
    boolean updateCategory(Category category);

    // Delete category (admin)
    boolean deleteCategory(int categoryId);
}