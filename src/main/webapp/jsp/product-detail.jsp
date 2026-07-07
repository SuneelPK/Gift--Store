<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.giftstore.model.Product" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Product Detail - GiftStore</title>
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

        .navbar .nav-links a:hover {
            text-decoration: underline;
        }

        .main {
            max-width: 900px;
            margin: 30px auto;
            padding: 0 20px;
        }

        .back-link {
            display: inline-block;
            margin-bottom: 20px;
            color: #c0392b;
            text-decoration: none;
            font-size: 14px;
        }

        .back-link:hover {
            text-decoration: underline;
        }

        .product-box {
            background: white;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
            display: flex;
            gap: 30px;
            padding: 30px;
        }

        .product-image {
            width: 280px;
            height: 280px;
            background: #fde8e8;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 100px;
            flex-shrink: 0;
        }

        .product-info { flex: 1; }

        .category-tag {
            background: #fde8e8;
            color: #c0392b;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            display: inline-block;
            margin-bottom: 12px;
        }

        .product-name {
            font-size: 24px;
            font-weight: bold;
            color: #333;
            margin-bottom: 15px;
        }

        .price-row {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 15px;
        }

        .current-price {
            font-size: 28px;
            font-weight: bold;
            color: #c0392b;
        }

        .original-price {
            font-size: 18px;
            color: #bbb;
            text-decoration: line-through;
        }

        .discount-badge {
            background: #27ae60;
            color: white;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 13px;
        }

        .stock-info {
            font-size: 14px;
            margin-bottom: 20px;
        }

        .in-stock  { color: #27ae60; }
        .out-stock { color: #e74c3c; }

        .description {
            font-size: 15px;
            color: #666;
            line-height: 1.6;
            margin-bottom: 25px;
            padding: 15px;
            background: #f9f9f9;
            border-radius: 8px;
        }

        .add-to-cart-form {
            display: flex;
            gap: 15px;
            align-items: center;
        }

        .qty-input {
            width: 70px;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 16px;
            text-align: center;
        }

        .add-btn {
            padding: 12px 30px;
            background: #c0392b;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
        }

        .add-btn:hover { background: #a93226; }

        .features {
            margin-top: 20px;
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }

        .feature {
            background: #f0f9f0;
            color: #27ae60;
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 13px;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar">
    <a href="<%=request.getContextPath()%>/home"
       class="logo">🎁 GiftStore</a>
    <div class="nav-links">
        <a href="<%=request.getContextPath()%>/home">
            Home</a>
        <a href="<%=request.getContextPath()%>/products">
            Products</a>
        <a href="<%=request.getContextPath()%>/cart">
            🛒 Cart</a>
        <%if(session.getAttribute("loggedUser") != null){%>
            <a href="<%=request.getContextPath()%>/my-orders">
                My Orders</a>
            <a href="<%=request.getContextPath()%>/logout">
                Logout</a>
        <%} else {%>
            <a href="<%=request.getContextPath()%>/login">
                Login</a>
            <a href="<%=request.getContextPath()%>/register">
                Register</a>
        <%}%>
    </div>
</nav>

<%
Product p = (Product) request.getAttribute("product");
String[] icons = {
    "🌹","🍫","🥮","🎁","🪔","🎂",
    "🥜","🌸","🎀","🧸","🪷","🍬",
    "🌺","🎊","🎈","🪄"
};
String icon = icons[p.getProductId() % icons.length];
%>

<div class="main">

    <a href="<%=request.getContextPath()%>/products"
       class="back-link">
        ← Back to Products
    </a>

    <div class="product-box">

        <!-- Product Image -->
        <div class="product-image">
            <%=icon%>
        </div>

        <!-- Product Info -->
        <div class="product-info">

            <span class="category-tag">
                🏷️ <%=p.getCategoryName()%>
            </span>

            <div class="product-name">
                <%=p.getName()%>
            </div>

            <!-- Price -->
            <div class="price-row">
                <span class="current-price">
                    ₹<%=p.getDiscountedPrice()%>
                </span>
                <%if(p.getDiscountPct() != null &&
                     p.getDiscountPct().doubleValue() > 0){%>
                <span class="original-price">
                    ₹<%=p.getPrice()%>
                </span>
                <span class="discount-badge">
                    <%=p.getDiscountPct().intValue()%>% OFF
                </span>
                <%}%>
            </div>

            <!-- Stock -->
            <div class="stock-info">
                <%if(p.getStockQuantity() > 0){%>
                    <span class="in-stock">
                        ✅ In Stock
                        (<%=p.getStockQuantity()%> items left)
                    </span>
                <%} else {%>
                    <span class="out-stock">
                        ❌ Out of Stock
                    </span>
                <%}%>
            </div>

            <!-- Description -->
            <div class="description">
                📝 <%=p.getDescription()%>
            </div>

            <!-- Add to Cart -->
            <%if(p.getStockQuantity() > 0){%>
            <form action="<%=request.getContextPath()%>/cart"
                  method="post"
                  class="add-to-cart-form">
                <input type="hidden"
                       name="action"
                       value="add"/>
                <input type="hidden"
                       name="productId"
                       value="<%=p.getProductId()%>"/>
                <input type="number"
                       name="quantity"
                       value="1"
                       min="1"
                       max="<%=p.getStockQuantity()%>"
                       class="qty-input"/>
                <button type="submit" class="add-btn">
                    🛒 Add to Cart
                </button>
            </form>
            <%}%>

            <!-- Features -->
            <div class="features">
                <span class="feature">🚚 Free Delivery</span>
                <span class="feature">🎁 Gift Wrapped</span>
                <span class="feature">↩️ Easy Returns</span>
                <span class="feature">⭐ Quality Assured</span>
            </div>

        </div>
    </div>
</div>

</body>
</html>