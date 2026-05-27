<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Management - ToyLand</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        .navbar { background: #1a1a2e !important; }
        .navbar-brand { color: #f5a623 !important; font-weight: 800; }
        .nav-link { color: white !important; }
        .page-header {
            background: linear-gradient(135deg, #1a1a2e, #0f3460);
            color: white;
            padding: 40px 0;
            margin-bottom: 30px;
        }
        .stat-card {
            border: none;
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: 0.3s;
        }
        .order-table {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
        }
        .badge-pending { background: #fff3cd; color: #856404; }
        .badge-completed { background: #d4edda; color: #155724; }
        .badge-cancelled { background: #f8d7da; color: #721c24; }
        .btn-action { border-radius: 8px; font-size: 0.85rem; font-weight: 600; }
        .date-text { font-size: 0.8rem; color: #666; }
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand" href="/">🧸 ToyLand Admin</a>
        <div class="navbar-nav ms-auto">
            <a class="nav-link" href="/toys"><i class="bi bi-box"></i> Inventory</a>
            <a class="nav-link active" href="/orders"><i class="bi bi-cart-check"></i> Orders</a>
        </div>
    </div>
</nav>

<div class="page-header">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-md-6">
                <h2 class="fw-bold mb-1">Order Management</h2>
                <p class="mb-0" style="color:#ccc;">Track and manage customer transactions</p>
            </div>
            <div class="col-md-6">
                <div class="row g-3">
                    <div class="col-4">
                        <div class="stat-card bg-white text-center text-dark">
                            <h4 class="fw-bold mb-0">${totalOrders}</h4>
                            <small class="text-muted">Total Orders</small>
                        </div>
                    </div>
                    <div class="col-4">
                        <div class="stat-card bg-white text-center text-warning">
                            <h4 class="fw-bold mb-0">${pendingCount}</h4>
                            <small class="text-muted">Pending</small>
                        </div>
                    </div>
                    <div class="col-4">
                        <div class="stat-card bg-white text-center text-success">
                            <h4 class="fw-bold mb-0">${completedCount}</h4>
                            <small class="text-muted">Completed</small>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="container mb-5">

    <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
        <div class="d-flex gap-2">
            <a href="/orders?sort=price" class="btn btn-outline-dark btn-sm ${sortBy == 'price' ? 'active' : ''}">
                <i class="bi bi-sort-numeric-down"></i> Sort by Price (Selection Sort)
            </a>
            <a href="/orders" class="btn btn-outline-secondary btn-sm">Reset</a>
        </div>
        <a href="/orders/place" class="btn btn-warning fw-bold shadow-sm">
            <i class="bi bi-plus-circle"></i> Place New Order
        </a>
    </div>

    <div class="order-table table-responsive">
        <table class="table table-hover mb-0">
            <thead class="table-dark">
            <tr>
                <th>Order ID</th>
                <th>Order Date</th>
                <th>Customer</th>
                <th>Toy Name</th>
                <th>Qty</th>
                <th>Total Price</th>
                <th>Status</th>
                <th class="text-center">Actions</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="order" items="${orders}">
                <tr class="align-middle">
                    <td class="fw-bold text-primary">${order.orderId}</td>
                    <td><span class="date-text"><i class="bi bi-calendar3 me-1"></i>${order.orderDate}</span></td>
                    <td><small class="text-muted"><i class="bi bi-person me-1"></i>${order.userId}</small></td>
                    <td>${order.toyName}</td>
                    <td><span class="badge bg-light text-dark border px-2">${order.quantity}</span></td>
                    <td class="fw-bold text-success">LKR ${order.totalPrice}</td>
                    <td>
                        <span class="badge ${order.status == 'PENDING' ? 'badge-pending' : (order.status == 'COMPLETED' ? 'badge-completed' : 'badge-cancelled')}">
                                ${order.status}
                        </span>
                    </td>
                    <td class="text-center">
                        <div class="d-flex gap-1 justify-content-center">
                            <c:if test="${order.status == 'PENDING'}">
                                <a href="/orders/complete/${order.orderId}" class="btn btn-success btn-sm btn-action" title="Mark as Completed">
                                    <i class="bi bi-check-lg"></i>
                                </a>
                                <a href="/orders/cancel/${order.orderId}" class="btn btn-warning btn-sm btn-action" title="Cancel Order">
                                    <i class="bi bi-x-lg"></i>
                                </a>
                            </c:if>
                            <a href="/orders/delete/${order.orderId}" class="btn btn-outline-danger btn-sm btn-action"
                               onclick="return confirm('Delete order ${order.orderId}?')" title="Delete Record">
                                <i class="bi bi-trash"></i>
                            </a>
                        </div>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty orders}">
                <tr>
                    <td colspan="8" class="text-center py-5 text-muted">
                        <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                        No orders currently available in the system.
                    </td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>