<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>My Orders - ToyLand</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    .navbar { background: #1a1a2e !important; }
    .page-header { background: #f5a623; color: #1a1a2e; padding: 30px 0; margin-bottom: 20px; }
    .order-card { border-radius: 15px; border: none; box-shadow: 0 5px 15px rgba(0,0,0,0.05); }
  </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-dark">
  <div class="container"><a class="navbar-brand fw-bold" href="/">🧸 ToyLand</a></div>
</nav>

<div class="page-header text-center">
  <h2 class="fw-bold">My Purchase History</h2>
  <p>Hi ${sessionScope.loggedInUser.fullName}, here are your orders!</p>
</div>

<div class="container">
  <div class="card order-card p-4">
    <table class="table table-hover">
      <thead class="table-dark">
      <tr>
        <th>Order ID</th>
        <th>Toy Name</th>
        <th>Qty</th>
        <th>Total Paid</th>
        <th>Date</th>
        <th>Status</th>
      </tr>
      </thead>
      <tbody>
      <c:forEach var="order" items="${orders}">
        <tr>
          <td class="fw-bold">${order.orderId}</td>
          <td>${order.toyName}</td>
          <td>${order.quantity}</td>
          <td class="text-success fw-bold">LKR ${order.totalPrice}</td>
          <td>${order.orderDate}</td>
          <td>
                            <span class="badge ${order.status == 'PENDING' ? 'bg-warning text-dark' : 'bg-success'}">
                                ${order.status}
                            </span>
          </td>
        </tr>
      </c:forEach>
      <c:if test="${empty orders}">
        <tr><td colspan="6" class="text-center">You haven't placed any orders yet.</td></tr>
      </c:if>
      </tbody>
    </table>
    <div class="text-center mt-3">
      <a href="/toys" class="btn btn-outline-dark">Continue Shopping</a>
    </div>
  </div>
</div>

</body>
</html>