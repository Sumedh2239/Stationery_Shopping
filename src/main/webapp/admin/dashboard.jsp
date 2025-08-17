<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - Stationery Shop</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="../css/styles.css">
</head>
<body class="bg-light">

<!-- Admin Sidebar (Optional) -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <a class="navbar-brand" href="#">Admin Panel</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
        <ul class="navbar-nav ms-auto">
            <li class="nav-item">
                <a class="nav-link" href="manage-product.jsp">Manage Products</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="manage-orders.jsp">Manage Orders</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="../logout.jsp">Logout</a>
            </li>
        </ul>
    </div>
</nav>

<div class="container mt-5">
    <div class="row">
        <div class="col-12">
            <div class="card shadow-sm">
                <div class="card-body">
                    <h3 class="card-title text-center mb-4">Admin Dashboard</h3>

                    <!-- Admin Dashboard Overview -->
                    <div class="row">
                        <!-- Total Products -->
                        <div class="col-md-4">
                            <div class="card text-white bg-primary mb-3">
                                <div class="card-header">Total Products</div>
                                <div class="card-body">
                                    <h5 class="card-title">50</h5>
                                    <p class="card-text">Total number of products in the store.</p>
                                    <a href="manage-product.jsp" class="btn btn-light">Manage Products</a>
                                </div>
                            </div>
                        </div>

                        <!-- Total Orders -->
                        <div class="col-md-4">
                            <div class="card text-white bg-success mb-3">
                                <div class="card-header">Total Orders</div>
                                <div class="card-body">
                                    <h5 class="card-title">150</h5>
                                    <p class="card-text">Total number of orders placed.</p>
                                    <a href="manage-orders.jsp" class="btn btn-light">Manage Orders</a>
                                </div>
                            </div>
                        </div>

                        <!-- Pending Orders -->
                        <div class="col-md-4">
                            <div class="card text-white bg-warning mb-3">
                                <div class="card-header">Pending Orders</div>
                                <div class="card-body">
                                    <h5 class="card-title">12</h5>
                                    <p class="card-text">Orders that are pending approval or processing.</p>
                                    <a href="manage-orders.jsp" class="btn btn-light">View Orders</a>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Recent Orders (Optional Section) -->
                    <h5 class="mt-5">Recent Orders</h5>
                    <table class="table table-bordered">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Customer</th>
                                <th>Total Amount</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>1001</td>
                                <td>Sumedh Khedekar</td>
                                <td>$120.00</td>
                                <td>Pending</td>
                                <td><a href="#" class="btn btn-sm btn-primary">View</a></td>
                            </tr>
                            <tr>
                                <td>1002</td>
                                <td>Sanjana Khdekar</td>
                                <td>$75.00</td>
                                <td>Shipped</td>
                                <td><a href="#" class="btn btn-sm btn-primary">View</a></td>
                            </tr>
                            <tr>
                                <td>1003</td>
                                <td>Gaurav Khedekar</td>
                                <td>$50.00</td>
                                <td>Completed</td>
                                <td><a href="#" class="btn btn-sm btn-primary">View</a></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="../js/scripts.js"></script>
</body>
</html>
