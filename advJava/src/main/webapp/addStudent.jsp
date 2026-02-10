<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Student</title>

<!-- Bootstrap 5 CDN -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome (for icons) -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<!-- Custom CSS for animations -->
<style>
    body {
        background: linear-gradient(135deg, #74ebd5, #ACB6E5);
        font-family: 'Poppins', sans-serif;
        min-height: 100vh;
        display: flex;
        flex-direction: column;
    }

    .navbar {
        background-color: #343a40 !important;
    }

    .container {
        flex-grow: 1;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .card {
        width: 400px;
        border-radius: 15px;
        box-shadow: 0 6px 15px rgba(0, 0, 0, 0.2);
        animation: slideIn 0.8s ease;
    }

    @keyframes slideIn {
        from {
            opacity: 0;
            transform: translateY(-50px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .btn-custom {
        background-color: #007bff;
        color: white;
        transition: all 0.3s ease;
    }

    .btn-custom:hover {
        background-color: #0056b3;
        transform: scale(1.05);
    }
</style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">Faculty Dashboard</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
            data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false"
            aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav">
                
                <li class="nav-item">
                    <a class="nav-link active" href="addStudent.jsp"><i class="fas fa-user-plus"></i> Add Student</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="student?action=viewAll"><i class="fas fa-list"></i> View Students</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="logout"><i class="fas fa-sign-out-alt"></i> Logout</a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- Add Student Form -->
<div class="container">
    <div class="card p-4 bg-light">
        <h3 class="text-center mb-4 text-primary">Add New Student</h3>
        <form method="post" action="student">
            <div class="mb-3">
                <label class="form-label">Name:</label>
                <input type="text" name="name" class="form-control" placeholder="Enter student name" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Roll No:</label>
                <input type="text" name="rollNo" class="form-control" placeholder="Enter roll number" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Department:</label>
                <input type="text" name="department" class="form-control" placeholder="Enter department" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Email:</label>
                <input type="email" name="email" class="form-control" placeholder="Enter email address" required>
            </div>
            <div class="text-center">
                <button type="submit" class="btn btn-custom w-100"><i class="fas fa-save"></i> Add Student</button>
            </div>
        </form>
    </div>
</div>

<!-- Footer -->
<footer class="text-center text-white py-3 mt-auto" style="background-color: #343a40;">
    <small>© 2025 Faculty Dashboard | All Rights Reserved</small>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
