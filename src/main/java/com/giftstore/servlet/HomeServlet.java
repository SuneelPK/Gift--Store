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

@WebServlet("/home")
public class HomeServlet extends HttpServlet {

    private CategoryDAO categoryDAO = new CategoryDAOImpl();
    private ProductDAO  productDAO  = new ProductDAOImpl();

    // ── Show Home Page ─────────────────────────────────────────
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // Get all categories for menu
        List<Category> categories =
                categoryDAO.getAllCategories();

        // Get all products for home page
        List<Product> products =
                productDAO.getAllProducts();

        // Send to JSP
        request.setAttribute("categories", categories);
        request.setAttribute("products",   products);

        request.getRequestDispatcher(
            "/jsp/index.jsp").forward(request, response);
    }
}