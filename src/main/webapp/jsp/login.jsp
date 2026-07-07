<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - GiftStore</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: Arial, sans-serif;
            background: #f9f0f5;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .container {
            background: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 420px;
        }

        .logo {
            text-align: center;
            font-size: 40px;
            margin-bottom: 10px;
        }

        h2 {
            text-align: center;
            color: #c0392b;
            margin-bottom: 25px;
            font-size: 24px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            color: #555;
            font-size: 14px;
        }

        input {
            width: 100%;
            padding: 11px 12px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 14px;
            outline: none;
        }

        input:focus {
            border-color: #c0392b;
        }

        .btn {
            width: 100%;
            padding: 12px;
            background: #c0392b;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            margin-top: 5px;
        }

        .btn:hover { background: #a93226; }

        .error {
            background: #fde8e8;
            color: #c0392b;
            padding: 10px;
            border-radius: 8px;
            margin-bottom: 15px;
            text-align: center;
            font-size: 14px;
        }

        .success {
            background: #e8f8e8;
            color: #27ae60;
            padding: 10px;
            border-radius: 8px;
            margin-bottom: 15px;
            text-align: center;
            font-size: 14px;
        }

        .register-link {
            text-align: center;
            margin-top: 18px;
            font-size: 14px;
            color: #666;
        }

        .register-link a {
            color: #c0392b;
            font-weight: bold;
            text-decoration: none;
        }

        .divider {
            text-align: center;
            color: #aaa;
            margin: 15px 0;
            font-size: 13px;
        }
    </style>
</head>
<body>
<div class="container">

    <div class="logo">🎁</div>
    <h2>Welcome Back!</h2>

    <!-- Success Message -->
    <% if(request.getAttribute("success") != null) { %>
        <div class="success">
            ✅ <%= request.getAttribute("success") %>
        </div>
    <% } %>

    <!-- Error Message -->
    <% if(request.getAttribute("error") != null) { %>
        <div class="error">
            ❌ <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <form action="<%= request.getContextPath() %>/login"
          method="post">

        <div class="form-group">
            <label>Email Address</label>
            <input type="email" name="email"
                   placeholder="Enter your email"
                   required/>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password"
                   placeholder="Enter your password"
                   required/>
        </div>

        <button type="submit" class="btn">
            Login →
        </button>

    </form>

    <div class="divider">— or —</div>

    <div class="register-link">
        New to GiftStore?
        <a href="<%= request.getContextPath() %>/register">
            Create Account
        </a>
    </div>

</div>
</body>
</html>