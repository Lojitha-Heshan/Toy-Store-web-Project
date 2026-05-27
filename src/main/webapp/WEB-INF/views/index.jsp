<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ToyLand - Best Toy Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        /* Navbar */
        .navbar { background: #1a1a2e !important; }
        .navbar-brand { font-size: 1.8rem; font-weight: 800; color: #f5a623 !important; }
        .nav-link { color: white !important; font-weight: 500; }
        .nav-link:hover { color: #f5a623 !important; }

        /* Hero */
        .hero-section {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            min-height: 90vh;
            display: flex;
            align-items: center;
            color: white;
        }
        .hero-title { font-size: 3.5rem; font-weight: 900; line-height: 1.2; }
        .hero-title span { color: #f5a623; }
        .hero-subtitle { font-size: 1.2rem; color: #ccc; }
        .btn-hero { background: #f5a623; color: #1a1a2e; font-weight: 700; padding: 12px 30px; border-radius: 50px; border: none; font-size: 1.1rem; }
        .btn-hero:hover { background: #e09000; color: #1a1a2e; }
        .btn-hero-outline { border: 2px solid white; color: white; padding: 12px 30px; border-radius: 50px; font-size: 1.1rem; font-weight: 700; background: transparent; }
        .btn-hero-outline:hover { background: white; color: #1a1a2e; }
        .hero-img { font-size: 15rem; text-align: center; }

        /* Stats */
        .stats-section { background: #f5a623; padding: 30px 0; }
        .stat-item { text-align: center; color: #1a1a2e; }
        .stat-number { font-size: 2.5rem; font-weight: 900; }
        .stat-label { font-size: 0.9rem; font-weight: 600; }

        /* Categories */
        .section-title { font-size: 2rem; font-weight: 800; color: #1a1a2e; }
        .section-title span { color: #f5a623; }
        .category-card { border: none; border-radius: 20px; padding: 30px 20px; text-align: center; cursor: pointer; transition: all 0.3s; box-shadow: 0 5px 15px rgba(0,0,0,0.08); }
        .category-card:hover { transform: translateY(-8px); box-shadow: 0 15px 30px rgba(0,0,0,0.15); }
        .category-icon { font-size: 3rem; margin-bottom: 10px; }
        .cat-1 { background: #fff3e0; }

        /* Featured & Cards */
        .featured-section { background: #f8f9fa; }
        .toy-card { border: none; border-radius: 15px; overflow: hidden; box-shadow: 0 5px 15px rgba(0,0,0,0.08); transition: all 0.3s; }
        .toy-card:hover { transform: translateY(-5px); box-shadow: 0 15px 30px rgba(0,0,0,0.15); }
        .toy-emoji { font-size: 5rem; background: linear-gradient(135deg, #f5f5f5, #e0e0e0); padding: 30px; text-align: center; }
        .badge-age { background: #f5a623; color: #1a1a2e; font-weight: 700; padding: 5px 12px; border-radius: 20px; }

        /* Footer */
        .footer { background: #0d0d1a; color: #aaa; }
        .footer-brand { color: #f5a623; font-size: 1.5rem; font-weight: 800; }
        .footer a { color: #aaa; text-decoration: none; }

        /* Scroll Top */
        .scroll-top { position: fixed; bottom: 30px; right: 30px; background: #f5a623; color: #1a1a2e; width: 45px; height: 45px; border-radius: 50%; display: flex; align-items: center; justify-content: center; text-decoration: none; box-shadow: 0 5px 15px rgba(0,0,0,0.2); }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg sticky-top">
    <div class="container">
        <a class="navbar-brand" href="/">🧸 ToyLand</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <i class="bi bi-list text-white fs-4"></i>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav mx-auto align-items-center">
                <li class="nav-item"><a class="nav-link active" href="#home">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="/toys">Shop Toys</a></li>

                <%-- ඇඩ්මින්ට විතරක් පේන ලින්ක් --%>
                <c:if test="${sessionScope.loggedInUser.role == 'ADMIN'}">
                    <li class="nav-item">
                        <a class="nav-link text-warning" href="/categories"><i class="bi bi-gear-fill"></i> Manage Categories</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-info" href="/orders"><i class="bi bi-cart-check"></i> Orders</a>
                    </li>
                </c:if>

                <li class="nav-item"><a class="nav-link" href="#featured">Featured</a></li>

                <%-- ✅ මෙන්න Navbar එකට එකතු කරපු Reviews ලින්ක් එක --%>
                <li class="nav-item">
                    <a class="nav-link" href="/review"><i class="bi bi-star"></i> Reviews</a>
                </li>

                <li class="nav-item"><a class="nav-link" href="#about">About Us</a></li>
            </ul>

            <div class="d-flex gap-2 align-items-center">
                <c:choose>
                    <%-- යූසර් ලොග් වෙලා ඉන්නවා නම් --%>
                    <c:when test="${not empty sessionScope.loggedInUser}">
                        <span class="badge bg-warning text-dark p-2 me-2">
                            <i class="bi bi-person-circle"></i> ${sessionScope.loggedInUser.fullName}
                        </span>
                        <a href="/logout" class="btn btn-outline-danger btn-sm px-3">
                            <i class="bi bi-box-arrow-right"></i> Logout
                        </a>
                    </c:when>
                    <%-- යූසර් ලොග් වෙලා නැත්නම් --%>
                    <c:otherwise>
                        <a href="/login" class="btn btn-outline-light btn-sm px-3">
                            <i class="bi bi-person"></i> Login
                        </a>
                        <a href="/register" class="btn btn-sm px-3" style="background:#f5a623; color:#1a1a2e; font-weight:700;">
                            <i class="bi bi-person-plus"></i> Register
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</nav>

<section class="hero-section" id="home">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-6">
                <p style="color:#f5a623; font-weight:600; font-size:1rem;">🌟 Sri Lanka's Best Toy Store</p>
                <h1 class="hero-title">Make Every <span>Childhood</span> Magical!</h1>
                <p class="hero-subtitle mt-3 mb-4">Discover amazing toys for every age. Safe, fun, and educational!</p>
                <div class="d-flex gap-3 flex-wrap">
                    <a href="/toys" class="btn btn-hero"><i class="bi bi-grid"></i> Shop Now</a>
                    <a href="#categories" class="btn btn-hero-outline"><i class="bi bi-list"></i> Categories</a>
                </div>
            </div>
            <div class="col-lg-6">
                <div class="hero-img">🧸</div>
            </div>
        </div>
    </div>
</section>

<section class="stats-section">
    <div class="container text-center">
        <div class="row g-3">
            <div class="col-6 col-md-3"><div class="stat-item"><div class="stat-number">500+</div><div class="stat-label">🧸 Toys</div></div></div>
            <div class="col-6 col-md-3"><div class="stat-item"><div class="stat-number">10K+</div><div class="stat-label">😊 Customers</div></div></div>
            <div class="col-6 col-md-3"><div class="stat-item"><div class="stat-number">15+</div><div class="stat-label">📦 Categories</div></div></div>
            <div class="col-6 col-md-3"><div class="stat-item"><div class="stat-number">5★</div><div class="stat-label">⭐ Rating</div></div></div>
        </div>
    </div>
</section>

<section class="py-5" id="categories">
    <div class="container">
        <div class="text-center mb-5">
            <h2 class="section-title">Shop by <span>Category</span></h2>
            <p class="text-muted">Find the perfect toy for every child</p>
        </div>
        <div class="row g-4 justify-content-center">
            <c:forEach items="${categoryList}" var="cat">
                <div class="col-6 col-md-4 col-lg-2">
                    <div class="category-card cat-1">
                        <div class="category-icon">🎁</div>
                        <h6 class="fw-700">${cat.categoryName}</h6>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</section>

<section class="featured-section py-5" id="featured">
    <div class="container">
        <div class="text-center mb-5">
            <h2 class="section-title">Featured <span>Toys</span></h2>
        </div>
        <div class="row g-4">
            <div class="col-md-4 col-lg-3"><div class="card toy-card"><div class="toy-emoji">🏗️</div><div class="card-body"><h6>LEGO Set</h6><div class="d-flex justify-content-between"><span class="text-success fw-bold">LKR 2,500</span><span class="badge-age">Age 6+</span></div></div></div></div>
            <div class="col-md-4 col-lg-3"><div class="card toy-card"><div class="toy-emoji">🪆</div><div class="card-body"><h6>Barbie Doll</h6><div class="d-flex justify-content-between"><span class="text-success fw-bold">LKR 1,800</span><span class="badge-age">Age 3+</span></div></div></div></div>
            <div class="col-md-4 col-lg-3"><div class="card toy-card"><div class="toy-emoji">🚗</div><div class="card-body"><h6>Remote Car</h6><div class="d-flex justify-content-between"><span class="text-success fw-bold">LKR 3,500</span><span class="badge-age">Age 8+</span></div></div></div></div>
            <div class="col-md-4 col-lg-3"><div class="card toy-card"><div class="toy-emoji">🎲</div><div class="card-body"><h6>Puzzle Game</h6><div class="d-flex justify-content-between"><span class="text-success fw-bold">LKR 950</span><span class="badge-age">Age 5+</span></div></div></div></div>
        </div>
        <div class="text-center mt-4">
            <a href="/toys" class="btn btn-hero"><i class="bi bi-grid"></i> View All Toys</a>
        </div>
    </div>
</section>

<%-- ✅ මෙන්න එකතු කරපු අලුත් Customer Reviews Section එක --%>
<section class="py-5 bg-white" id="reviews">
    <div class="container">
        <div class="text-center mb-5">
            <h2 class="section-title">What Our <span>Customers Say</span></h2>
            <p class="text-muted">Real feedback from happy parents and kids!</p>
        </div>
        <div class="row g-4">
            <div class="col-md-4">
                <div class="card border-0 shadow-sm rounded-4 p-4 h-100">
                    <div class="text-warning mb-2">
                        <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
                    </div>
                    <p class="fst-italic text-muted">"Best toy store in Sri Lanka! The delivery was so fast and my son loves his new LEGO set."</p>
                    <h6 class="mb-0 fw-bold mt-2">Kasun Perera</h6>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card border-0 shadow-sm rounded-4 p-4 h-100">
                    <div class="text-warning mb-2">
                        <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-half"></i>
                    </div>
                    <p class="fst-italic text-muted">"Quality of the dolls is amazing. Very safe for toddlers. Highly recommended!"</p>
                    <h6 class="mb-0 fw-bold mt-2">Nilumi Silva</h6>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card border-0 shadow-sm rounded-4 p-4 h-100">
                    <div class="text-warning mb-2">
                        <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
                    </div>
                    <p class="fst-italic text-muted">"Excellent customer service. They helped me pick the right educational toy for my niece."</p>
                    <h6 class="mb-0 fw-bold mt-2">Amal Fernando</h6>
                </div>
            </div>
        </div>
        <div class="text-center mt-5">
            <a href="/review" class="btn btn-hero">
                <i class="bi bi-chat-left-dots"></i> Write a Review
            </a>
        </div>
    </div>
</section>

<footer class="footer py-4 mt-5">
    <div class="container text-center">
        <div class="footer-brand mb-3">🧸 ToyLand</div>
        <div class="row text-start mt-4">
            <div class="col-md-4 mb-3"><p class="small">Sri Lanka's best toy store. Making childhood magical since 2020.</p></div>
            <div class="col-md-4 mb-3"><h6>Links</h6><ul class="list-unstyled small"><li><a href="/">Home</a></li><li><a href="/toys">Shop</a></li><li><a href="/login">Login</a></li></ul></div>
            <div class="col-md-4 mb-3"><h6>Contact</h6><p class="small">123 Toy Street, Colombo 03<br>+94 11 234 5678</p></div>
        </div>
        <hr style="border-color: #333;">
        <div class="small">© 2026 ToyLand. All rights reserved. | OOP Project G5</div>
    </div>
</footer>

<a href="#home" class="scroll-top"><i class="bi bi-arrow-up"></i></a>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>