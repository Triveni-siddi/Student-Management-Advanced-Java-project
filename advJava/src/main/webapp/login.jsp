<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Faculty Login & Registration</title>

<!-- Bootstrap 5 CDN -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

<!-- Custom CSS -->
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #4facfe, #00f2fe);
        height: 100vh;
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        overflow: hidden;
    }

    .navbar {
        background-color: rgba(0, 0, 0, 0.3);
        backdrop-filter: blur(10px);
        width: 100%;
        position: absolute;
        top: 0;
    }

    .flip-container {
        perspective: 1000px;
    }

    .flipper {
        position: relative;
        width: 400px;
        height: 460px;
        transition: transform 0.8s;
        transform-style: preserve-3d;
    }

    .flip-container.flip .flipper {
        transform: rotateY(180deg);
    }

    .front, .back {
        position: absolute;
        width: 100%;
        height: 100%;
        background: white;
        border-radius: 15px;
        box-shadow: 0px 6px 20px rgba(0,0,0,0.2);
        backface-visibility: hidden;
        padding: 30px;
    }

    .back {
        transform: rotateY(180deg);
    }

    h2 {
        text-align: center;
        color: #007bff;
        margin-bottom: 20px;
        font-weight: 600;
    }

    .btn-primary, .btn-success {
        border-radius: 8px;
    }

    .flip-link {
        color: #007bff;
        text-decoration: none;
        font-weight: 500;
        transition: color 0.3s;
    }

    .flip-link:hover {
        color: #0056b3;
        text-decoration: underline;
    }

    .alert {
        animation: fadeIn 0.8s ease-in-out;
    }

    @keyframes fadeIn {
        from { opacity: 0; }
        to { opacity: 1; }
    }

    footer {
        text-align: center;
        padding: 10px;
        color: white;
        position: absolute;
        bottom: 10px;
        width: 100%;
    }
</style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark px-3">
  <div class="container-fluid">
    <a class="navbar-brand fw-bold text-white" href="#">Student Management System</a>
  </div>
</nav>

<!-- Flip Card Container -->
<div class="flip-container" id="flipCard">
  <div class="flipper">

    <!-- Front: Login -->
    <div class="front">
      <h2>Faculty Login</h2>

      <%
      String msg = request.getParameter("msg");
      if ("registered".equals(msg)) {
      %>
          <div class="alert alert-success text-center" role="alert">
              Registration successful! Please log in.
          </div>
      <% } else if ("invalid".equals(msg)) { %>
          <div class="alert alert-danger text-center" role="alert">
              Invalid username or password. Try again.
          </div>
      <% } %>

      <form method="post" action="login">
          <div class="mb-3">
              <label class="form-label">Username</label>
              <input type="text" class="form-control" name="username" required>
          </div>

          <div class="mb-3">
              <label class="form-label">Password</label>
              <input type="password" class="form-control" name="password" required>
          </div>

          <button type="submit" class="btn btn-primary w-100">Login</button>
      </form>

      <div class="text-center mt-3">
          <p>Don’t have an account? 
          <a href="#" class="flip-link" onclick="flipCard()">Register here</a></p>
      </div>
    </div>

    <!-- Back: Registration -->
    <div class="back">
      <h2>Faculty Registration</h2>

      <form method="post" action="register" onsubmit="return validateForm()">
          <div class="mb-3">
              <label class="form-label">Username</label>
              <input type="text" id="username" name="username" class="form-control" required>
          </div>

          <div class="mb-3">
              <label class="form-label">Password</label>
              <input type="password" id="password" name="password" class="form-control" required>
          </div>

          <div class="mb-3">
              <label class="form-label">Confirm Password</label>
              <input type="password" id="confirmPassword" name="confirmPassword" class="form-control" required>
          </div>

          <p id="errorMsg" class="text-danger text-center mb-2"></p>

          <button type="submit" class="btn btn-success w-100">Register</button>
      </form>

      <div class="text-center mt-3">
          <p>Already have an account? 
          <a href="#" class="flip-link" onclick="flipCard()">Login here</a></p>
      </div>
    </div>

  </div>
</div>

<!-- Footer -->
<footer>
  &copy; 2025 Student Management System | All Rights Reserved
</footer>

<!-- JS for Flip Animation and Validation -->
<script>
function flipCard() {
    document.getElementById('flipCard').classList.toggle('flip');
}

function validateForm() {
    const pwd = document.getElementById("password").value;
    const repwd = document.getElementById("confirmPassword").value;
    const errorMsg = document.getElementById("errorMsg");

    if (pwd !== repwd) {
        errorMsg.textContent = "Passwords do not match!";
        return false;
    }
    errorMsg.textContent = "";
    return true;
}
</script>

</body>
</html>
