<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.giftstore.model.Order" %>
<%@ page import="com.giftstore.model.OrderItem" %>
<%@ page import="com.giftstore.model.Product" %>
<%@ page import="com.giftstore.model.User" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - GiftStore</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: Arial, sans-serif;
            background: #f0f2f5;
        }

        /* ── Navbar ── */
        .navbar {
            background: #2c2c2c;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .navbar .logo {
            color: white;
            font-size: 20px;
            font-weight: bold;
        }

        .navbar .nav-links a {
            color: #ccc;
            text-decoration: none;
            margin-left: 20px;
            font-size: 14px;
        }

        .navbar .nav-links a:hover {
            color: white;
        }

        /* ── Main ── */
        .main {
            max-width: 1100px;
            margin: 30px auto;
            padding: 0 20px;
        }

        .page-title {
            font-size: 24px;
            color: #333;
            margin-bottom: 25px;
        }

        /* ── Stats Cards ── */
        .stats {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: white;
            border-radius: 10px;
            padding: 20px;
            text-align: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }

        .stat-card .icon {
            font-size: 35px;
            margin-bottom: 10px;
        }

        .stat-card .number {
            font-size: 28px;
            font-weight: bold;
            color: #c0392b;
        }

        .stat-card .label {
            font-size: 13px;
            color: #999;
            margin-top: 5px;
        }

        /* ── Section ── */
        .section {
            background: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            margin-bottom: 25px;
        }

        .section-title {
            font-size: 18px;
            color: #333;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #f0f0f0;
        }

        /* ── Table ── */
        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background: #f8f8f8;
            padding: 12px 15px;
            text-align: left;
            font-size: 13px;
            color: #666;
            border-bottom: 2px solid #f0f0f0;
        }

        td {
            padding: 12px 15px;
            font-size: 14px;
            border-bottom: 1px solid #f5f5f5;
            vertical-align: middle;
        }

        tr:hover { background: #fafafa; }

        /* ── Status Badge ── */
        .badge {
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: bold;
        }

        .badge-PLACED    { background:#fff3cd; color:#856404; }
        .badge-CONFIRMED { background:#cce5ff; color:#004085; }
        .badge-SHIPPED   { background:#d4edda; color:#155724; }
        .badge-DELIVERED { background:#d4edda; color:#155724; }
        .badge-CANCELLED { background:#f8d7da; color:#721c24; }

        /* ── Status Select ── */
        .status-form {
            display: flex;
            gap: 8px;
            align-items: center;
        }

        .status-select {
            padding: 5px 8px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 13px;
            outline: none;
        }

        .update-btn {
            padding: 5px 12px;
            background: #c0392b;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 12px;
        }

        .update-btn:hover { background: #a93226; }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar">
    <div class="logo">🎁 GiftStore Admin</div>
    <div class="nav-links">
        <a href="<%= request.getContextPath()
                     %>/admin/dashboard">Dashboard</a>
        <a href="<%= request.getContextPath() %>/products">
            View Store</a>
        <a href="<%= request.getContextPath() %>/logout">
            Logout</a>
    </div>
</nav>

<%
List<Order>   orders   =
    (List<Order>)   request.getAttribute("orders");
List<Product> products =
    (List<Product>) request.getAttribute("products");
List<User>    users    =
    (List<User>)    request.getAttribute("users");
int totalOrders   =
    (Integer) request.getAttribute("totalOrders");
int totalProducts =
    (Integer) request.getAttribute("totalProducts");
int totalUsers    =
    (Integer) request.getAttribute("totalUsers");
double totalRevenue =
    (Double) request.getAttribute("totalRevenue");
%>

<div class="main">

    <h2 class="page-title">📊 Admin Dashboard</h2>

    <!-- Stats -->
    <div class="stats">
        <div class="stat-card">
            <div class="icon">📦</div>
            <div class="number"><%= totalOrders %></div>
            <div class="label">Total Orders</div>
        </div>
        <div class="stat-card">
            <div class="icon">🎁</div>
            <div class="number"><%= totalProducts %></div>
            <div class="label">Total Products</div>
        </div>
        <div class="stat-card">
            <div class="icon">👥</div>
            <div class="number"><%= totalUsers %></div>
            <div class="label">Total Users</div>
        </div>
        <div class="stat-card">
            <div class="icon">💰</div>
            <div class="number">
                ₹<%= String.format("%.0f", totalRevenue) %>
            </div>
            <div class="label">Total Revenue</div>
        </div>
    </div>

    <!-- Orders Table -->
    <div class="section">
        <div class="section-title">📦 All Orders</div>
        <table>
            <tr>
                <th>Order ID</th>
                <th>Customer</th>
                <th>Items</th>
                <th>Amount</th>
                <th>Payment</th>
                <th>Status</th>
                <th>Update</th>
            </tr>
            <%
            if(orders != null) {
                for(Order o : orders) {
            %>
            <tr>
                <td>#<%= o.getOrderId() %></td>
                <td>
                    <%= o.getUserFullName() %><br/>
                    <small style="color:#999;">
                        <%= o.getDeliveryCity() %>
                    </small>
                </td>
                <td>
                    <%
                    List<OrderItem> items =
                        o.getOrderItems();
                    if(items != null) {
                        for(OrderItem item : items) {
                    %>
                    <small>
                        • <%= item.getProductName() %>
                        x<%= item.getQuantity() %>
                    </small><br/>
                    <%  } } %>
                </td>
                <td>
                    <strong>
                        ₹<%= o.getTotalAmount() %>
                    </strong>
                </td>
                <td><%= o.getPaymentMethod() %></td>
                <td>
                    <span class="badge
                        badge-<%= o.getStatus() %>">
                        <%= o.getStatus() %>
                    </span>
                </td>
                <td>
                    <form method="post"
                          action="<%= request.getContextPath()
                                     %>/admin/dashboard"
                          class="status-form">
                        <input type="hidden"
                               name="action"
                               value="updateStatus"/>
                        <input type="hidden"
                               name="orderId"
                               value="<%= o.getOrderId() %>"/>
                        <select name="status"
                                class="status-select">
                            <option value="PLACED"
                                <%= "PLACED".equals(
                                    o.getStatus()) ?
                                    "selected" : "" %>>
                                Placed
                            </option>
                            <option value="CONFIRMED"
                                <%= "CONFIRMED".equals(
                                    o.getStatus()) ?
                                    "selected" : "" %>>
                                Confirmed
                            </option>
                            <option value="SHIPPED"
                                <%= "SHIPPED".equals(
                                    o.getStatus()) ?
                                    "selected" : "" %>>
                                Shipped
                            </option>
                            <option value="DELIVERED"
                                <%= "DELIVERED".equals(
                                    o.getStatus()) ?
                                    "selected" : "" %>>
                                Delivered
                            </option>
                            <option value="CANCELLED"
                                <%= "CANCELLED".equals(
                                    o.getStatus()) ?
                                    "selected" : "" %>>
                                Cancelled
                            </option>
                        </select>
                        <button type="submit"
                                class="update-btn">
                            Update
                        </button>
                    </form>
                </td>
            </tr>
            <% } } %>
        </table>
    </div>

    <!-- Products Table -->
    <div class="section">
        <div class="section-title">🎁 All Products</div>
        <table>
            <tr>
                <th>ID</th>
                <th>Product Name</th>
                <th>Category</th>
                <th>Price</th>
                <th>Discount</th>
                <th>Stock</th>
                <th>Status</th>
            </tr>
            <%
            if(products != null) {
                for(Product p : products) {
            %>
            <tr>
                <td>#<%= p.getProductId() %></td>
                <td><%= p.getName() %></td>
                <td><%= p.getCategoryName() %></td>
                <td>₹<%= p.getPrice() %></td>
                <td>
                    <%= p.getDiscountPct() != null ?
                        p.getDiscountPct() + "%" : "0%" %>
                </td>
                <td>
                    <%= p.getStockQuantity() > 0 ?
                        p.getStockQuantity() :
                        "Out of Stock" %>
                </td>
                <td>
                    <span class="badge"
                          style="background:#d4edda;
                                 color:#155724;">
                        Active
                    </span>
                </td>
            </tr>
            <% } } %>
        </table>
    </div>

    <!-- Users Table -->
    <div class="section">
        <div class="section-title">👥 All Users</div>
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Phone</th>
                <th>City</th>
                <th>Role</th>
            </tr>
            <%
            if(users != null) {
                for(User u : users) {
            %>
            <tr>
                <td>#<%= u.getUserId() %></td>
                <td><%= u.getFullName() %></td>
                <td><%= u.getEmail() %></td>
                <td><%= u.getPhone() %></td>
                <td><%= u.getCity() %></td>
                <td>
                    <span class="badge"
                          style="<%= u.isAdmin() ?
                              "background:#cce5ff;color:#004085" :
                              "background:#f0f0f0;color:#555" %>">
                        <%= u.isAdmin() ? "Admin" : "Customer" %>
                    </span>
                </td>
            </tr>
            <% } } %>
        </table>
    </div>

</div>
</body>
</html>