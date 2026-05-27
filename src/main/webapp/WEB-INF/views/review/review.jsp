<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Product Reviews | Toy Store</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row">
        <div class="col-md-5">
            <div class="card shadow">
                <div class="card-header bg-primary text-white">
                    <h4>Add a Review</h4>
                </div>
                <div class="card-body">
                    <form action="/addReview" method="POST">
                        <div class="mb-3">
                            <label class="form-label">Rating (1-5)</label>
                            <input type="number" name="rating" class="form-control" min="1" max="5" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Your Comment</label>
                            <textarea name="comment" class="form-control" rows="3" required></textarea>
                        </div>
                        <button type="submit" class="btn btn-success w-100">Submit Review</button>
                    </form>
                </div>
            </div>
        </div>

        <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

        <div class="col-md-7">
            <h3>Customer Reviews</h3>
            <hr>

            <c:forEach items="${reviews}" var="r">
                <div class="card mb-3 shadow-sm">
                    <div class="card-body">
                        <h6 class="card-title text-warning">Rating: ${r.rating} / 5</h6>
                        <p class="card-text">"${r.comment}"</p>

                        <a href="/deleteReview?id=${r.reviewId}"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('Are you sure?')">Delete</a>
                    </div>
                </div>
            </c:forEach>

            <c:if test="${empty reviews}">
                <p class="text-muted">No reviews yet. Be the first to review!</p>
            </c:if>
        </div>
    </div>
</div>

</body>
</html>