<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - ToyLand</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background: #1a1a2e; height: 100vh; display: flex; align-items: center; justify-content: center; }
        .login-card {
            background: white;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            width: 100%;
            max-width: 400px;
            overflow: hidden;
        }
        .login-header {
            background: linear-gradient(135deg, #f5a623, #e09000);
            padding: 30px;
            text-align: center;
            color: #1a1a2e;
        }
        .login-body { padding: 30px; }
        .form-control { border-radius: 10px; padding: 12px; border: 2px solid #eee; }
        .form-control:focus { border-color: #f5a623; box-shadow: none; }
        .btn-login {
            background: #1a1a2e;
            color: white;
            width: 100%;
            padding: 12px;
            border-radius: 10px;
            font-weight: bold;
            border: none;
            transition: 0.3s;
        }
        .btn-login:hover { background: #0f3460; }
    </style>
</head>
<body>

<div class="login-card">
    <div class="login-header">
        <h2 class="fw-bold mb-0">🧸 ToyLand</h2>
        <small>Sign in to your account</small>
    </div>
    <div class="login-body">

        <c:if test="${not empty error}">
            <div class="alert alert-danger py-2 text-center small">
                <i class="bi bi-exclamation-circle"></i> ${error}
            </div>
        </c:if>

        <form action="/login" method="post">
            <div class="mb-3">
                <label class="form-label small fw-bold text-muted">Username</label>
                <input type="text" name="username" class="form-control" required placeholder="Enter username">
            </div>
            <div class="mb-4">
                <label class="form-label small fw-bold text-muted">Password</label>
                <input type="password" name="password" class="form-control" required placeholder="Enter password">
            </div>
            <button type="submit" class="btn btn-login">
                Login <i class="bi bi-box-arrow-in-right ms-2"></i>
            </button>
        </form>

        <div class="text-center mt-4">
            <small class="text-muted">Don't have an account?</small>
            <a href="/register" class="text-warning fw-bold text-decoration-none ms-1">Register Now</a>
        </div>
    </div>
</div>

</body>
</html>