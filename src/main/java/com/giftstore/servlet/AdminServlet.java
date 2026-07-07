package com.giftstore.servlet;

import com.giftstore.dao.OrderDAO;
import com.giftstore.dao.ProductDAO;
import com.giftstore.dao.UserDAO;
import com.giftstore.dao.impl.OrderDAOImpl;
import com.giftstore.dao.impl.ProductDAOImpl;
import com.giftstore.dao.impl.UserDAOImpl;
import com.giftstore.model.Order;
import com.giftstore.model.OrderItem;
import com.giftstore.model.Product;
import com.giftstore.model.User;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/dashboard")
public class AdminServlet extends HttpServlet {

    private OrderDAO   orderDAO   = new OrderDAOImpl();
    private ProductDAO productDAO = new ProductDAOImpl();
    private UserDAO    userDAO    = new UserDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // Must be logged in as admin
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("loggedUser");

        if (user == null || !user.isAdmin()) {
            response.sendRedirect(
                request.getContextPath() + "/login");
            return;
        }

        // Get all data for dashboard
        List<Order>   orders   = orderDAO.getAllOrders();
        List<Product> products = productDAO.getAllProducts();
        List<User>    users    = userDAO.getAllUsers();

        // Get items for each order
        for (Order order : orders) {
            List<OrderItem> items =
                orderDAO.getOrderItems(order.getOrderId());
            order.setOrderItems(items);
        }

        // Count stats
        int totalOrders    = orders.size();
        int totalProducts  = products.size();
        int totalUsers     = users.size();

        double totalRevenue = 0;
        for (Order o : orders) {
            if ("DELIVERED".equals(o.getStatus())) {
                totalRevenue +=
                    o.getTotalAmount().doubleValue();
            }
        }

        request.setAttribute("orders",        orders);
        request.setAttribute("products",      products);
        request.setAttribute("users",         users);
        request.setAttribute("totalOrders",   totalOrders);
        request.setAttribute("totalProducts", totalProducts);
        request.setAttribute("totalUsers",    totalUsers);
        request.setAttribute("totalRevenue",  totalRevenue);

        request.getRequestDispatcher(
            "/jsp/admin-dashboard.jsp")
            .forward(request, response);
    }

    // ── Update Order Status ────────────────────────────────────
    @Override
    protected void doPost(HttpServletRequest request,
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

        if ("updateStatus".equals(action)) {
            int orderId =
                Integer.parseInt(
                    request.getParameter("orderId"));
            String status =
                request.getParameter("status");
            orderDAO.updateOrderStatus(orderId, status);
        }

        response.sendRedirect(
            request.getContextPath() + "/admin/dashboard");
    }
}