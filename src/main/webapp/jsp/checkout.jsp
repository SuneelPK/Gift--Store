<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.List" %>
<%@ page import="com.giftstore.model.Product" %>
<%@ page import="com.giftstore.model.User" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Checkout - GiftStore</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: Arial, sans-serif;
            background: #f9f9f9;
        }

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

        .main {
            max-width: 1000px;
            margin: 30px auto;
            padding: 0 20px;
            display: flex;
            gap: 25px;
        }

        /* ── Left: Delivery Form ── */
        .delivery-form {
            flex: 1;
            background: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }

        .delivery-form h3 {
            font-size: 18px;
            color: #c0392b;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #f0f0f0;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            display: block;
            font-size: 13px;
            font-weight: bold;
            color: #555;
            margin-bottom: 5px;
        }

        input, select {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 14px;
            outline: none;
        }

        input:focus, select:focus {
            border-color: #c0392b;
        }

        .section-title {
            font-size: 15px;
            font-weight: bold;
            color: #c0392b;
            margin: 20px 0 12px;
        }

        /* ── Payment Options ── */
        .payment-options {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
            margin-top: 5px;
        }

        .payment-option {
            border: 2px solid #ddd;
            border-radius: 8px;
            padding: 12px;
            cursor: pointer;
            text-align: center;
            font-size: 14px;
        }

        .payment-option input[type="radio"] {
            margin-right: 6px;
            width: auto;
        }

        .payment-option:hover {
            border-color: #c0392b;
            background: #fde8e8;
        }

        .place-order-btn {
            width: 100%;
            padding: 14px;
            background: #c0392b;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            margin-top: 20px;
        }

        .place-order-btn:hover {
            background: #a93226;
        }

        /* ── Right: Order Summary ── */
        .order-summary {
            width: 320px;
            flex-shrink: 0;
        }

        .summary-box {
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            margin-bottom: 15px;
        }

        .summary-box h3 {
            font-size: 16px;
            color: #c0392b;
            margin-bottom: 15px;
            padding-bottom: 8px;
            border-bottom: 2px solid #f0f0f0;
        }

        .summary-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            font-size: 13px;
            color: #555;
        }

        .summary-item .item-name {
            flex: 1;
            padding-right: 10px;
        }

        .summary-total {
            display: flex;
            justify-content: space-between;
            font-size: 17px;
            font-weight: bold;
            color: #c0392b;
            border-top: 2px solid #f0f0f0;
            padding-top: 12px;
            margin-top: 5px;
        }

        .free-delivery {
            background: #e8f8e8;
            color: #27ae60;
            text-align: center;
            padding: 8px;
            border-radius: 6px;
            font-size: 13px;
            margin-top: 10px;
        }
    </style>
</head>
<body>

<!-- Navbar -->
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
User user = (User) request.getAttribute("user");
Map<Integer, Integer> cart =
    (Map<Integer, Integer>) request.getAttribute("cart");
List<Product> cartProductList =
    (List<Product>) request.getAttribute("cartProductList");
Double totalAmount =
    (Double) request.getAttribute("totalAmount");
String[] icons =
    {"🌹","🍫","🥮","🎁","🪔","🎂","🥜","🌸"};
%>

<div class="main">

    <!-- Left: Delivery Form -->
    <div class="delivery-form">
        <h3>🏠 Delivery Details</h3>

        <form action="<%= request.getContextPath()
                         %>/checkout" method="post">

            <div class="form-group">
                <label>Full Name *</label>
                <input type="text" name="deliveryName"
                       value="<%= user != null ?
                           user.getFullName() : "" %>"
                       required/>
            </div>

            <div class="form-group">
                <label>Phone Number *</label>
                <input type="text" name="deliveryPhone"
                       value="<%= user != null ?
                           user.getPhone() : "" %>"
                       maxlength="10" required/>
            </div>

            <div class="form-group">
                <label>Full Address *</label>
                <input type="text" name="deliveryAddress"
                       value="<%= user != null ?
                           user.getAddressLine1() : "" %>"
                       placeholder="House No, Street, Area"
                       required/>
            </div>

            <div class="form-group">
                <label>City *</label>
                <input type="text" name="deliveryCity"
                       value="<%= user != null ?
                           user.getCity() : "" %>"
                       required/>
            </div>

            <div class="form-group">
                <label>State *</label>
                <select name="deliveryState" required>
                    <option value="">Select State</option>
                    <option>Andhra Pradesh</option>
                    <option>Delhi</option>
                    <option>Gujarat</option>
                    <option>Karnataka</option>
                    <option>Kerala</option>
                    <option>Madhya Pradesh</option>
                    <option>Maharashtra</option>
                    <option>Punjab</option>
                    <option>Rajasthan</option>
                    <option>Tamil Nadu</option>
                    <option>Telangana</option>
                    <option>Uttar Pradesh</option>
                    <option>West Bengal</option>
                </select>
            </div>

            <div class="form-group">
                <label>Pincode *</label>
                <input type="text" name="deliveryPincode"
                       value="<%= user != null ?
                           user.getPincode() : "" %>"
                       maxlength="6" required/>
            </div>

            <!-- Payment Method -->
            <div class="section-title">
                💳 Payment Method
            </div>

            <div class="payment-options">
                <label class="payment-option">
                    <input type="radio" name="paymentMethod"
                           value="COD" checked/>
                    🚚 Cash on Delivery
                </label>
                <label class="payment-option">
                    <input type="radio" name="paymentMethod"
                           value="UPI"/>
                    📱 UPI Payment
                </label>
                <label class="payment-option">
                    <input type="radio" name="paymentMethod"
                           value="CARD"/>
                    💳 Credit/Debit Card
                </label>
                <label class="payment-option">
                    <input type="radio" name="paymentMethod"
                           value="NETBANKING"/>
                    🏦 Net Banking
                </label>
            </div>

            <button type="submit" class="place-order-btn">
                🎁 Place Order Now
            </button>

        </form>
    </div>

    <!-- Right: Order Summary -->
    <div class="order-summary">
        <div class="summary-box">
            <h3>📋 Order Summary</h3>
            <%
            int idx = 0;
            if(cartProductList != null) {
                for(Product p : cartProductList) {
                    int qty = cart.get(p.getProductId());
                    double sub =
                        p.getDiscountedPrice()
                         .doubleValue() * qty;
            %>
            <div class="summary-item">
                <span class="item-name">
                    <%= icons[idx % icons.length] %>
                    <%= p.getName() %>
                    x<%= qty %>
                </span>
                <span>
                    ₹<%= String.format("%.2f", sub) %>
                </span>
            </div>
            <%
                    idx++;
                }
            }
            %>
            <div class="summary-item">
                <span>Delivery</span>
                <span style="color:#27ae60;">FREE</span>
            </div>
            <div class="summary-total">
                <span>Total</span>
                <span>₹<%= String.format(
                    "%.2f", totalAmount) %></span>
            </div>
        </div>
        <div class="free-delivery">
            🚚 Free delivery across India!
        </div>
    </div>

</div>
</body>
</html>