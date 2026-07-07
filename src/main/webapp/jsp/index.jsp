<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Gift Store</title>

    <style>
        body{
            font-family: Arial;
            margin:0;
            padding:0;
        }

        nav{
            background:#333;
            padding:15px;
        }

        nav a{
            color:white;
            text-decoration:none;
            margin-right:20px;
            font-size:18px;
        }

        nav a:hover{
            color:yellow;
        }

        .container{
            padding:40px;
            text-align:center;
        }
    </style>
</head>

<body>

<nav>

    <a href="${pageContext.request.contextPath}/products">Products</a>
</nav>

<div class="container">
    <h1>Welcome to Gift Store</h1>

    <p>
        Browse all available gifts and categories.
    </p>
</div>

</body>
</html>