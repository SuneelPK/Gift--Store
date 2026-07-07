<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.Map" %>
<%@ page import="com.giftstore.model.Product" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cart - GiftStore</title>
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

        h2 {
            font-size: 24px;
            color: #333;
            margin-bottom: 25px;
        }

        /* ── Cart Table ── */
        .cart-table {
            width: 100%;
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            margin-bottom: 20px;
        }

        .cart-table table {
            width: 100%;
            border-collapse: collapse;
        }

        .cart-table th {
            background: #c0392b;
            color: white;
            padding: 14px 16px;
            text-align: left;
            font-size: 14px;
        }

        .cart-table td {
            padding: 14px 16px;
            border-bottom: 1px solid #f0f0f0;
            font-size: 14px;
            vertical-align: middle;
        }

        .cart-table tr:last-child td {
            border-bottom: none;
        }

        .product-icon {
            font-size: 30px;
            margin-right: 10px;
        }

        /* ── Quantity Controls ── */
        .qty-controls {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .qty-btn {
            width: 28px;
            height: 28px;
            background: #f0f0f0;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .qty-btn:hover { background: #ddd; }

        .qty-num {
            font-size: 16px;
            font-weight: bold;
            min-width: 25px;
            text-align: center;
        }

        /* ── Remove Button ── */
        .remove-btn {
            background: none;
            border: none;
            color: #e74c3c;
            cursor: pointer;
            font-size: 18px;
        }

        /* ── Subtotal ── */
        .subtotal {
            font-weight: bold;
            color: #c0392b;
        }

        /* ── Summary Box ── */
        .summary {
            background: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }

        .summary h3 {
            font-size: 18px;
            margin-bottom: 15px;
            color: #333;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            font-size: 15px;
            color: #555;
        }

        .summary-total {
            display: flex;
            justify-content: space-between;
            font-size: 18px;
            font-weight: bold;
            color: #c0392b;
            border-top: 2px solid #f0f0f0;
            padding-top: 12px;
            margin-top: 5px;
        }

        .checkout-btn {
            display: block;
            width: 100%;
            padding: 13px;
            background: #c0392b;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
            margin-top: 15px;
        }

        .checkout-btn:hover { background: #a93226; }

        .continue-btn {
            display: block;
            text-align: center;
            margin-top: 12px;
            color: #c0392b;
            text-decoration: none;
            font-size: 14px;
        }

        /* ── Empty Cart ── */
        .empty-cart {
            text-align: center;
            padding: 60px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }

        .empty-cart .icon { font-size: 60px; }

        .empty-cart p {
            font-size: 18px;
            color: #999;
            margin: 15px 0;
        }

        .empty-cart a {
            display: inline-block;
            padding: 10px 30px;
            background: #c0392b;
            color: white;
            border-radius: 8px;
            text-decoration: none;
        }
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
        <%
        if(session.getAttribute("loggedUser") != null) {
        %>
            <a href="<%= request.getContextPath()
                         %>/my-orders">My Orders</a>
            <a href="<%= request.getContextPath()
                         %>/logout">Logout</a>
        <% } else { %>
            <a href="<%= request.getContextPath()
                         %>/login">Login</a>
            <a href="<%= request.getContextPath()
                         %>/register">Register</a>
        <% } %>
    </div>
</nav>

<!-- ── Main ── -->
<div class="main">
    <h2>🛒 My Cart</h2>

    <%
    Map<Integer, Integer> cart =
        (Map<Integer, Integer>)
        request.getAttribute("cart");
    Map<Integer, Product> cartProducts =
        (Map<Integer, Product>)
        request.getAttribute("cartProducts");
    Double totalAmount =
        (Double) request.getAttribute("totalAmount");
    String[] icons =
        {"🌹","🍫","🥮","🎁","🪔","🎂","🥜","🌸"};

    if(cart == null || cart.isEmpty()) {
    %>
        <!-- Empty Cart -->
        <div class="empty-cart">
            <div class="icon">🛒</div>
            <p>Your cart is empty!</p>
            <a href="<%= request.getContextPath()
                         %>/products">
                Shop Now →
            </a>
        </div>
    <% } else { %>

        <!-- Cart Table -->
        <div class="cart-table">
            <table>
                <tr>
                    <th>Product</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Subtotal</th>
                    <th>Remove</th>
                </tr>
                <%
                int idx = 0;
                for(Map.Entry<Integer, Integer>
                    entry : cart.entrySet()) {
                    int pid = entry.getKey();
                    int qty = entry.getValue();
                    Product p = cartProducts.get(pid);
                    if(p == null) continue;
                    double sub =
                        p.getDiscountedPrice()
                         .doubleValue() * qty;
                %>
                <tr>
                    <td>
                        <span class="product-icon">
                            <%= icons[idx % icons.length] %>
                        </span>
                        <%= p.getName() %>
                    </td>
                    <td>₹<%= p.getDiscountedPrice() %></td>
                    <td>
                        <div class="qty-controls">
                            <!-- Decrease -->
                            <form method="post"
                                  action="<%= request
                                  .getContextPath()
                                  %>/cart">
                                <input type="hidden"
                                       name="productId"
                                       value="<%= pid %>"/>
                                <input type="hidden"
                                       name="action"
                                       value="decrease"/>
                                <button class="qty-btn"
                                        type="submit">
                                    −
                                </button>
                            </form>
                            <span class="qty-num">
                                <%= qty %>
                            </span>
                            <!-- Increase -->
                            <form method="post"
                                  action="<%= request
                                  .getContextPath()
                                  %>/cart">
                                <input type="hidden"
                                       name="productId"
                                       value="<%= pid %>"/>
                                <input type="hidden"
                                       name="action"
                                       value="increase"/>
                                <button class="qty-btn"
                                        type="submit">
                                    +
                                </button>
                            </form>
                        </div>
                    </td>
                    <td class="subtotal">
                        ₹<%= String.format("%.2f", sub) %>
                    </td>
                    <td>
                        <form method="post"
                              action="<%= request
                              .getContextPath()
                              %>/cart">
                            <input type="hidden"
                                   name="productId"
                                   value="<%= pid %>"/>
                            <input type="hidden"
                                   name="action"
                                   value="remove"/>
                            <button class="remove-btn"
                                    type="submit">
                                🗑️
                            </button>
                        </form>
                    </td>
                </tr>
                <%
                    idx++;
                }
                %>
            </table>
        </div>

        <!-- Order Summary -->
        <div class="summary">
            <h3>📋 Order Summary</h3>
            <div class="summary-row">
                <span>Items (<%= cart.size() %>)</span>
                <span>₹<%= String.format(
                    "%.2f", totalAmount) %></span>
            </div>
            <div class="summary-row">
                <span>Delivery Charges</span>
                <span style="color:#27ae60;">FREE</span>
            </div>
            <div class="summary-total">
                <span>Total Amount</span>
                <span>₹<%= String.format(
                    "%.2f", totalAmount) %></span>
            </div>

            <%
            if(session.getAttribute("loggedUser") != null){
            %>
                <a href="<%= request.getContextPath()
                             %>/checkout"
                   class="checkout-btn">
                    Proceed to Checkout →
                </a>
            <% } else { %>
                <a href="<%= request.getContextPath()
                             %>/login"
                   class="checkout-btn">
                    Login to Checkout →
                </a>
            <% } %>

            <a href="<%= request.getContextPath()
                         %>/products"
               class="continue-btn">
                ← Continue Shopping
            </a>
        </div>

    <% } %>
</div>

</body>
</html>