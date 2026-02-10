<%@ page import="com.model.Student" %>
<%
    Student s = (Student) request.getAttribute("student");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Delete Student</title>

<!-- Bootstrap 5 CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome for Icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<!-- Custom Styles -->
<style>
    body {
        background: linear-gradient(135deg, #f8ffae, #43c6ac);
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
        background-color: rgba(255, 255, 255, 0.95);
        border-radius: 15px;
        padding: 30px;
        width: 550px;
        box-shadow: 0px 8px 20px rgba(0, 0, 0, 0.2);
        animation: fadeInUp 0.8s ease-in-out;
    }

    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(40px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 15px;
    }

    th, td {
        padding: 10px;
        text-align: left;
        border-bottom: 1px solid #ddd;
    }

    th {
        background-color: #007bff;
        color: white;
        border-radius: 8px;
    }

    .btn-danger {
        transition: all 0.3s ease;
    }

    .btn-danger:hover {
        transform: scale(1.05);
        background-color: #c82333;
    }

    .btn-secondary:hover {
        transform: scale(1.05);
    }

    footer {
        background-color: #343a40;
        color: white;
        text-align: center;
        padding: 10px 0;
        margin-top: auto;
    }

</style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="#">Faculty Dashboard</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
            data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false"
            aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav">
                <li class="nav-item"><a class="nav-link" href="faculty.jsp"><i class="fas fa-home"></i> Home</a></li>
                <li class="nav-item"><a class="nav-link" href="addStudent.jsp"><i class="fas fa-user-plus"></i> Add Student</a></li>
                <li class="nav-item"><a class="nav-link" href="student?action=viewAll"><i class="fas fa-list"></i> View Students</a></li>
                <li class="nav-item"><a class="nav-link" href="logout"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Delete Confirmation Card -->
<div class="container">
    <div class="card text-center">
        <h3 class="text-danger mb-3"><i class="fas fa-exclamation-triangle"></i> Confirm Delete</h3>
        <p class="text-muted">Are you sure you want to delete the following student record?</p>

        <table class="table table-striped">
            <tr>
                <th>ID</th>
                <td><%= s.getId() %></td>
            </tr>
            <tr>
                <th>Name</th>
                <td><%= s.getName() %></td>
            </tr>
            <tr>
                <th>Roll No</th>
                <td><%= s.getRollNo() %></td>
            </tr>
            <tr>
                <th>Department</th>
                <td><%= s.getDepartment() %></td>
            </tr>
            <tr>
                <th>Email</th>
                <td><%= s.getEmail() %></td>
            </tr>
        </table>

        <form method="post" action="deleteStudent" class="mt-4">
            <input type="hidden" name="id" value="<%= s.getId() %>">
            <button type="submit" class="btn btn-danger me-2"><i class="fas fa-trash-alt"></i> Yes, Delete</button>
            <a href="student?action=viewAll" class="btn btn-secondary"><i class="fas fa-times-circle"></i> Cancel</a>
        </form>
    </div>
</div>

<!-- Footer -->
<footer>
    <small>© 2025 Faculty Dashboard | All Rights Reserved</small>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
