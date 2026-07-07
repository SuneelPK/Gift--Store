package com.giftstore.servlet;

import com.giftstore.dao.CategoryDAO;
import com.giftstore.dao.ProductDAO;
import com.giftstore.dao.impl.CategoryDAOImpl;
import com.giftstore.dao.impl.ProductDAOImpl;
import com.giftstore.model.Category;
import com.giftstore.model.Product;
import com.giftstore.model.User;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet("/admin/products")
public class AdminProductServlet extends HttpServlet {

    private ProductDAO productDAO = new ProductDAOImpl();
    private CategoryDAO categoryDAO = new CategoryDAOImpl();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("loggedUser");

        if (user == null || !user.isAdmin()) {
            response.sendRedirect(
                request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            int productId = Integer.parseInt(
                request.getParameter("id").trim());
            productDAO.deleteProduct(productId);
            response.sendRedirect(
                request.getContextPath()
                + "/admin/products?success=deleted");
            return;
        }

        if ("edit".equals(action)) {
            int productId = Integer.parseInt(
                request.getParameter("id").trim());
            Product product =
                productDAO.getProductById(productId);
            List<Category> categories =
                categoryDAO.getAllCategories();
            request.setAttribute("product", product);
            request.setAttribute("categories", categories);
            request.setAttribute("editMode", true);
            request.getRequestDispatcher(
                "/jsp/admin-add-product.jsp")
                .forward(request, response);
            return;
        }

        if ("add".equals(action)) {
            List<Category> categories =
                categoryDAO.getAllCategories();
            request.setAttribute("categories", categories);
            request.getRequestDispatcher(
                "/jsp/admin-add-product.jsp")
                .forward(request, response);
            return;
        }

        List<Product> products =
            productDAO.getAllProducts();
        List<Category> categories =
            categoryDAO.getAllCategories();

        String success =
            request.getParameter("success");
        if (success != null) {
            request.setAttribute("success", success);
        }

        request.setAttribute("products", products);
        request.setAttribute("categories", categories);
        request.getRequestDispatcher(
            "/jsp/admin-products.jsp")
            .forward(request, response);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("loggedUser");

        if (user == null || !user.isAdmin()) {
            response.sendRedirect(
                request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");

        String name =
            request.getParameter("name");
        String description =
            request.getParameter("description");
        int categoryId = Integer.parseInt(
            request.getParameter("categoryId").trim());
        BigDecimal price = new BigDecimal(
            request.getParameter("price").trim());
        BigDecimal discountPct = new BigDecimal(
            request.getParameter("discountPct").trim());
        int stockQuantity = Integer.parseInt(
            request.getParameter("stockQuantity").trim());
        String imageUrl =
            request.getParameter("imageUrl");

        if ("add".equals(action)) {
            Product product = new Product();
            product.setName(name);
            product.setDescription(description);
            product.setCategoryId(categoryId);
            product.setPrice(price);
            product.setDiscountPct(discountPct);
            product.setStockQuantity(stockQuantity);
            product.setImageUrl(imageUrl);
            productDAO.addProduct(product);
            response.sendRedirect(
                request.getContextPath()
                + "/admin/products?success=added");

        } else if ("edit".equals(action)) {
            int productId = Integer.parseInt(
                request.getParameter("productId").trim());
            Product product = new Product();
            product.setProductId(productId);
            product.setName(name);
            product.setDescription(description);
            product.setCategoryId(categoryId);
            product.setPrice(price);
            product.setDiscountPct(discountPct);
            product.setStockQuantity(stockQuantity);
            product.setImageUrl(imageUrl);
            productDAO.updateProduct(product);
            response.sendRedirect(
                request.getContextPath()
                + "/admin/products?success=updated");
        }
    }
}