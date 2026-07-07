package com.giftstore.servlet;

import com.giftstore.dao.OrderDAO;
import com.giftstore.dao.impl.OrderDAOImpl;
import com.giftstore.model.Order;
import com.giftstore.model.OrderItem;
import com.giftstore.model.User;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/my-orders")
public class MyOrdersServlet extends HttpServlet {

    private OrderDAO orderDAO = new OrderDAOImpl();

    // ── Show My Orders Page ────────────────────────────────────
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // Must be logged in
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("loggedUser");

        if (user == null) {
            response.sendRedirect(
                request.getContextPath() + "/login");
            return;
        }

        // Get all orders for this user
        List<Order> orders =
            orderDAO.getOrdersByUser(user.getUserId());

        // Get items for each order
        for (Order order : orders) {
            List<OrderItem> items =
                orderDAO.getOrderItems(order.getOrderId());
            order.setOrderItems(items);
        }

        // Check if coming from successful order placement
        String success = request.getParameter("success");
        if (success != null && !success.isEmpty()) {
            request.setAttribute("successOrderId", success);
        }

        request.setAttribute("orders", orders);
        request.setAttribute("user",   user);

        request.getRequestDispatcher(
            "/jsp/my-orders.jsp").forward(request, response);
    }
}