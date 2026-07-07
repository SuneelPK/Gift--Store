<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.giftstore.model.User" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Users - GiftStore</title>
<style>
* { margin: 0; padding: 0; box-sizing: border-box; }
body { font-family: Arial, sans-serif; background: #f0f2f5; }
.navbar { background: #2c2c2c; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
.navbar .logo { color: white; font-size: 20px; font-weight: bold; }
.navbar a { color: #ccc; text-decoration: none; margin-left: 20px; font-size: 14px; }
.navbar a:hover { color: white; }
.main { max-width: 1100px; margin: 30px auto; padding: 0 20px; }
.page-title { font-size: 24px; color: #333; margin-bottom: 20px; }
.success-msg { background: #d4edda; color: #155724; padding: 12px 20px; border-radius: 8px; margin-bottom: 20px; }
.section { background: white; border-radius: 10px; padding: 25px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); }
table { width: 100%; border-collapse: collapse; }
th { background: #f8f8f8; padding: 12px 15px; text-align: left; font-size: 13px; color: #666; border-bottom: 2px solid #f0f0f0; }
td { padding: 12px 15px; font-size: 14px; border-bottom: 1px solid #f5f5f5; }
tr:hover { background: #fafafa; }
.badge-admin { background: #cce5ff; color: #004085; padding: 4px 10px; border-radius: 20px; font-size: 11px; font-weight: bold; }
.badge-user { background: #f0f0f0; color: #555; padding: 4px 10px; border-radius: 20px; font-size: 11px; }
.badge-active { background: #d4edda; color: #155724; padding: 4px 10px; border-radius: 20px; font-size: 11px; }
.badge-blocked { background: #f8d7da; color: #721c24; padding: 4px 10px; border-radius: 20px; font-size: 11px; }
.block-btn { padding: 5px 12px; background: #e74c3c; color: white; text-decoration: none; border-radius: 5px; font-size: 12px; }
.block-btn:hover { background: #c0392b; }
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
List<User> users = (List<User>) request.getAttribute("users");
String success = (String) request.getAttribute("success");
%>
<div class="main">
<h2 class="page-title">👥 Manage Users</h2>
<%if(success != null){%>
<div class="success-msg">✅ User blocked successfully!</div>
<%}%>
<div class="section">
<table>
<tr>
<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Phone</th>
<th>City</th>
<th>Role</th>
<th>Status</th>
<th>Action</th>
</tr>
<%if(users!=null){for(User u:users){%>
<tr>
<td>#<%=u.getUserId()%></td>
<td><%=u.getFullName()%></td>
<td><%=u.getEmail()%></td>
<td><%=u.getPhone()%></td>
<td><%=u.getCity()%></td>
<td><span class="<%=u.isAdmin()?"badge-admin":"badge-user"%>"><%=u.isAdmin()?"Admin":"Customer"%></span></td>
<td><span class="<%=u.isActive()?"badge-active":"badge-blocked"%>"><%=u.isActive()?"Active":"Blocked"%></span></td>
<td>
<%if(!u.isAdmin()){%>
<a href="<%=request.getContextPath()%>/admin/users?action=block&id=<%=u.getUserId()%>" class="block-btn" onclick="return confirm('Block this user?')">🚫 Block</a>
<%}else{%>
<span style="color:#999;">Admin</span>
<%}%>
</td>
</tr>
<%}}%>
</table>
</div>
</div>
</body>
</html>