<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Login / Register</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
body {
    background: linear-gradient(135deg, #667eea, #764ba2);
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.flip-card {
    background-color: transparent;
    width: 400px;
    height: 400px;
    perspective: 1000px;
}

.flip-card-inner {
    position: relative;
    width: 100%;
    height: 100%;
    text-align: center;
    transition: transform 0.8s;
    transform-style: preserve-3d;
}

.flip-card.flipped .flip-card-inner {
    transform: rotateY(180deg);
}

.flip-card-front, .flip-card-back {
    position: absolute;
    width: 100%;
    height: 100%;
    backface-visibility: hidden;
    border-radius: 15px;
    box-shadow: 0 5px 15px rgba(0,0,0,0.3);
    background: white;
    padding: 30px;
}

.flip-card-back {
    transform: rotateY(180deg);
}

.btn-toggle {
    color: #667eea;
    cursor: pointer;
    font-weight: 500;
}
</style>
</head>
<body>

<div class="flip-card" id="flipCard">
    <div class="flip-card-inner">
        <!-- LOGIN FORM -->
        <div class="flip-card-front">
            <h3 class="mb-4">Student Login</h3>
            <form method="post" action="studentLogin">
                <input type="hidden" name="action" value="login">

                <div class="mb-3 text-start">
                    <label class="form-label">Username</label>
                    <input type="text" class="form-control" name="username" required>
                </div>

                <div class="mb-3 text-start">
                    <label class="form-label">Password</label>
                    <input type="password" class="form-control" name="password" required>
                </div>

                <button type="submit" class="btn btn-primary w-100">Login</button>

                <p class="mt-3">Don’t have an account? <span class="btn-toggle" onclick="toggleCard()">Register</span></p>
            </form>
        </div>

        <!-- REGISTER FORM -->
        <div class="flip-card-back">
            <h3 class="mb-4">Student Register</h3>
            <form method="post" action="studentLogin">
                <input type="hidden" name="action" value="register">

                <div class="mb-3 text-start">
                    <label class="form-label">Username</label>
                    <input type="text" class="form-control" name="username" required>
                </div>

                <div class="mb-3 text-start">
                    <label class="form-label">Email</label>
                    <input type="email" class="form-control" name="email" required>
                </div>

                <div class="mb-3 text-start">
                    <label class="form-label">Password</label>
                    <input type="password" class="form-control" name="password" required>
                </div>

                <button type="submit" class="btn btn-success w-100">Register</button>

                <p class="mt-3">Already have an account? <span class="btn-toggle" onclick="toggleCard()">Login</span></p>
            </form>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<!-- Flip Animation Script -->
<script>
function toggleCard() {
    document.getElementById('flipCard').classList.toggle('flipped');
}
</script>

</body>
</html>
