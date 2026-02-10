<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome to Student Management System</title>

<!-- Bootstrap 5 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: linear-gradient(135deg, #d9afd9 0%, #97d9e1 100%);
        font-family: 'Poppins', sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
        overflow: hidden;
    }

    .container {
        text-align: center;
    }

    h1 {
        font-weight: bold;
        color: #2c3e50;
        margin-bottom: 50px;
        animation: fadeInDown 1s ease;
    }

    .card-container {
        display: flex;
        justify-content: center;
        gap: 50px;
        perspective: 1000px;
    }

    .card {
        width: 260px;
        height: 200px;
        border-radius: 15px;
        color: white;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.5rem;
        font-weight: 600;
        text-decoration: none;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    /* 🎯 Pop-up effect on hover */
    .card:hover {
        transform: scale(1.08);
        box-shadow: 0 15px 35px rgba(0, 0, 0, 0.3);
    }

    /* Different colors for Faculty and Student cards */
    .faculty {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    }

    .student {
        background: linear-gradient(135deg, #43cea2 0%, #185a9d 100%);
    }

    @keyframes fadeInDown {
        0% { opacity: 0; transform: translateY(-30px); }
        100% { opacity: 1; transform: translateY(0); }
    }

    footer {
        position: absolute;
        bottom: 10px;
        font-size: 0.9rem;
        color: #2c3e50;
    }
</style>
</head>

<body>
    <div class="container">
        <h1>Welcome to Student Management System</h1>

        <div class="card-container">
            <a href="login.jsp" class="card faculty">Faculty Login</a>
            <a href="studentLogin.jsp" class="card student">Student Login</a>
        </div>

        <footer>
            © 2025 Student Management System | Designed by Triveni Siddi
        </footer>
    </div>
</body>
</html>
