package com.giftstore.servlet;

import com.giftstore.dao.OrderDAO;
import com.giftstore.dao.impl.OrderDAOImpl;
import com.giftstore.model.Order;
import com.giftstore.model.OrderItem;
import com.giftstore.model.User;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.Calendar;
import java.util.Date;
import java.util.List;

@WebServlet("/order-confirmation")
public class OrderConfirmationServlet
        extends HttpServlet {

    private OrderDAO orderDAO = new OrderDAOImpl();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute(
                "loggedUser");

        if (user == null) {
            response.sendRedirect(
                request.getContextPath() + "/login");
            return;
        }

        String orderIdParam =
                request.getParameter("orderId");

        if (orderIdParam == null
                || orderIdParam.trim().isEmpty()) {
            response.sendRedirect(
                request.getContextPath() + "/home");
            return;
        }

        int orderId = Integer.parseInt(
                orderIdParam.trim());

        Order order = orderDAO.getOrderById(orderId);
        List<OrderItem> items =
                orderDAO.getOrderItems(orderId);

        if (order != null) {
            order.setOrderItems(items);
        }

        // Calculate expected delivery date
        // 5-7 business days from now
        Calendar calendar = Calendar.getInstance();
        calendar.add(Calendar.DAY_OF_MONTH, 5);
        Date minDelivery = calendar.getTime();
        calendar.add(Calendar.DAY_OF_MONTH, 2);
        Date maxDelivery = calendar.getTime();

        request.setAttribute("order", order);
        request.setAttribute("minDelivery",
                minDelivery);
        request.setAttribute("maxDelivery",
                maxDelivery);

        request.getRequestDispatcher(
                "/jsp/order-confirmation.jsp")
                .forward(request, response);
    }
}