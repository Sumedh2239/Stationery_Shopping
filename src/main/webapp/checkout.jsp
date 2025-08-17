<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Checkout</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-4">
    <h2>Checkout</h2>
    <% if (request.getAttribute("error") != null) { %>
        <p class="text-danger"><%= request.getAttribute("error") %></p>
    <% } %>

    <form action="checkout" method="post">
        <p>Are you sure you want to place the order?</p>
        <button type="submit" class="btn btn-success">Confirm Order</button>
        <a href="cart.jsp" class="btn btn-secondary">Cancel</a>
    </form>
</div>
<script src="js/scripts.js"></script>
<button onclick="window.location.href='<%= request.getContextPath() %>/index.jsp'" class="btn btn-primary">
    Go to Home
</button>

</body>
</html>
