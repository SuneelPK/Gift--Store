<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.giftstore.model.Product" %>
<%@ page import="com.giftstore.model.Category" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Product - GiftStore Admin</title>
<style>
* { margin: 0; padding: 0; box-sizing: border-box; }
body { font-family: Arial, sans-serif; background: #f0f2f5; }
.navbar { background: #2c2c2c; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
.navbar .logo { color: white; font-size: 20px; font-weight: bold; }
.navbar a { color: #ccc; text-decoration: none; margin-left: 20px; font-size: 14px; }
.main { max-width: 700px; margin: 30px auto; padding: 0 20px; }
.form-box { background: white; border-radius: 10px; padding: 30px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); }
.form-box h2 { font-size: 22px; color: #333; margin-bottom: 25px; padding-bottom: 10px; border-bottom: 2px solid #f0f0f0; }
.form-group { margin-bottom: 18px; }
label { display: block; font-size: 13px; font-weight: bold; color: #555; margin-bottom: 6px; }
input, select, textarea { width: 100%; padding: 10px 12px; border: 1px solid #ddd; border-radius: 8px; font-size: 14px; outline: none; }
input:focus, select:focus, textarea:focus { border-color: #c0392b; }
textarea { height: 100px; resize: vertical; }
.row { display: flex; gap: 15px; }
.row .form-group { flex: 1; }
.submit-btn { width: 100%; padding: 13px; background: #c0392b; color: white; border: none; border-radius: 8px; font-size: 16px; cursor: pointer; margin-top: 10px; }
.submit-btn:hover { background: #a93226; }
.back-link { display: inline-block; margin-bottom: 20px; color: #c0392b; text-decoration: none; font-size: 14px; }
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
Product p = (Product) request.getAttribute("product");
List<Category> categories = (List<Category>) request.getAttribute("categories");
boolean editMode = request.getAttribute("editMode") != null;
%>
<div class="main">
<a href="<%=request.getContextPath()%>/admin/products" class="back-link">← Back to Products</a>
<div class="form-box">
<h2><%=editMode ? "✏️ Edit Product" : "➕ Add New Product"%></h2>
<form action="<%=request.getContextPath()%>/admin/products" method="post">
<input type="hidden" name="action" value="<%=editMode?"edit":"add"%>"/>
<%if(editMode && p != null){%>
<input type="hidden" name="productId" value="<%=p.getProductId()%>"/>
<%}%>
<div class="form-group">
<label>Product Name *</label>
<input type="text" name="name" value="<%=editMode&&p!=null?p.getName():""%>" placeholder="Enter product name" required/>
</div>
<div class="form-group">
<label>Category *</label>
<select name="categoryId" required>
<option value="">Select Category</option>
<%if(categories!=null){for(Category cat:categories){%>
<option value="<%=cat.getCategoryId()%>" <%=editMode&&p!=null&&p.getCategoryId()==cat.getCategoryId()?"selected":""%>><%=cat.getName()%></option>
<%}}%>
</select>
</div>
<div class="form-group">
<label>Description</label>
<textarea name="description" placeholder="Enter product description"><%=editMode&&p!=null?p.getDescription():""%></textarea>
</div>
<div class="row">
<div class="form-group">
<label>Price (₹) *</label>
<input type="number" name="price" value="<%=editMode&&p!=null?p.getPrice():""%>" placeholder="0.00" step="0.01" required/>
</div>
<div class="form-group">
<label>Discount (%)</label>
<input type="number" name="discountPct" value="<%=editMode&&p!=null?p.getDiscountPct():"0"%>" placeholder="0" step="0.01"/>
</div>
</div>
<div class="row">
<div class="form-group">
<label>Stock Quantity *</label>
<input type="number" name="stockQuantity" value="<%=editMode&&p!=null?p.getStockQuantity():""%>" placeholder="0" required/>
</div>
<div class="form-group">
<label>Image URL</label>
<input type="text" name="imageUrl" value="<%=editMode&&p!=null&&p.getImageUrl()!=null?p.getImageUrl():""%>" placeholder="images/product.jpg"/>
</div>
</div>
<button type="submit" class="submit-btn"><%=editMode?"Update Product":"Add Product"%></button>
</form>
</div>
</div>
</body>
</html>