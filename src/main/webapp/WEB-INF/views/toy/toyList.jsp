<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Toy List - ToyLand</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        .navbar { background: #1a1a2e !important; }
        .navbar-brand { color: #f5a623 !important; font-weight: 800; }
        .nav-link { color: white !important; }
        .nav-link:hover { color: #f5a623 !important; }
        .page-header { background: linear-gradient(135deg, #1a1a2e, #0f3460); color: white; padding: 30px 0; }
        .toy-card { border: none; border-radius: 15px; box-shadow: 0 5px 15px rgba(0,0,0,0.08); transition: all 0.3s; overflow: hidden; }
        .toy-card:hover { transform: translateY(-8px); box-shadow: 0 15px 30px rgba(0,0,0,0.15); }
        .toy-emoji-box { background: linear-gradient(135deg, #f8f9fa, #e9ecef); padding: 25px; text-align: center; font-size: 3.5rem; }
        .badge-age { background: #f5a623; color: #1a1a2e; font-weight: 700; padding: 4px 10px; border-radius: 20px; font-size: 0.8rem; }
        .badge-category { background: #e3f2fd; color: #1565c0; font-weight: 600; padding: 4px 10px; border-radius: 20px; font-size: 0.8rem; }
        .btn-edit { background: #f5a623; color: #1a1a2e; border: none; border-radius: 8px; font-weight: 600; }
        .btn-edit:hover { background: #e09000; color: #1a1a2e; }
        .btn-delete { background: #ff4757; color: white; border: none; border-radius: 8px; }
        .btn-delete:hover { background: #c0392b; color: white; }
        .btn-buy { background: #2ed573; color: white; border: none; border-radius: 8px; font-weight: 700; }
        .btn-buy:hover { background: #26af5a; color: white; }
        .search-input { border-radius: 50px; border: 2px solid #e0e0e0; padding: 8px 20px; }
        .filter-card { border: none; border-radius: 15px; box-shadow: 0 3px 10px rgba(0,0,0,0.06); }
        .stock-low { color: #ff4757; font-weight: 600; }
        .stock-ok { color: #2ed573; font-weight: 600; }
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg sticky-top">
    <div class="container">
        <a class="navbar-brand" href="/">🧸 ToyLand</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <i class="bi bi-list text-white fs-4"></i>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto align-items-center">
                <li class="nav-item"><a class="nav-link" href="/"><i class="bi bi-house"></i> Home</a></li>
                <li class="nav-item"><a class="nav-link active" href="/toys"><i class="bi bi-grid"></i> Toys</a></li>

                <%-- ✅ ඇඩ්මින්ට පේන ලින්ක් --%>
                <c:if test="${not empty sessionScope.loggedInUser and sessionScope.loggedInUser.role eq 'ADMIN'}">
                    <li class="nav-item"><a class="nav-link" href="/orders"><i class="bi bi-cart"></i> Orders</a></li>
                    <li class="nav-item"><a class="nav-link" href="/admin/users"><i class="bi bi-people"></i> Users</a></li>
                </c:if>

                <%-- ✅ සාමාන්‍ය යූසර්ට පේන "My Orders" ලින්ක් එක --%>
                <c:if test="${not empty sessionScope.loggedInUser and sessionScope.loggedInUser.role eq 'USER'}">
                    <li class="nav-item">
                        <a class="nav-link text-info" href="/orders">
                            <i class="bi bi-bag-check"></i> My Orders
                        </a>
                    </li>
                </c:if>

                <c:choose>
                    <c:when test="${not empty sessionScope.loggedInUser}">
                        <li class="nav-item ms-lg-3">
                            <span class="badge bg-warning text-dark p-2">
                                <i class="bi bi-person-circle"></i> ${sessionScope.loggedInUser.fullName}
                            </span>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-danger" href="/logout"><i class="bi bi-box-arrow-right"></i> Logout</a>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item"><a class="nav-link text-warning" href="/login"><i class="bi bi-lock"></i> Login</a></li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>

<div class="page-header">
    <div class="container">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <h2 class="fw-bold mb-1"><i class="bi bi-grid-fill"></i> Toy Inventory</h2>
                <p class="mb-0" style="color:#ccc;">Total: <strong style="color:#f5a623;">${toyCount}</strong> toys available</p>
            </div>
            <c:if test="${not empty sessionScope.loggedInUser and sessionScope.loggedInUser.role eq 'ADMIN'}">
                <a href="/toys/add" class="btn fw-bold" style="background:#f5a623; color:#1a1a2e; border-radius:10px; padding:10px 20px;">
                    <i class="bi bi-plus-circle"></i> Add New Toy
                </a>
            </c:if>
        </div>
    </div>
</div>

<div class="container mt-4">

    <%-- ✅ ඕඩර් එකක් දැම්මම පේන Success Alert එක --%>
    <c:if test="${param.orderSuccess}">
        <div class="alert alert-success alert-dismissible fade show rounded-3 shadow-sm border-0 mb-4"
             style="background: #2ed573; color: white;">
            <i class="bi bi-bag-check-fill me-2 fs-5"></i>
            <strong>Success!</strong> Your order has been placed successfully.
            <a href="/orders" class="text-white fw-bold text-decoration-underline ms-2">View My Orders</a>
            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <%-- අනිත් Success Messages --%>
    <c:if test="${not empty successMessage}">
        <div class="alert alert-success alert-dismissible fade show rounded-3">
            <i class="bi bi-check-circle me-2"></i>${successMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="row g-4 mt-2">
        <c:forEach var="toy" items="${toys}">
            <div class="col-sm-6 col-md-4 col-lg-3">
                <div class="card toy-card h-100">
                    <div class="toy-emoji-box">
                        <c:choose>
                            <c:when test="${toy.category == 'Building Blocks'}">🏗️</c:when>
                            <c:when test="${toy.category == 'Dolls'}">🪆</c:when>
                            <c:when test="${toy.category == 'Vehicles'}">🚗</c:when>
                            <c:when test="${toy.category == 'Educational'}">📚</c:when>
                            <c:when test="${toy.category == 'Action Toys'}">🦸</c:when>
                            <c:when test="${toy.category == 'Outdoor'}">⚽</c:when>
                            <c:otherwise>🧸</c:otherwise>
                        </c:choose>
                    </div>

                    <div class="card-body">
                        <div class="d-flex justify-content-between mb-2">
                            <span class="badge-category">${toy.category}</span>
                            <span class="badge-age">Age ${toy.ageGroup}+</span>
                        </div>
                        <h6 class="card-title fw-bold mt-2">${toy.name}</h6>
                        <div class="d-flex justify-content-between align-items-center mt-2">
                            <span class="fw-bold text-success">LKR ${toy.price}</span>
                            <small class="${toy.quantity < 5 ? 'stock-low' : 'stock-ok'}">Stock: ${toy.quantity}</small>
                        </div>
                    </div>

                    <div class="card-footer bg-white border-0 pb-3">
                        <div class="d-flex gap-2">
                            <c:if test="${sessionScope.loggedInUser.role == 'ADMIN'}">
                                <a href="/toys/edit/${toy.toyId}" class="btn btn-edit btn-sm flex-fill">Edit</a>
                                <a href="/toys/delete/${toy.toyId}" class="btn btn-delete btn-sm flex-fill" onclick="return confirm('Delete ${toy.name}?')">Delete</a>
                            </c:if>

                            <c:if test="${sessionScope.loggedInUser.role == 'USER'}">
                                <a href="/orders/place?toyId=${toy.toyId}" class="btn btn-buy btn-sm flex-fill fw-bold">Buy Now</a>
                            </c:if>

                            <c:if test="${empty sessionScope.loggedInUser}">
                                <a href="/login" class="btn btn-outline-warning btn-sm flex-fill">Login to Buy</a>
                            </c:if>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<footer class="mt-5 py-3 text-center text-muted" style="background:#1a1a2e; color:#aaa !important;">
    <small>© 2026 ToyLand. All rights reserved.</small>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>