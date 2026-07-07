package com.giftstore.servlet;

import com.giftstore.dao.ProductDAO;
import com.giftstore.dao.impl.ProductDAOImpl;
import com.giftstore.model.Product;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;

import java.io.IOException;

@WebServlet("/product")
public class ProductDetailServlet extends HttpServlet {

    private ProductDAO productDAO = new ProductDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");

        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect(
                request.getContextPath() + "/products");
            return;
        }

        int productId = Integer.parseInt(idParam.trim());
        Product product = productDAO.getProductById(productId);

        if (product == null) {
            response.sendRedirect(
                request.getContextPath() + "/products");
            return;
        }

        request.setAttribute("product", product);
        request.getRequestDispatcher(
            "/jsp/product-detail.jsp")
            .forward(request, response);
    }
}