<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, com.shop.model.CartItem" %>
<!DOCTYPE html>
<html>
<head>
    <title>Your Cart</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-4">
    <h2>Your Shopping Cart</h2>
    <%
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
    %>
        <p>Your cart is empty. <a href="products">Shop now</a>.</p>
    <%
        } else {
            double grandTotal = 0;
    %>
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>Product</th><th>Price</th><th>Quantity</th><th>Total</th><th>Action</th>
                </tr>
            </thead>
            <tbody>
            <% for (CartItem item : cart) {
                double total = item.getTotalPrice();
                grandTotal += total;
            %>
                <tr>
                    <td><%= item.getProduct().getName() %></td>
                    <td>₹<%= item.getProduct().getPrice() %></td>
                    <td><%= item.getQuantity() %></td>
                    <td>₹<%= total %></td>
                    <td><a href="cart?remove=<%= item.getProduct().getId() %>" class="btn btn-danger btn-sm">Remove</a></td>
                </tr>
            <% } %>
            </tbody>
        </table>
        <h4>Total: ₹<%= grandTotal %></h4>
        <a href="checkout.jsp" class="btn btn-success">Proceed to Checkout</a>
    <%
        }
    %>
</div>
<script src="js/scripts.js"></script>
<button onclick="window.location.href='<%= request.getContextPath() %>/index.jsp'" class="btn btn-primary">
    Go to Home
</button>

</body>
</html>
