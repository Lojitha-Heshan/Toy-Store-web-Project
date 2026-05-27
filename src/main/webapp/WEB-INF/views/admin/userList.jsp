<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Management - ToyLand</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        .navbar { background: #1a1a2e !important; }
        .page-header { background: linear-gradient(135deg, #1a1a2e, #0f3460); color: white; padding: 40px 0; }
        .user-card { border: none; border-radius: 15px; box-shadow: 0 5px 15px rgba(0,0,0,0.08); }
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-dark shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="/">🧸 ToyLand Admin</a>
    </div>
</nav>

<div class="page-header text-center">
    <div class="container">
        <h2 class="fw-bold mb-0"><i class="bi bi-people-fill me-2"></i> User Management</h2>
        <p class="text-light-50">View and manage registered system users</p>
    </div>
</div>

<div class="container mt-4">
    <div class="card user-card p-4">
        <table class="table table-hover align-middle">
            <thead class="table-dark">
            <tr>
                <th>User ID</th>
                <th>Full Name</th>
                <th>Username</th>
                <th>Role</th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="user" items="${users}">
                <tr>
                    <td class="fw-bold text-primary">${user.userId}</td>
                    <td>${user.fullName}</td>
                        <%-- ✅ මෙතන කලින් ${user.email} තිබුණා නම් ඒක තමයි error එක --%>
                    <td><span class="badge bg-light text-dark">${user.username}</span></td>
                    <td>
                            <span class="badge ${user.role == 'ADMIN' ? 'bg-danger' : 'bg-info'}">
                                    ${user.role}
                            </span>
                    </td>
                    <td>
                        <button class="btn btn-sm btn-outline-danger" onclick="alert('Cannot delete admin/users in this version')">
                            <i class="bi bi-trash"></i>
                        </button>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
        <div class="mt-3">
            <a href="/" class="btn btn-outline-dark"><i class="bi bi-arrow-left"></i> Back to Home</a>
        </div>
    </div>
</div>

</body>
</html>