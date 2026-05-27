<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%-- JSTL ටැග් ලයිබ්‍රරිය අනිවාර්යයෙන්ම ඕනේ --%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Toy - ToyLand</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        .navbar { background: #1a1a2e !important; }
        .navbar-brand { color: #f5a623 !important; font-weight: 800; }
        .nav-link { color: white !important; }
        body { background: #f8f9fa; }
        .form-card {
            border: none;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        .form-header {
            background: linear-gradient(135deg, #1a1a2e, #0f3460);
            color: white;
            padding: 25px 30px;
        }
        .form-body { padding: 35px; }
        .form-control, .form-select {
            border-radius: 10px;
            border: 2px solid #e0e0e0;
            padding: 11px 15px;
        }
        .form-control:focus, .form-select:focus {
            border-color: #f5a623;
            box-shadow: 0 0 0 0.2rem rgba(245,166,35,0.15);
        }
        .form-label { font-weight: 600; color: #444; }
        .btn-add {
            background: linear-gradient(135deg, #f5a623, #e09000);
            color: #1a1a2e;
            font-weight: 800;
            border: none;
            border-radius: 10px;
            padding: 12px 30px;
        }
        .btn-add:hover {
            background: linear-gradient(135deg, #e09000, #c67c00);
            color: #1a1a2e;
        }
        .preview-box {
            background: linear-gradient(135deg, #f8f9fa, #e9ecef);
            border-radius: 15px;
            padding: 30px;
            text-align: center;
            font-size: 5rem;
            border: 2px dashed #dee2e6;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand" href="/">🧸 ToyLand</a>
        <div class="navbar-nav ms-auto">
            <a class="nav-link" href="/toys">
                <i class="bi bi-arrow-left"></i> Back to List
            </a>
        </div>
    </div>
</nav>

<div class="container mt-4 mb-5">
    <div class="row justify-content-center">
        <div class="col-md-8 col-lg-7">
            <div class="card form-card">

                <div class="form-header">
                    <h4 class="fw-bold mb-1">
                        <i class="bi bi-plus-circle"></i> Add New Toy
                    </h4>
                    <p class="mb-0" style="color:#ccc;">
                        Fill in the details to add a new toy to inventory
                    </p>
                </div>

                <div class="form-body">

                    <c:if test="${not empty errorMessage}">
                        <div class="alert alert-danger rounded-3">
                            <i class="bi bi-exclamation-circle me-2"></i>${errorMessage}
                        </div>
                    </c:if>

                    <div class="preview-box mb-4" id="previewBox">🧸</div>

                    <form action="/toys/add" method="post">
                        <div class="row g-3">
                            <div class="col-12">
                                <label class="form-label">
                                    <i class="bi bi-tag me-1"></i>Toy Name *
                                </label>
                                <input type="text" name="name"
                                       class="form-control"
                                       placeholder="e.g. LEGO City Set"
                                       required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">
                                    <i class="bi bi-grid me-1"></i>Category *
                                </label>
                                <select name="category" class="form-select"
                                        required id="categorySelect">
                                    <option value="">-- Select Category --</option>
                                    <c:forEach items="${categoryList}" var="cat">
                                        <option value="${cat.categoryName}">${cat.categoryName}</option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">
                                    <i class="bi bi-person me-1"></i>Minimum Age *
                                </label>
                                <input type="number" name="ageGroup"
                                       class="form-control"
                                       placeholder="e.g. 6"
                                       min="0" max="18" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">
                                    <i class="bi bi-currency-dollar me-1"></i>Price (LKR) *
                                </label>
                                <input type="number" name="price"
                                       class="form-control"
                                       placeholder="e.g. 2500"
                                       step="0.01" min="0" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">
                                    <i class="bi bi-box me-1"></i>Quantity *
                                </label>
                                <input type="number" name="quantity"
                                       class="form-control"
                                       placeholder="e.g. 10"
                                       min="0" required>
                            </div>

                            <div class="col-12">
                                <label class="form-label">
                                    <i class="bi bi-card-text me-1"></i>Description
                                </label>
                                <textarea name="description"
                                          class="form-control" rows="3"
                                          placeholder="Brief description of the toy..."></textarea>
                            </div>

                            <div class="col-12 d-flex gap-3 mt-2">
                                <button type="submit" class="btn btn-add flex-fill">
                                    <i class="bi bi-check-circle me-2"></i>Add Toy
                                </button>
                                <a href="/toys" class="btn btn-outline-secondary flex-fill"
                                   style="border-radius:10px;">
                                    <i class="bi bi-x-circle me-2"></i>Cancel
                                </a>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>