package com.giftstore.servlet;

import com.giftstore.dao.ProductDAO;
import com.giftstore.dao.impl.ProductDAOImpl;
import com.giftstore.model.Product;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    private ProductDAO productDAO = new ProductDAOImpl();

    // ── Show Cart Page ─────────────────────────────────────────
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Get cart from session
        // Cart is Map<productId, quantity>
        Map<Integer, Integer> cart =
            (Map<Integer, Integer>)
            session.getAttribute("cart");

        if (cart == null) {
            cart = new HashMap<>();
            session.setAttribute("cart", cart);
        }

        // Build product details map for display
        // Map<productId, Product>
        Map<Integer, Product> cartProducts = new HashMap<>();
        double totalAmount = 0;

        for (Map.Entry<Integer, Integer> entry :
             cart.entrySet()) {
            Product p = productDAO.getProductById(
                    entry.getKey());
            if (p != null) {
                cartProducts.put(entry.getKey(), p);
                totalAmount +=
                    p.getDiscountedPrice().doubleValue()
                    * entry.getValue();
            }
        }

        request.setAttribute("cart",         cart);
        request.setAttribute("cartProducts", cartProducts);
        request.setAttribute("totalAmount",  totalAmount);

        request.getRequestDispatcher(
            "/jsp/cart.jsp").forward(request, response);
    }

    // ── Handle Cart Actions ────────────────────────────────────
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Get or create cart
        Map<Integer, Integer> cart =
            (Map<Integer, Integer>)
            session.getAttribute("cart");

        if (cart == null) {
            cart = new HashMap<>();
            session.setAttribute("cart", cart);
        }

        String action    = request.getParameter("action");
        String productIdParam =
                request.getParameter("productId");

        if (productIdParam != null) {
            int productId =
                    Integer.parseInt(productIdParam);

            if ("add".equals(action)) {
                // Add to cart or increase quantity
                cart.put(productId,
                    cart.getOrDefault(productId, 0) + 1);
                session.setAttribute("cartCount",
                    cart.size());
                response.sendRedirect(
                    request.getContextPath() + "/cart");

            } else if ("remove".equals(action)) {
                // Remove from cart
                cart.remove(productId);
                session.setAttribute("cartCount",
                    cart.size());
                response.sendRedirect(
                    request.getContextPath() + "/cart");

            } else if ("increase".equals(action)) {
                // Increase quantity
                cart.put(productId,
                    cart.getOrDefault(productId, 0) + 1);
                response.sendRedirect(
                    request.getContextPath() + "/cart");

            } else if ("decrease".equals(action)) {
                // Decrease quantity
                int qty = cart.getOrDefault(productId, 1);
                if (qty <= 1) {
                    cart.remove(productId);
                } else {
                    cart.put(productId, qty - 1);
                }
                session.setAttribute("cartCount",
                    cart.size());
                response.sendRedirect(
                    request.getContextPath() + "/cart");

            } else if ("clear".equals(action)) {
                // Clear entire cart
                cart.clear();
                session.setAttribute("cartCount", 0);
                response.sendRedirect(
                    request.getContextPath() + "/cart");
            }
        }
    }
}