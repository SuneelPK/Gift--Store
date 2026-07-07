<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.giftstore.model.Category" %>
<%@ page import="com.giftstore.model.Product" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Products - GiftStore</title>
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
            position: sticky;
            top: 0;
            z-index: 100;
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

        /* ── Search Bar ── */
        .search-bar {
            background: white;
            padding: 20px 30px;
            display: flex;
            gap: 10px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
        }

        .search-bar input {
            flex: 1;
            padding: 10px 15px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 14px;
            outline: none;
        }

        .search-bar input:focus {
            border-color: #c0392b;
        }

        .search-bar button {
            padding: 10px 25px;
            background: #c0392b;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 14px;
        }

        /* ── Main Layout ── */
        .main {
            display: flex;
            gap: 20px;
            padding: 25px 30px;
        }

        /* ── Sidebar ── */
        .sidebar {
            width: 220px;
            flex-shrink: 0;
        }

        .sidebar h3 {
            font-size: 16px;
            color: #c0392b;
            margin-bottom: 15px;
            padding-bottom: 8px;
            border-bottom: 2px solid #c0392b;
        }

        .sidebar a {
            display: block;
            padding: 9px 12px;
            text-decoration: none;
            color: #555;
            border-radius: 6px;
            font-size: 14px;
            margin-bottom: 5px;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #fde8e8;
            color: #c0392b;
            font-weight: bold;
        }

        /* ── Products Area ── */
        .products-area { flex: 1; }

        .products-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .products-header h2 {
            font-size: 20px;
            color: #333;
        }

        .products-count {
            font-size: 14px;
            color: #999;
        }

        /* ── Products Grid ── */
        .products-grid {
            display: grid;
            grid-template-columns:
                repeat(auto-fill, minmax(210px, 1fr));
            gap: 20px;
        }

        .product-card {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            transition: transform 0.2s;
        }

        .product-card:hover {
            transform: translateY(-4px);
        }

        .product-img {
            width: 100%;
            height: 170px;
            background: #fde8e8;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 55px;
        }

        .product-info { padding: 14px; }

        .product-name {
            font-size: 14px;
            font-weight: bold;
            color: #333;
            margin-bottom: 4px;
            height: 40px;
            overflow: hidden;
        }

        .product-category {
            font-size: 12px;
            color: #999;
            margin-bottom: 8px;
        }

        .price-row {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 5px;
            margin-bottom: 10px;
        }

        .product-price {
            font-size: 17px;
            color: #c0392b;
            font-weight: bold;
        }

        .original-price {
            font-size: 12px;
            color: #bbb;
            text-decoration: line-through;
        }

        .discount-badge {
            background: #27ae60;
            color: white;
            font-size: 10px;
            padding: 2px 6px;
            border-radius: 8px;
        }

        .view-btn {
            display: block;
            text-align: center;
            padding: 8px;
            background: #c0392b;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-size: 13px;
        }

        .view-btn:hover { background: #a93226; }

        .no-products {
            text-align: center;
            padding: 60px;
            color: #999;
            font-size: 16px;
        }

        /* ── Stock Badge ── */
        .out-of-stock {
            font-size: 11px;
            color: #e74c3c;
            margin-bottom: 8px;
        }

        .in-stock {
            font-size: 11px;
            color: #27ae60;
            margin-bottom: 8px;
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

<!-- ── Search Bar ── -->
<div class="search-bar">
    <form action="<%= request.getContextPath() %>/products"
          method="get" style="display:flex;flex:1;gap:10px;">
        <input type="text" name="keyword"
               placeholder="Search gifts... (roses, sweets, diwali)"
               value="<%= request.getAttribute("keyword") != null
                          ? request.getAttribute("keyword") : "" %>"/>
        <button type="submit">🔍 Search</button>
    </form>
</div>

<!-- ── Main Layout ── -->
<div class="main">

    <!-- Sidebar Categories -->
    <div class="sidebar">
        <h3>📂 Categories</h3>
        <a href="<%= request.getContextPath() %>/products"
           class="<%= request.getAttribute("selectedCategory")
                       == null &&
                       request.getAttribute("keyword")
                       == null ? "active" : "" %>">
            All Products
        </a>
        <%
        List<Category> categories =
            (List<Category>) request.getAttribute("categories");
        Integer selectedCat =
            (Integer) request.getAttribute("selectedCategory");
        if(categories != null) {
            for(Category cat : categories) {
        %>
        <a href="<%= request.getContextPath()
                     %>/products?categoryId=
                     <%= cat.getCategoryId() %>"
           class="<%= selectedCat != null &&
                       selectedCat == cat.getCategoryId()
                       ? "active" : "" %>">
            <%= cat.getName() %>
        </a>
        <% } } %>
    </div>

    <!-- Products Area -->
    <div class="products-area">
        <%
        List<Product> products =
            (List<Product>) request.getAttribute("products");
        String[] icons =
            {"🌹","🍫","🥮","🎁","🪔","🎂","🥜","🌸",
             "🎀","🧸","🪷","🍬"};
        %>

        <div class="products-header">
            <h2>🎁 All Gifts</h2>
            <span class="products-count">
                <%= products != null ? products.size() : 0 %>
                products found
            </span>
        </div>

        <% if(products == null || products.isEmpty()) { %>
            <div class="no-products">
                😔 No products found.<br/>
                <a href="<%= request.getContextPath()
                             %>/products">View all products</a>
            </div>
        <% } else { %>
        <div class="products-grid">
        <%
        int k = 0;
        for(Product p : products) {
        %>
            <div class="product-card">
                <div class="product-img">
                    <%= icons[k % icons.length] %>
                </div>
                <div class="product-info">
                    <div class="product-name">
                        <%= p.getName() %>
                    </div>
                    <div class="product-category">
                        <%= p.getCategoryName() %>
                    </div>

                    <% if(p.getStockQuantity() > 0) { %>
                        <div class="in-stock">
                            ✅ In Stock
                            (<%= p.getStockQuantity() %> left)
                        </div>
                    <% } else { %>
                        <div class="out-of-stock">
                            ❌ Out of Stock
                        </div>
                    <% } %>

                    <div class="price-row">
                        <span class="product-price">
                            ₹<%= p.getDiscountedPrice() %>
                        </span>
                        <%
                        if(p.getDiscountPct() != null &&
                           p.getDiscountPct().doubleValue() > 0){
                        %>
                        <span class="original-price">
                            ₹<%= p.getPrice() %>
                        </span>
                        <span class="discount-badge">
                            <%= p.getDiscountPct().intValue()
                                %>% OFF
                        </span>
                        <% } %>
                    </div>

                    <a href="<%= request.getContextPath()
                                 %>/product?id=
                                 <%= p.getProductId() %>"
                       class="view-btn">
                        View Details →
                    </a>
                </div>
            </div>
        <%
            k++;
        }
        %>
        </div>
        <% } %>
    </div>
</div>

</body>
</html>