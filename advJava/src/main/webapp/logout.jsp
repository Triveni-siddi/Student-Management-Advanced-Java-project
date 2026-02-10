<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Invalidate the current session
    session.invalidate();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Logout</title>
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #43a047, #1b5e20);
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        color: white;
        margin: 0;
    }
    .logout-box {
        text-align: center;
        background: rgba(255, 255, 255, 0.1);
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
        animation: pop 0.6s ease;
    }
    @keyframes pop {
        from { transform: scale(0.7); opacity: 0; }
        to { transform: scale(1); opacity: 1; }
    }
    a {
        display: inline-block;
        margin-top: 15px;
        padding: 10px 20px;
        background-color: #c8e6c9;
        color: #1b5e20;
        text-decoration: none;
        border-radius: 8px;
        font-weight: bold;
        transition: 0.3s;
    }
    a:hover {
        background-color: #a5d6a7;
    }
</style>
</head>
<body>
    <div class="logout-box">
        <h2>✅ You have been logged out successfully!</h2>
        <a href="index.jsp">Back to Dashboard</a>
    </div>
</body>
</html>
