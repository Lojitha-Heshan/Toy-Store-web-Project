<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Category Management</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="p-5">
<div class="container">
    <h2>Manage Toy Categories</h2>
    <div class="row mt-4">
        <div class="col-md-4">
            <form action="/addCategory" method="POST" class="card p-3 shadow">
                <input type="number" name="catId" placeholder="Category ID" class="form-control mb-2" required>
                <input type="text" name="catName" placeholder="Category Name (Ex: Dolls)" class="form-control mb-2" required>
                <button class="btn btn-primary">Add Category</button>
            </form>
        </div>
        <div class="col-md-8">
            <table class="table table-bordered shadow">
                <thead class="table-dark">
                <tr><th>ID</th><th>Category Name</th><th>Action</th></tr>
                </thead>
                <tbody>
                <c:forEach items="${categoryList}" var="cat">
                    <tr>
                        <td>${cat.categoryId}</td>
                        <td>${cat.categoryName}</td>
                        <td><a href="/deleteCategory?id=${cat.categoryId}" class="btn btn-danger btn-sm">Delete</a></td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>