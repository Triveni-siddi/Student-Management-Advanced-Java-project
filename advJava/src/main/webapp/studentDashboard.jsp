<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String studentUser = (String) session.getAttribute("studentUser");
    if (studentUser == null) {
        response.sendRedirect("studentLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Dashboard</title>

<!-- Bootstrap 4.6 CDN -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
<script src="https://cdn.jsdelivr.net/npm/jquery@3.6.4/dist/jquery.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>

<style>
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #e3f2fd, #bbdefb);
    color: #343a40;
    min-height: 100vh;
    margin: 0;
    padding-top: 40px;
}

.container {
    background: #ffffff;
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
}

h1 {
    text-align: center;
    margin-bottom: 15px;
    color: #0d47a1;
    font-weight: 600;
}

h3 {
    text-align: center;
    color: #1565c0;
    margin-bottom: 25px;
    font-weight: 500;
}

.table thead th {
    background-color: #1976d2;
    color: #fff;
    text-align: center;
}

.table tbody td {
    background-color: #f8f9fa;
    color: #212529;
}

.table-hover tbody tr:hover {
    background-color: #e3f2fd;
}

a {
    text-decoration: none;
}

a.text-link {
    color: #1565c0;
    font-weight: 600;
}

a.text-link:hover {
    text-decoration: underline;
}

.logout-btn {
    display: inline-block;
    margin-top: 25px;
    background-color: #1976d2;
    color: white;
    padding: 10px 25px;
    border-radius: 8px;
    font-weight: 500;
    transition: 0.3s;
    text-decoration: none;
}

.logout-btn:hover {
    background-color: #0d47a1;
    color: #fff;
}
</style>
</head>

<body>
    <div class="container">
        <h1>Welcome, <%= studentUser %> 🎓</h1>
        <p class="text-center">You have successfully logged in to your Student Dashboard.</p>

        <h3>📘 Java Full Stack (JFS) Course Content</h3>

        <div class="table-responsive">
            <table class="table table-bordered table-hover text-center">
                <thead>
                    <tr>
                        <th>Sr. No</th>
                        <th>Name of the Content</th>
                        <th>Description</th>
                        <th>Access Link</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>1</td>
                        <td>Core Java</td>
                        <td>Learn the fundamentals of Java programming including OOPs, collections, and exception handling.</td>
                        <td><a href="https://www.javatpoint.com/corejava-tutorial" target="_blank" class="text-link">Visit</a></td>
                    </tr>
                    <tr>
                        <td>2</td>
                        <td>Advanced Java</td>
                        <td>Explore Servlets, JSP, JDBC, and web application development using Java EE technologies.</td>
                        <td><a href="" target="_blank" class="text-link">Visit</a></td>
                    </tr>
                    <tr>
                        <td>3</td>
                        <td>Frontend (HTML, CSS, Bootstrap, JavaScript)</td>
                        <td>Design responsive, modern user interfaces with HTML, CSS, Bootstrap, and JS.</td>
                        <td><a href="https://www.w3schools.com" target="_blank" class="text-link">Visit</a></td>
                    </tr>
                    <tr>
                        <td>4</td>
                        <td>MySQL</td>
                        <td>Understand relational databases, SQL queries, and data management for applications.</td>
                        <td><a href="https://www.w3schools.com/mysql/" target="_blank" class="text-link">Visit</a></td>
                    </tr>
                </tbody>
            </table>
        </div>

        <div class="text-center">
            <a href="logout.jsp" class="logout-btn">Logout</a>
        </div>
    </div>
</body>
</html>
