<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.giftstore.model.Product" %>
<%@ page import="com.giftstore.model.Category" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Products - GiftStore</title>
<style>
* { margin: 0; padding: 0; box-sizing: border-box; }
body { font-family: Arial, sans-serif; background: #f0f2f5; }
.navbar { background: #2c2c2c; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
.navbar .logo { color: white; font-size: 20px; font-weight: bold; }
.navbar a { color: #ccc; text-decoration: none; margin-left: 20px; font-size: 14px; }
.navbar a:hover { color: white; }
.main { max-width: 1100px; margin: 30px auto; padding: 0 20px; }
.page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
.page-title { font-size: 24px; color: #333; }
.add-btn { padding: 10px 20px; background: #27ae60; color: white; text-decoration: none; border-radius: 8px; font-size: 14px; }
.add-btn:hover { background: #219a52; }
.success-msg { background: #d4edda; color: #155724; padding: 12px 20px; border-radius: 8px; margin-bottom: 20px; }
.section { background: white; border-radius: 10px; padding: 25px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); }
table { width: 100%; border-collapse: collapse; }
th { background: #f8f8f8; padding: 12px 15px; text-align: left; font-size: 13px; color: #666; border-bottom: 2px solid #f0f0f0; }
td { padding: 12px 15px; font-size: 14px; border-bottom: 1px solid #f5f5f5; vertical-align: middle; }
tr:hover { background: #fafafa; }
.edit-btn { padding: 5px 12px; background: #3498db; color: white; text-decoration: none; border-radius: 5px; font-size: 12px; margin-right: 5px; }
.delete-btn { padding: 5px 12px; background: #e74c3c; color: white; text-decoration: none; border-radius: 5px; font-size: 12px; }
.edit-btn:hover { background: #2980b9; }
.delete-btn:hover { background: #c0392b; }
.stock-ok { color: #27ae60; font-weight: bold; }
.stock-low { color: #e74c3c; font-weight: bold; }
</style>
</head>
<body>
<nav class="navbar">
<div class="logo">🎁 GiftStore Admin</div>
<div>
<a href="<%=request.getContextPath()%>/admin/dashboard">Dashboard</a>
<a href="<%=request.getContextPath()%>/admin/products">Products</a>
<a href="<%=request.getContextPath()%>/admin/users">Users</a>
<a href="<%=request.getContextPath()%>/logout">Logout</a>
</div>
</nav>
<%
List<Product> products = (List<Product>) request.getAttribute("products");
String success = (String) request.getAttribute("success");
%>
<div class="main">
<div class="page-header">
<h2 class="page-title">🎁 Manage Products</h2>
<a href="<%=request.getContextPath()%>/admin/products?action=add" class="add-btn">+ Add New Product</a>
</div>
<%if(success != null){%>
<div class="success-msg">
<%if("added".equals(success)){%>✅ Product added successfully!
<%}else if("updated".equals(success)){%>✅ Product updated successfully!
<%}else if("deleted".equals(success)){%>✅ Product deleted successfully!
<%}%>
</div>
<%}%>
<div class="section">
<table>
<tr>
<th>ID</th>
<th>Product Name</th>
<th>Category</th>
<th>Price</th>
<th>Discount</th>
<th>Stock</th>
<th>Actions</th>
</tr>
<%if(products != null){for(Product p : products){%>
<tr>
<td>#<%=p.getProductId()%></td>
<td><%=p.getName()%></td>
<td><%=p.getCategoryName()%></td>
<td>₹<%=p.getPrice()%></td>
<td><%=p.getDiscountPct()!=null?p.getDiscountPct()+"%":"0%"%></td>
<td class="<%=p.getStockQuantity()>10?"stock-ok":"stock-low"%>"><%=p.getStockQuantity()%></td>
<td>
<a href="<%=request.getContextPath()%>/admin/products?action=edit&id=<%=p.getProductId()%>" class="edit-btn">✏️ Edit</a>
<a href="<%=request.getContextPath()%>/admin/products?action=delete&id=<%=p.getProductId()%>" class="delete-btn" onclick="return confirm('Delete this product?')">🗑️ Delete</a>
</td>
</tr>
<%}}%>
</table>
</div>
</div>
</body>
</html>