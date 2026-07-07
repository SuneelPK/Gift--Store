package com.giftstore.dao;

import com.giftstore.model.Product;
import java.util.List;

public interface ProductDAO {

    // Get all active products
    List<Product> getAllProducts();

    // Get products by category
    List<Product> getProductsByCategory(int categoryId);

    // Get product by ID
    Product getProductById(int productId);

    // Search products by name
    List<Product> searchProducts(String keyword);

    // Add new product (admin)
    boolean addProduct(Product product);

    // Update product (admin)
    boolean updateProduct(Product product);

    // Delete product (admin)
    boolean deleteProduct(int productId);

    // Update stock quantity
    boolean updateStock(int productId, int quantity);
    
    
}