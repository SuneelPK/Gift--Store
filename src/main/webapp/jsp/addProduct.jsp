<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Add Product</title>
</head>

<body>

<h2>Add Product</h2>

<form action="${pageContext.request.contextPath}/addProduct"
      method="post">

    Product Name:
    <input type="text" name="name" required>
    <br><br>

    Description:
    <input type="text" name="description" required>
    <br><br>

    Price:
    <input type="number" step="0.01"
           name="price" required>
    <br><br>

    Image URL:
    <input type="text" name="imageUrl">
    <br><br>

    Category ID:
    <input type="number" name="categoryId"
           required>
    <br><br>

    <button type="submit">
        Add Product
    </button>

</form>

</body>
</html>