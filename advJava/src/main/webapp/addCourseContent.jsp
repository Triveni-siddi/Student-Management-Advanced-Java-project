<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Course Content</title>

<!-- Bootstrap 5 CDN -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<style>
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #dfe9f3, #ffffff);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}
.container {
    background: #fff;
    padding: 40px;
    border-radius: 12px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    max-width: 600px;
    width: 100%;
}
h2 {
    text-align: center;
    color: #007bff;
    margin-bottom: 25px;
}
.btn-primary {
    width: 100%;
}
</style>
</head>
<body>

<div class="container">
    <h2>Add Course Content</h2>
    <form action="courseContent" method="post">
        <div class="form-group mb-3">
            <label for="contentName">Name of the Content</label>
            <input type="text" name="contentName" id="contentName" class="form-control" required>
        </div>

        <div class="form-group mb-3">
            <label for="description">Description</label>
            <textarea name="description" id="description" class="form-control" rows="3" required></textarea>
        </div>

        <div class="form-group mb-3">
            <label for="link1">Primary Link</label>
            <input type="url" name="link1" id="link1" class="form-control" required>
        </div>

        <div class="form-group mb-3">
            <label for="link2">Additional Link 1 (optional)</label>
            <input type="url" name="link2" id="link2" class="form-control">
        </div>

        <div class="form-group mb-3">
            <label for="link3">Additional Link 2 (optional)</label>
            <input type="url" name="link3" id="link3" class="form-control">
        </div>

        <button type="submit" class="btn btn-primary">Add Content</button>
        
    </form>

    <div class="text-center mt-3">
        <a href="index.jsp" class="text-decoration-none">⬅ Back to Dashboard</a>
    </div>
</div>

</body>
</html>
