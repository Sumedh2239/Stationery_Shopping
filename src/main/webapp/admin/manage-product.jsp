<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, com.shop.model.Product, com.shop.service.ProductService" %>
<%
    List<Product> products = ProductService.getAllProducts();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin - Manage Products</title>
    <link rel="stylesheet" href="../css/styles.css">
</head>
<body>
<div class="container">
    <h2>Manage Products</h2>

<form method="post" action="${pageContext.request.contextPath}/admin/products">

        <input type="hidden" name="action" value="add">
        <input name="name" placeholder="Product Name" required>
        <input name="description" placeholder="Description" required>
        <input name="price" type="number" step="0.01" placeholder="Price" required>
        <input name="image" placeholder="Image URL">
        <button type="submit">Add Product</button>
    </form>

    <h3>Existing Products</h3>
    <table>
        <tr><th>ID</th><th>Name</th><th>Price</th><th>Action</th></tr>
        <% for (Product p : products) { %>
            <tr>
                <td><%= p.getId() %></td>
                <td><%= p.getName() %></td>
                <td>₹<%= p.getPrice() %></td>
                <td>
 <form method="post" action="${pageContext.request.contextPath}/admin/products">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="id" value="<%= p.getId() %>">
                        <button type="submit">Delete</button>
                    </form>
                </td>
            </tr>
        <% } %>
    </table>
</div>
</body>
</html>
