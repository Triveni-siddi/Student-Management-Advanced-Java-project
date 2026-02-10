<%@ page import="java.util.*, com.model.Student" %>
<%
    List<Student> studentList = (List<Student>) request.getAttribute("studentList");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Faculty Dashboard</title>

    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

    <!-- Custom CSS -->
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #d3cce3, #e9e4f0);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        .navbar {
            background-color: #6f42c1;
        }

        .navbar-brand {
            font-weight: 600;
        }

        .dashboard-container {
            background-color: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0px 6px 20px rgba(0, 0, 0, 0.15);
            margin: 30px auto;
            width: 95%;
            max-width: 1100px;
            animation: fadeIn 0.8s ease-in-out;
        }

        h2 {
            text-align: center;
            color: #6f42c1;
            margin-bottom: 20px;
        }

        table {
            border-radius: 10px;
            overflow: hidden;
            animation: slideUp 0.8s ease-out;
        }

        table th {
            background-color: #6f42c1;
            color: white;
            text-align: center;
        }

        table td {
            vertical-align: middle;
            text-align: center;
        }

        table tr:hover {
            background-color: #f8f9fa;
            transform: scale(1.01);
            transition: 0.2s;
        }

        .btn {
            border-radius: 8px;
        }

        footer {
            text-align: center;
            color: #555;
            padding: 10px;
            margin-top: auto;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(40px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark px-3">
  <div class="container-fluid">
    <a class="navbar-brand" href="#">Faculty Dashboard</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
      <ul class="navbar-nav">
       
        <li class="nav-item"><a class="nav-link" href="addStudent.jsp">Add Student</a></li>
        <li class="nav-item"><a class="nav-link" href="student?action=viewAll">View Students</a></li>
        <li class="nav-item"><a class="nav-link text-warning fw-bold" href="logout">Logout</a></li>
      </ul>
    </div>
  </div>
</nav>

<!-- Dashboard Content -->
<div class="dashboard-container">
    <h2>Welcome, Faculty!</h2>

    <div class="d-flex justify-content-between mb-3">
        <h4>Student List</h4>
        <a href="addStudent.jsp" class="btn btn-success">+ Add Student</a>
        <a href="addCourseContent.jsp" class="btn btn-info">+ Add Course Content</a>
    </div>
    

    <div class="table-responsive">
        <table class="table table-bordered table-hover align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Roll No</th>
                    <th>Department</th>
                    <th>Email</th>
                    <th>Edit</th>
                    <th>Delete</th>
                </tr>
            </thead>
            <tbody>
            <%
                if (studentList != null && !studentList.isEmpty()) {
                    for (Student s : studentList) {
            %>
                <tr>
                    <td><%= s.getId() %></td>
                    <td><%= s.getName() %></td>
                    <td><%= s.getRollNo() %></td>
                    <td><%= s.getDepartment() %></td>
                    <td><%= s.getEmail() %></td>
                    <td>
                        <a href="editStudent?id=<%= s.getId() %>" class="btn btn-sm btn-primary">Edit</a>
                    </td>
                    <td>
                        <a href="deleteStudent?id=<%= s.getId() %>" class="btn btn-sm btn-danger"
                           onclick="return confirm('Are you sure you want to delete this student?');">Delete</a>
                    </td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="7" class="text-center text-muted">No students found.</td>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>
    </div>
</div>

<!-- Footer -->
<footer>
  &copy; 2025 Student Management System | Designed for Faculty Portal
</footer>

</body>
</html>
