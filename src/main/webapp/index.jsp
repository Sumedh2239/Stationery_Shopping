<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.shop.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Welcome to Stationery Shop</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="css/styles.css">
<style>
    body {
        background-image: url('images/banner.jpeg');
        background-size: cover;
        background-repeat: no-repeat;
        background-position: center;
        height: 100vh;
        margin: 0;
    }
</style>

</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container-fluid">
        <a class="navbar-brand" href="index.jsp">
            <img src="images/logo.png" alt="Logo" width="40" height="40"> Stationery Shop
        </a>
        <div class="collapse navbar-collapse justify-content-end">
            <ul class="navbar-nav">
                <li class="nav-item"><a class="nav-link" href="products">Shop</a></li>
                <li class="nav-item"><a class="nav-link" href="cart.jsp">Cart</a></li>
                <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Banner -->
<div class="container mt-4">
    <div class="p-5 mb-4 bg-light rounded-3 text-center shadow-sm">
        <h1 class="display-5 fw-bold">Welcome, <%= user.getName() %>!</h1>
        <p class="lead">Email: <%= user.getEmail() %></p>
        <p class="lead">Buy notebooks, pens, pencils, and all your school & office essentials online.</p>
        <a class="btn btn-primary btn-lg" href="products">Start Shopping</a>
    </div>
</div>

<!-- Featured Products -->
<div class="container">
    <h2 class="text-center mb-4">Featured Products</h2>
    <div class="row">
        <div class="col-md-4 mb-4">
            <div class="card h-100">
                <img src="images/notebook.jpg" class="card-img-top" alt="Notebook">
                <div class="card-body">
                    <h5 class="card-title">Notebook</h5>
                    <p class="card-text">A5 200-page ruled notebook.</p>
                </div>
            </div>
        </div>
        <div class="col-md-4 mb-4">
            <div class="card h-100">
                <img src="images/pen.jpg" class="card-img-top" alt="Pen">
                <div class="card-body">
                    <h5 class="card-title">Pen</h5>
                    <p class="card-text">Smooth-writing blue ball pen.</p>
                </div>
            </div>
        </div>
       <div class="col-md-4 mb-4">
            <div class="card h-100">
                <img src="images/pencil.jpg" class="card-img-top" alt="Pencil">
                <div class="card-body">
                    <h5 class="card-title">Pencil</h5>
                    <p class="card-text">HB graphite pencil for daily use.</p>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Footer -->
<footer class="text-center mt-4 mb-2">
    <p>&copy; 2025 Stationery Shop. All rights reserved.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="js/scripts.js"></script>
</body>
</html>
