<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Place Order - ToyLand</title>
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
        .btn-order {
            background: linear-gradient(135deg, #f5a623, #e09000);
            color: #1a1a2e;
            font-weight: 800;
            border: none;
            border-radius: 10px;
            padding: 12px 30px;
        }
        .btn-order:hover { opacity: 0.9; color: #1a1a2e; }
        .toy-preview {
            background: linear-gradient(135deg, #fff3e0, #ffe0b2);
            border-radius: 15px;
            padding: 20px;
            text-align: center;
            border: 2px solid #f5a623;
        }
        .price-display {
            background: #e8f5e9;
            border-radius: 10px;
            padding: 15px;
            border: 2px solid #4caf50;
        }
        .stock-info {
            background: #e3f2fd;
            border-radius: 10px;
            padding: 10px 15px;
            border: 2px solid #2196f3;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg sticky-top">
    <div class="container">
        <a class="navbar-brand" href="/">🧸 ToyLand</a>
        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse" data-bs-target="#navbarNav"
                style="border-color:white;">
            <i class="bi bi-list text-white fs-4"></i>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="/">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="/toys">Toys</a></li>
                <li class="nav-item"><a class="nav-link active" href="/orders">Orders</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-4 mb-5">
    <div class="row justify-content-center">
        <div class="col-md-8 col-lg-6">
            <div class="card form-card">

                <div class="form-header text-center">
                    <h4 class="fw-bold mb-1"><i class="bi bi-cart-plus"></i> Place New Order</h4>
                    <p class="mb-0" style="color:#ccc;">Select a toy and quantity to place your order</p>
                </div>

                <div class="form-body">
                    <c:if test="${not empty errorMessage}">
                        <div class="alert alert-danger rounded-3 mb-4">
                            <i class="bi bi-exclamation-triangle me-2"></i><strong>${errorMessage}</strong>
                        </div>
                    </c:if>

                    <form action="/orders/place" method="post">

                        <input type="hidden" name="userId" value="USR-001">

                        <div class="mb-4">
                            <label class="form-label"><i class="bi bi-grid me-1"></i>Select Toy *</label>
                            <select name="toyId" class="form-select" required id="toySelect" onchange="updateToyInfo(this)">
                                <option value="">-- Select a Toy --</option>
                                <c:forEach var="toy" items="${toys}">
                                    <option value="${toy.toyId}"
                                            data-price="${toy.price}"
                                            data-stock="${toy.quantity}"
                                            data-name="${toy.name}">
                                            ${toy.name} - LKR ${toy.price} (Stock: ${toy.quantity})
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="toy-preview mb-4" id="toyPreview" style="display:none;">
                            <div style="font-size:3rem;">🧸</div>
                            <h5 class="fw-bold mt-2" id="previewName">-</h5>
                            <div class="row mt-3">
                                <div class="col-6">
                                    <div class="price-display">
                                        <small class="text-muted">Price</small>
                                        <div class="fw-bold text-success" id="previewPrice">-</div>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="stock-info">
                                        <small class="text-muted">Stock</small>
                                        <div class="fw-bold text-primary" id="previewStock">-</div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label class="form-label"><i class="bi bi-123 me-1"></i>Quantity *</label>
                            <input type="number" name="quantity" id="quantityInput" class="form-control"
                                   placeholder="Enter quantity" min="1" required oninput="calculateTotal()">
                        </div>

                        <div class="price-display mb-4" id="totalBox" style="display:none;">
                            <div class="d-flex justify-content-between align-items-center">
                                <span class="fw-bold"><i class="bi bi-receipt"></i> Total:</span>
                                <span class="fw-bold text-success fs-5" id="totalPrice">LKR 0.00</span>
                            </div>
                        </div>

                        <div class="d-flex gap-3">
                            <button type="submit" class="btn btn-order flex-fill">
                                <i class="bi bi-cart-check me-2"></i>Place Order
                            </button>
                            <a href="/orders" class="btn btn-outline-secondary flex-fill" style="border-radius:10px;">
                                Cancel
                            </a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    let selectedPrice = 0;
    let selectedStock = 0;

    function updateToyInfo(select) {
        const option = select.options[select.selectedIndex];
        if (option.value === '') {
            document.getElementById('toyPreview').style.display = 'none';
            document.getElementById('totalBox').style.display = 'none';
            return;
        }
        selectedPrice = parseFloat(option.getAttribute('data-price'));
        selectedStock = parseInt(option.getAttribute('data-stock'));

        document.getElementById('toyPreview').style.display = 'block';
        document.getElementById('previewName').textContent = option.getAttribute('data-name');
        document.getElementById('previewPrice').textContent = 'LKR ' + selectedPrice.toFixed(2);
        document.getElementById('previewStock').textContent = selectedStock + ' items';

        calculateTotal();
    }

    function calculateTotal() {
        const qty = parseInt(document.getElementById('quantityInput').value) || 0;
        if (qty > 0 && selectedPrice > 0) {
            const total = qty * selectedPrice;
            document.getElementById('totalBox').style.display = 'block';
            document.getElementById('totalPrice').textContent = 'LKR ' + total.toFixed(2);

            if (qty > selectedStock) {
                document.getElementById('totalPrice').textContent = '⚠️ Exceeds stock!';
                document.getElementById('totalPrice').style.color = 'red';
            } else {
                document.getElementById('totalPrice').style.color = '#2e7d32';
            }
        }
    }
</script>
</body>
</html>