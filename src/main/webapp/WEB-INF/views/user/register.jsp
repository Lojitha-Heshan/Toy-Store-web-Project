<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - ToyLand</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: #1a1a2e; height: 100vh; display: flex; align-items: center; justify-content: center; }
        .reg-card { background: white; border-radius: 20px; width: 100%; max-width: 450px; overflow: hidden; }
        .reg-header { background: #1a1a2e; padding: 25px; text-align: center; color: #f5a623; }
        .reg-body { padding: 30px; }
        .btn-reg { background: #f5a623; color: #1a1a2e; width: 100%; padding: 12px; border-radius: 10px; font-weight: bold; border: none; }
    </style>
</head>
<body>

<div class="reg-card">
    <div class="reg-header">
        <h3 class="fw-bold mb-0">Join ToyLand 🧸</h3>
    </div>
    <div class="reg-body">
        <form action="/register" method="post">
            <div class="mb-3">
                <label class="form-label small fw-bold">Full Name</label>
                <input type="text" name="fullName" class="form-control" required>
            </div>
            <div class="mb-3">
                <label class="form-label small fw-bold">Username</label>
                <input type="text" name="username" class="form-control" required>
            </div>
            <div class="mb-4">
                <label class="form-label small fw-bold">Password</label>
                <input type="password" name="password" class="form-control" required>
            </div>
            <button type="submit" class="btn btn-reg">Register Account</button>
        </form>
        <div class="text-center mt-3">
            <small>Already have an account? <a href="/login" class="text-primary fw-bold">Login</a></small>
        </div>
    </div>
</div>

</body>
</html>