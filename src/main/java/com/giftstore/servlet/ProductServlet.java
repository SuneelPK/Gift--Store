package com.giftstore.servlet;

import com.giftstore.dao.CategoryDAO;
import com.giftstore.dao.ProductDAO;
import com.giftstore.dao.impl.CategoryDAOImpl;
import com.giftstore.dao.impl.ProductDAOImpl;
import com.giftstore.model.Category;
import com.giftstore.model.Product;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/products")
public class ProductServlet extends HttpServlet {

    private CategoryDAO categoryDAO = new CategoryDAOImpl();
    private ProductDAO  productDAO  = new ProductDAOImpl();

    // ── Show Products Page ─────────────────────────────────────
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // Get all categories for filter menu
        List<Category> categories =
                categoryDAO.getAllCategories();

        // Check if filtering by category
        String categoryIdParam =
                request.getParameter("categoryId");

        // Check if searching by keyword
        String keyword =
                request.getParameter("keyword");

        List<Product> products;

        if (keyword != null && !keyword.trim().isEmpty()) {
            // Search by keyword
            products = productDAO.searchProducts(
                    keyword.trim());
            request.setAttribute("keyword", keyword);

        } else if (categoryIdParam != null &&
                   !categoryIdParam.trim().isEmpty()) {
            // Filter by category
        	int categoryId = Integer.parseInt(categoryIdParam.trim());           
            products = productDAO.getProductsByCategory(
                    categoryId);
            request.setAttribute("selectedCategory",
                    categoryId);
        } else {
            // Show all products
            products = productDAO.getAllProducts();
        }

        // Send to JSP
        request.setAttribute("categories", categories);
        request.setAttribute("products",   products);

        request.getRequestDispatcher(
            "/jsp/products.jsp").forward(request, response);
    }
}