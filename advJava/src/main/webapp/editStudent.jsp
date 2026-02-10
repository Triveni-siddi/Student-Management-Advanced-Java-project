<%@ page import="com.model.Student" %>
<%
    Student s = (Student) request.getAttribute("student");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Student</title>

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
        width: 450px;
        background-color: #ffffffc7;
        border-radius: 15px;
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

    .btn-custom {
        background-color: #007bff;
        color: white;
        transition: all 0.3s ease;
    }

    .btn-custom:hover {
        background-color: #0056b3;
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
                 <li class="nav-item"><a class="nav-link" href="addStudent.jsp"><i class="fas fa-user-plus"></i> Add Student</a></li>
                <li class="nav-item"><a class="nav-link active" href="student?action=viewAll"><i class="fas fa-list"></i> View Students</a></li>
                <li class="nav-item"><a class="nav-link" href="logout"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Edit Student Form -->
<div class="container">
    <div class="card p-4">
        <h3 class="text-center text-primary mb-4"><i class="fas fa-edit"></i> Edit Student</h3>
        <form method="post" action="editStudent">
            <input type="hidden" name="id" value="<%= s.getId() %>">

            <div class="mb-3">
                <label class="form-label">Name:</label>
                <input type="text" name="name" class="form-control" value="<%= s.getName() %>" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Roll No:</label>
                <input type="text" name="roll_no" class="form-control" value="<%= s.getRollNo() %>" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Department:</label>
                <input type="text" name="department" class="form-control" value="<%= s.getDepartment() %>" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Email:</label>
                <input type="email" name="email" class="form-control" value="<%= s.getEmail() %>" required>
            </div>

            <div class="d-grid gap-2">
                <button type="submit" class="btn btn-custom"><i class="fas fa-save"></i> Update Student</button>
                <a href="student?action=viewAll" class="btn btn-secondary"><i class="fas fa-arrow-left"></i> Back</a>
            </div>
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
