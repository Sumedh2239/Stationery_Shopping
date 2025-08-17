<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, com.shop.model.Product" %>
<!DOCTYPE html>
<html>
<head>
    <title>Products</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-4">
    <h2 class="mb-4">Available Stationery</h2>
    <div class="row">
       <%
    List<Product> productList = (List<Product>) request.getAttribute("products");
    if (productList != null && !productList.isEmpty()) {
        for (Product p : productList) {
%>
    <div class="col-md-4 mb-4">
        <div class="card h-100">
           <img src="<%= request.getContextPath() + "/images/" + p.getImage() %>" alt="<%= p.getName() %>" width="100">

            <div class="card-body">
                <h5 class="card-title"><%= p.getName() %></h5>
                <p class="card-text"><%= p.getDescription() %></p>
                <p class="card-text"><strong>₹<%= p.getPrice() %></strong></p>
                <a href="cart?add=<%= p.getId() %>" class="btn btn-primary">Add to Cart</a>
            </div>
        </div>
    </div>
<%
        }
    } else {
%>
    <h4>No products found.</h4>
<%
    }
%>
<button onclick="window.location.href='<%= request.getContextPath() %>/index.jsp'" class="btn btn-primary">
    Go to Home
</button>

    </div>
</div>
</body>
</html>
