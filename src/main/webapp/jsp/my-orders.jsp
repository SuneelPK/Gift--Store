<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.giftstore.model.Order" %>
<%@ page import="com.giftstore.model.OrderItem" %>
<%@ page import="com.giftstore.model.User" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Orders - GiftStore</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: Arial, sans-serif;
            background: #f9f9f9;
        }

        /* ── Navbar ── */
        .navbar {
            background: #c0392b;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .navbar .logo {
            color: white;
            font-size: 22px;
            font-weight: bold;
            text-decoration: none;
        }

        .navbar .nav-links a {
            color: white;
            text-decoration: none;
            margin-left: 20px;
            font-size: 14px;
        }

        /* ── Main ── */
        .main {
            max-width: 900px;
            margin: 30px auto;
            padding: 0 20px;
        }

        .page-title {
            font-size: 24px;
            color: #333;
            margin-bottom: 20px;
        }

        /* ── Success Banner ── */
        .success-banner {
            background: #e8f8e8;
            color: #27ae60;
            padding: 15px 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 15px;
            border-left: 4px solid #27ae60;
        }

        /* ── Order Card ── */
        .order-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            margin-bottom: 20px;
            overflow: hidden;
        }

        /* ── Order Header ── */
        .order-header {
            background: #fafafa;
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #f0f0f0;
            flex-wrap: wrap;
            gap: 10px;
        }

        .order-id {
            font-size: 15px;
            font-weight: bold;
            color: #333;
        }

        .order-date {
            font-size: 13px;
            color: #999;
        }

        .order-total {
            font-size: 16px;
            font-weight: bold;
            color: #c0392b;
        }

        /* ── Status Badge ── */
        .status-badge {
            padding: 5px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        .status-PLACED {
            background: #fff3cd;
            color: #856404;
        }

        .status-CONFIRMED {
            background: #cce5ff;
            color: #004085;
        }

        .status-SHIPPED {
            background: #d4edda;
            color: #155724;
        }

        .status-DELIVERED {
            background: #d4edda;
            color: #155724;
        }

        .status-CANCELLED {
            background: #f8d7da;
            color: #721c24;
        }

        /* ── Order Items ── */
        .order-items {
            padding: 15px 20px;
        }

        .order-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            border-bottom: 1px solid #f5f5f5;
            font-size: 14px;
        }

        .order-item:last-child {
            border-bottom: none;
        }

        .item-icon { font-size: 22px; margin-right: 10px; }

        .item-name { flex: 1; color: #333; }

        .item-qty {
            color: #999;
            font-size: 13px;
            margin: 0 15px;
        }

        .item-price {
            font-weight: bold;
            color: #c0392b;
        }

        /* ── Order Footer ── */
        .order-footer {
            background: #fafafa;
            padding: 12px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-top: 1px solid #f0f0f0;
            font-size: 13px;
            color: #666;
        }

        .payment-info {
            display: flex;
            gap: 20px;
        }

        .delivery-info {
            font-size: 13px;
            color: #666;
        }

        /* ── Empty Orders ── */
        .empty-orders {
            text-align: center;
            padding: 60px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }

        .empty-orders .icon { font-size: 60px; }

        .empty-orders p {
            font-size: 18px;
            color: #999;
            margin: 15px 0;
        }

        .empty-orders a {
            display: inline-block;
            padding: 10px 30px;
            background: #c0392b;
            color: white;
            border-radius: 8px;
            text-decoration: none;
        }

        /* ── Status Steps ── */
        .status-steps {
            display: flex;
            justify-content: space-between;
            padding: 15px 20px;
            background: #fff;
            border-top: 1px solid #f0f0f0;
        }

        .step {
            text-align: center;
            flex: 1;
            position: relative;
            font-size: 11px;
            color: #bbb;
        }

        .step.done { color: #27ae60; }
        .step.active { color: #c0392b; font-weight: bold; }

        .step-icon { font-size: 20px; }
    </style>
</head>
<body>

<!-- ── Navbar ── -->
<nav class="navbar">
    <a href="<%= request.getContextPath() %>/home"
       class="logo">🎁 GiftStore</a>
    <div class="nav-links">
        <a href="<%= request.getContextPath() %>/home">
            Home</a>
        <a href="<%= request.getContextPath() %>/products">
            Products</a>
        <a href="<%= request.getContextPath() %>/cart">
            🛒 Cart</a>
        <a href="<%= request.getContextPath() %>/my-orders">
            My Orders</a>
        <a href="<%= request.getContextPath() %>/logout">
            Logout</a>
    </div>
</nav>

<%
List<Order> orders =
    (List<Order>) request.getAttribute("orders");
String successOrderId =
    (String) request.getAttribute("successOrderId");
String[] icons =
    {"🌹","🍫","🥮","🎁","🪔","🎂","🥜","🌸"};
%>

<div class="main">

    <h2 class="page-title">📦 My Orders</h2>

    <!-- Success Banner -->
    <% if(successOrderId != null) { %>
    <div class="success-banner">
        🎉 Order #<%= successOrderId %> placed successfully!
        Your gift is on its way! 🎁
    </div>
    <% } %>

    <% if(orders == null || orders.isEmpty()) { %>

        <!-- No Orders -->
        <div class="empty-orders">
            <div class="icon">📦</div>
            <p>You have no orders yet!</p>
            <a href="<%= request.getContextPath()
                         %>/products">
                Start Shopping →
            </a>
        </div>

    <% } else {
        for(Order order : orders) {
    %>

    <!-- Order Card -->
    <div class="order-card">

        <!-- Order Header -->
        <div class="order-header">
            <div>
                <div class="order-id">
                    Order #<%= order.getOrderId() %>
                </div>
                <div class="order-date">
                    <%= order.getOrderDate() %>
                </div>
            </div>
            <span class="status-badge
                status-<%= order.getStatus() %>">
                <%= order.getStatus() %>
            </span>
            <div class="order-total">
                ₹<%= order.getTotalAmount() %>
            </div>
        </div>

        <!-- Status Steps -->
        <div class="status-steps">
            <%
            String st = order.getStatus();
            String[] steps = {"PLACED","CONFIRMED",
                              "SHIPPED","DELIVERED"};
            String[] stepIcons = {"📋","✅","🚚","🎁"};
            String[] stepNames = {"Placed","Confirmed",
                                  "Shipped","Delivered"};
            for(int s = 0; s < steps.length; s++) {
                boolean isDone = false;
                boolean isActive = steps[s].equals(st);
                // Mark steps as done
                for(int d = 0; d < steps.length; d++) {
                    if(steps[d].equals(st) && d > s) {
                        isDone = true;
                        break;
                    }
                }
                String cls = isDone ? "done" :
                    (isActive ? "active" : "");
            %>
            <div class="step <%= cls %>">
                <div class="step-icon">
                    <%= stepIcons[s] %>
                </div>
                <%= stepNames[s] %>
            </div>
            <% } %>
        </div>

        <!-- Order Items -->
        <div class="order-items">
            <%
            List<OrderItem> items = order.getOrderItems();
            int idx = 0;
            if(items != null) {
                for(OrderItem item : items) {
            %>
            <div class="order-item">
                <span class="item-icon">
                    <%= icons[idx % icons.length] %>
                </span>
                <span class="item-name">
                    <%= item.getProductName() %>
                </span>
                <span class="item-qty">
                    x<%= item.getQuantity() %>
                </span>
                <span class="item-price">
                    ₹<%= item.getSubtotal() %>
                </span>
            </div>
            <%
                    idx++;
                }
            }
            %>
        </div>

        <!-- Order Footer -->
<div class="order-footer">
    <div class="payment-info">
        <span>
            💳 <%= order.getPaymentMethod() %>
        </span>
        <span>
            🔖 <%= order.getPaymentStatus() %>
        </span>
    </div>

    <div class="delivery-info">
        📍 <%= order.getDeliveryCity() %>,
           <%= order.getDeliveryState() %>
    </div>
</div>

<!-- Cancel Order Button -->
<% if(!order.getStatus().equals("CANCELLED")
      && !order.getStatus().equals("DELIVERED")) { %>

<div style="padding:15px 20px;
            border-top:1px solid #f0f0f0;
            background:#fff;">

    <form action="<%= request.getContextPath() %>/cancelOrder"
          method="post">

        <input type="hidden"
               name="orderId"
               value="<%= order.getOrderId() %>">

        <button type="submit"
                style="
                background:#e74c3c;
                color:white;
                border:none;
                padding:10px 18px;
                border-radius:6px;
                cursor:pointer;
                font-size:14px;">

            ❌ Cancel Order

        </button>

    </form>

</div>

<% } %>

</div>

<% } } %>

</div>
</body>
</html>