<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, com.shop.model.Order, com.shop.model.OrderItem" %>
<%
    List<Order> orders = (List<Order>) request.getAttribute("orders");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin - Orders</title>
    <link rel="stylesheet" href="../css/styles.css">
</head>
<body>
<div class="container">
    <h2>Customer Orders</h2>

    <% if (orders != null && !orders.isEmpty()) { %>
        <% for (Order o : orders) { %>
            <div class="order-box">
                <p><strong>Customer:</strong> <%= o.getCustomerEmail() %></p>
                <p><strong>Total:</strong> ₹<%= o.getTotalAmount() %></p>
                <ul>
                    <% for (OrderItem item : o.getItems()) { %>
                        <li>Product ID: <%= item.getProductId() %> | Qty: <%= item.getQuantity() %> | ₹<%= item.getPrice() %></li>
                    <% } %>
                </ul>
                <hr>
            </div>
        <% } %>
    <% } else { %>
        <p>No orders yet.</p>
    <% } %>
</div>
</body>
</html>
