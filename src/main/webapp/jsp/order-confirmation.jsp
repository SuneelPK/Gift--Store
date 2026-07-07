<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Date" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.giftstore.model.Order" %>
<%@ page import="com.giftstore.model.OrderItem" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Confirmed - GiftStore</title>
<style>
* { margin: 0; padding: 0; box-sizing: border-box; }
body { font-family: Arial, sans-serif; background: #f9f9f9; }
.navbar { background: #c0392b; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
.navbar .logo { color: white; font-size: 22px; font-weight: bold; text-decoration: none; }
.navbar a { color: white; text-decoration: none; margin-left: 20px; font-size: 14px; }
.main { max-width: 800px; margin: 30px auto; padding: 0 20px; }

/* Success Banner */
.success-banner {
    background: linear-gradient(135deg, #27ae60, #2ecc71);
    color: white;
    border-radius: 12px;
    padding: 30px;
    text-align: center;
    margin-bottom: 25px;
}
.success-banner .tick { font-size: 60px; margin-bottom: 10px; }
.success-banner h2 { font-size: 28px; margin-bottom: 8px; }
.success-banner p { font-size: 16px; opacity: 0.9; }
.order-id-badge {
    background: rgba(255,255,255,0.2);
    padding: 8px 20px;
    border-radius: 20px;
    font-size: 18px;
    font-weight: bold;
    display: inline-block;
    margin-top: 12px;
}

/* Delivery Date Card */
.delivery-card {
    background: white;
    border-radius: 12px;
    padding: 20px 25px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08);
    margin-bottom: 20px;
    display: flex;
    align-items: center;
    gap: 20px;
    border-left: 5px solid #27ae60;
}
.delivery-icon { font-size: 45px; }
.delivery-info h3 { font-size: 18px; color: #333; margin-bottom: 5px; }
.delivery-date { font-size: 22px; font-weight: bold; color: #27ae60; }
.delivery-note { font-size: 13px; color: #999; margin-top: 4px; }

/* Order Details Card */
.card {
    background: white;
    border-radius: 12px;
    padding: 25px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08);
    margin-bottom: 20px;
}
.card-title {
    font-size: 18px;
    font-weight: bold;
    color: #333;
    margin-bottom: 20px;
    padding-bottom: 10px;
    border-bottom: 2px solid #f0f0f0;
}

/* Order Items */
.order-item {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 12px 0;
    border-bottom: 1px solid #f5f5f5;
}
.order-item:last-child { border-bottom: none; }
.item-left { display: flex; align-items: center; gap: 12px; }
.item-icon { font-size: 28px; }
.item-name { font-size: 15px; font-weight: bold; color: #333; }
.item-qty { font-size: 13px; color: #999; }
.item-price { font-size: 16px; font-weight: bold; color: #c0392b; }

/* Info Grid */
.info-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 15px;
}
.info-item label {
    font-size: 12px;
    color: #999;
    display: block;
    margin-bottom: 4px;
    text-transform: uppercase;
}
.info-item span {
    font-size: 15px;
    color: #333;
    font-weight: bold;
}

/* Total Row */
.total-row {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 15px 0;
    border-top: 2px solid #f0f0f0;
    margin-top: 10px;
}
.total-label { font-size: 18px; font-weight: bold; color: #333; }
.total-amount { font-size: 24px; font-weight: bold; color: #c0392b; }

/* Status Steps */
.status-steps {
    display: flex;
    justify-content: space-between;
    padding: 20px 0;
}
.step { text-align: center; flex: 1; }
.step-icon { font-size: 28px; margin-bottom: 5px; }
.step-name { font-size: 12px; color: #999; }
.step.active .step-name { color: #27ae60; font-weight: bold; }
.step.active .step-icon { filter: none; }
.step-line {
    flex: 1;
    height: 2px;
    background: #f0f0f0;
    margin: 20px -10px 0;
}
.step-line.done { background: #27ae60; }

/* Action Buttons */
.actions {
    display: flex;
    gap: 15px;
    margin-top: 20px;
}
.btn-primary {
    flex: 1;
    padding: 13px;
    background: #c0392b;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 15px;
    cursor: pointer;
    text-align: center;
    text-decoration: none;
    display: block;
}
.btn-secondary {
    flex: 1;
    padding: 13px;
    background: white;
    color: #c0392b;
    border: 2px solid #c0392b;
    border-radius: 8px;
    font-size: 15px;
    cursor: pointer;
    text-align: center;
    text-decoration: none;
    display: block;
}
.btn-primary:hover { background: #a93226; }
.btn-secondary:hover { background: #fde8e8; }
</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar">
    <a href="<%=request.getContextPath()%>/home" class="logo">🎁 GiftStore</a>
    <div>
        <a href="<%=request.getContextPath()%>/products">Products</a>
        <a href="<%=request.getContextPath()%>/my-orders">My Orders</a>
        <a href="<%=request.getContextPath()%>/logout">Logout</a>
    </div>
</nav>

<%
Order order = (Order) request.getAttribute("order");
Date minDelivery = (Date) request.getAttribute("minDelivery");
Date maxDelivery = (Date) request.getAttribute("maxDelivery");
SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy");
SimpleDateFormat sdf2 = new SimpleDateFormat("dd MMM yyyy, hh:mm a");
String[] icons = {"🌹","🍫","🥮","🎁","🪔","🎂","🥜","🌸"};
%>

<div class="main">

    <!-- Success Banner -->
    <div class="success-banner">
        <div class="tick">🎉</div>
        <h2>Order Placed Successfully!</h2>
        <p>Thank you for shopping with GiftStore!</p>
        <div class="order-id-badge">
            Order #<%=order != null ? order.getOrderId() : ""%>
        </div>
    </div>

    <!-- Delivery Date Card -->
    <div class="delivery-card">
        <div class="delivery-icon">🚚</div>
        <div class="delivery-info">
            <h3>Expected Delivery Date</h3>
            <div class="delivery-date">
                <%=sdf.format(minDelivery)%> —
                <%=sdf.format(maxDelivery)%>
            </div>
            <div class="delivery-note">
                🕐 Delivery within 5-7 business days
                | 📦 Free shipping across India
            </div>
        </div>
    </div>

    <%if(order != null){%>

    <!-- Order Status -->
    <div class="card">
        <div class="card-title">📋 Order Status</div>
        <div class="status-steps">
            <div class="step active">
                <div class="step-icon">✅</div>
                <div class="step-name">Order Placed</div>
            </div>
            <div class="step-line done"></div>
            <div class="step">
                <div class="step-icon">📦</div>
                <div class="step-name">Processing</div>
            </div>
            <div class="step-line"></div>
            <div class="step">
                <div class="step-icon">🚚</div>
                <div class="step-name">Shipped</div>
            </div>
            <div class="step-line"></div>
            <div class="step">
                <div class="step-icon">🎁</div>
                <div class="step-name">Delivered</div>
            </div>
        </div>
    </div>

    <!-- Order Items -->
    <div class="card">
        <div class="card-title">🛍️ Order Items</div>
        <%
        List<OrderItem> items = order.getOrderItems();
        int idx = 0;
        if(items != null){
            for(OrderItem item : items){
        %>
        <div class="order-item">
            <div class="item-left">
                <span class="item-icon">
                    <%=icons[idx % icons.length]%>
                </span>
                <div>
                    <div class="item-name">
                        <%=item.getProductName()%>
                    </div>
                    <div class="item-qty">
                        Quantity: <%=item.getQuantity()%>
                        × ₹<%=item.getUnitPrice()%>
                    </div>
                </div>
            </div>
            <div class="item-price">
                ₹<%=item.getSubtotal()%>
            </div>
        </div>
        <%idx++;}}%>

        <!-- Total -->
        <div class="total-row">
            <span class="total-label">
                Total Amount
            </span>
            <span class="total-amount">
                ₹<%=order.getTotalAmount()%>
            </span>
        </div>
    </div>

    <!-- Order & Delivery Info -->
    <div class="card">
        <div class="card-title">
            📍 Order & Delivery Details
        </div>
        <div class="info-grid">
            <div class="info-item">
                <label>Order Date</label>
                <span>
                    <%=order.getOrderDate() != null ?
                        sdf2.format(order.getOrderDate())
                        : "Just now"%>
                </span>
            </div>
            <div class="info-item">
                <label>Payment Method</label>
                <span><%=order.getPaymentMethod()%></span>
            </div>
            <div class="info-item">
                <label>Deliver To</label>
                <span><%=order.getDeliveryName()%></span>
            </div>
            <div class="info-item">
                <label>Contact</label>
                <span><%=order.getDeliveryPhone()%></span>
            </div>
            <div class="info-item">
                <label>Delivery Address</label>
                <span><%=order.getDeliveryAddress()%></span>
            </div>
            <div class="info-item">
                <label>City & State</label>
                <span>
                    <%=order.getDeliveryCity()%>,
                    <%=order.getDeliveryState()%>
                    - <%=order.getDeliveryPincode()%>
                </span>
            </div>
            <div class="info-item">
                <label>Order Status</label>
                <span style="color:#27ae60;">
                    <%=order.getStatus()%>
                </span>
            </div>
            <div class="info-item">
                <label>Expected Delivery</label>
                <span style="color:#27ae60;">
                    <%=sdf.format(minDelivery)%> to
                    <%=sdf.format(maxDelivery)%>
                </span>
            </div>
        </div>
    </div>

    <%}%>

    <!-- Action Buttons -->
    <div class="actions">
        <a href="<%=request.getContextPath()%>/my-orders"
           class="btn-primary">
            📦 Track My Order
        </a>
        <a href="<%=request.getContextPath()%>/products"
           class="btn-secondary">
            🛍️ Continue Shopping
        </a>
    </div>

</div>
</body>
</html>