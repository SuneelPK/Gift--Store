<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - GiftStore</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: Arial, sans-serif;
            background: #f9f0f5;
            display: flex;
            justify-content: center;
            padding: 30px 20px;
        }

        .container {
            background: white;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 550px;
        }

        h2 {
            text-align: center;
            color: #c0392b;
            margin-bottom: 25px;
            font-size: 26px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #555;
            font-size: 14px;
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

        .btn {
            width: 100%;
            padding: 12px;
            background: #c0392b;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            margin-top: 10px;
        }

        .btn:hover { background: #a93226; }

        .error {
            background: #fde8e8;
            color: #c0392b;
            padding: 10px;
            border-radius: 8px;
            margin-bottom: 15px;
            text-align: center;
        }

        .success {
            background: #e8f8e8;
            color: #27ae60;
            padding: 10px;
            border-radius: 8px;
            margin-bottom: 15px;
            text-align: center;
        }

        .login-link {
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
        }

        .login-link a { color: #c0392b; }

        .section-title {
            font-size: 15px;
            font-weight: bold;
            color: #c0392b;
            margin: 15px 0 10px;
            border-bottom: 1px solid #eee;
            padding-bottom: 5px;
        }

        .logo {
            text-align: center;
            font-size: 30px;
            margin-bottom: 5px;
        }
    </style>
</head>
<body>
<div class="container">

    <div class="logo">🎁</div>
    <h2>Create Account</h2>

    <!-- Error Message -->
    <% if(request.getAttribute("error") != null) { %>
        <div class="error">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <form action="<%= request.getContextPath() %>/register"
          method="post">

        <!-- Personal Details -->
        <div class="section-title">👤 Personal Details</div>

        <div class="form-group">
            <label>Full Name *</label>
            <input type="text" name="fullName"
                   placeholder="Enter your full name"
                   required/>
        </div>

        <div class="form-group">
            <label>Email Address *</label>
            <input type="email" name="email"
                   placeholder="Enter your email"
                   required/>
        </div>

        <div class="form-group">
            <label>Password *</label>
            <input type="password" name="password"
                   placeholder="Create a password"
                   required/>
        </div>

        <div class="form-group">
            <label>Phone Number *</label>
            <input type="text" name="phone"
                   placeholder="10-digit mobile number"
                   maxlength="10" required/>
        </div>

        <div class="form-group">
            <label>Gender</label>
            <select name="gender">
                <option value="">Select Gender</option>
                <option value="Male">Male</option>
                <option value="Female">Female</option>
                <option value="Other">Other</option>
            </select>
        </div>

        <div class="form-group">
            <label>Date of Birth</label>
            <input type="date" name="dateOfBirth"/>
        </div>

        <!-- Address Details -->
        <div class="section-title">🏠 Address Details</div>

        <div class="form-group">
            <label>Address Line 1 *</label>
            <input type="text" name="addressLine1"
                   placeholder="House/Flat No, Street"
                   required/>
        </div>

        <div class="form-group">
            <label>Address Line 2</label>
            <input type="text" name="addressLine2"
                   placeholder="Area, Landmark (optional)"/>
        </div>

        <div class="form-group">
            <label>City *</label>
            <input type="text" name="city"
                   placeholder="Your city"
                   required/>
        </div>

        <div class="form-group">
            <label>State *</label>
            <select name="state" required>
                <option value="">Select State</option>
                <option>Andhra Pradesh</option>
                <option>Arunachal Pradesh</option>
                <option>Assam</option>
                <option>Bihar</option>
                <option>Chhattisgarh</option>
                <option>Delhi</option>
                <option>Goa</option>
                <option>Gujarat</option>
                <option>Haryana</option>
                <option>Himachal Pradesh</option>
                <option>Jharkhand</option>
                <option>Karnataka</option>
                <option>Kerala</option>
                <option>Madhya Pradesh</option>
                <option>Maharashtra</option>
                <option>Manipur</option>
                <option>Meghalaya</option>
                <option>Mizoram</option>
                <option>Nagaland</option>
                <option>Odisha</option>
                <option>Punjab</option>
                <option>Rajasthan</option>
                <option>Sikkim</option>
                <option>Tamil Nadu</option>
                <option>Telangana</option>
                <option>Tripura</option>
                <option>Uttar Pradesh</option>
                <option>Uttarakhand</option>
                <option>West Bengal</option>
            </select>
        </div>

        <div class="form-group">
            <label>Pincode *</label>
            <input type="text" name="pincode"
                   placeholder="6-digit pincode"
                   maxlength="6" required/>
        </div>

        <button type="submit" class="btn">
            🎁 Register Now
        </button>

    </form>

    <div class="login-link">
        Already have an account?
        <a href="<%= request.getContextPath() %>/login">
            Login here
        </a>
    </div>

</div>
</body>
</html>