package com.giftstore.servlet;

import com.giftstore.dao.OrderDAO;
import com.giftstore.dao.ProductDAO;
import com.giftstore.dao.impl.OrderDAOImpl;
import com.giftstore.dao.impl.ProductDAOImpl;
import com.giftstore.model.Order;
import com.giftstore.model.OrderItem;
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
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    private OrderDAO orderDAO = new OrderDAOImpl();
    private ProductDAO productDAO = new ProductDAOImpl();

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

        Map<Integer, Integer> cart =
                (Map<Integer, Integer>)
                session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect(
                request.getContextPath() + "/cart");
            return;
        }

        double total = 0;
        List<Product> cartProductList =
                new ArrayList<>();

        for (Map.Entry<Integer, Integer>
                entry : cart.entrySet()) {
            Product p = productDAO.getProductById(
                    entry.getKey());
            if (p != null) {
                cartProductList.add(p);
                total += p.getDiscountedPrice()
                        .doubleValue()
                        * entry.getValue();
            }
        }

        request.setAttribute("user", user);
        request.setAttribute("cart", cart);
        request.setAttribute("cartProductList",
                cartProductList);
        request.setAttribute("totalAmount", total);

        request.getRequestDispatcher(
                "/jsp/checkout.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(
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

        Map<Integer, Integer> cart =
                (Map<Integer, Integer>)
                session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect(
                request.getContextPath() + "/cart");
            return;
        }

        String deliveryName =
                request.getParameter("deliveryName");
        String deliveryPhone =
                request.getParameter("deliveryPhone");
        String deliveryAddress =
                request.getParameter("deliveryAddress");
        String deliveryCity =
                request.getParameter("deliveryCity");
        String deliveryState =
                request.getParameter("deliveryState");
        String deliveryPincode =
                request.getParameter("deliveryPincode");
        String paymentMethod =
                request.getParameter("paymentMethod");

        double total = 0;
        List<OrderItem> orderItems = new ArrayList<>();
        List<Product> orderedProducts =
                new ArrayList<>();

        for (Map.Entry<Integer, Integer>
                entry : cart.entrySet()) {
            Product p = productDAO.getProductById(
                    entry.getKey());
            if (p != null) {
                int qty = entry.getValue();
                BigDecimal unitPrice =
                        p.getDiscountedPrice();
                BigDecimal subtotal =
                        unitPrice.multiply(
                        new BigDecimal(qty));
                total += subtotal.doubleValue();

                OrderItem item = new OrderItem();
                item.setProductId(p.getProductId());
                item.setProductName(p.getName());
                item.setQuantity(qty);
                item.setUnitPrice(unitPrice);
                item.setSubtotal(subtotal);
                orderItems.add(item);
                orderedProducts.add(p);
            }
        }

        Order order = new Order();
        order.setUserId(user.getUserId());
        order.setTotalAmount(new BigDecimal(
                String.format("%.2f", total)));
        order.setDeliveryName(deliveryName);
        order.setDeliveryPhone(deliveryPhone);
        order.setDeliveryAddress(deliveryAddress);
        order.setDeliveryCity(deliveryCity);
        order.setDeliveryState(deliveryState);
        order.setDeliveryPincode(deliveryPincode);
        order.setPaymentMethod(paymentMethod);

        int orderId = orderDAO.placeOrder(order);

        if (orderId > 0) {
            for (OrderItem item : orderItems) {
                item.setOrderId(orderId);
            }
            orderDAO.addOrderItems(orderItems);

            cart.clear();
            session.setAttribute("cartCount", 0);

            response.sendRedirect(
                request.getContextPath()
                + "/order-confirmation?orderId="
                + orderId);
        } else {
            request.setAttribute("error",
                    "Order failed! Please try again.");
            response.sendRedirect(
                request.getContextPath() + "/checkout");
        }
    }
}