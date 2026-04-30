<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Campus Event Registration</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <header>
        <h1>Campus Event Registration System</h1>
    </header>

    <div class="container">
        <div class="card">
            <h2>Student Registration</h2>

            <% if (request.getAttribute("errorMessage") != null) { %>
                <div class="message error-message">
                    <%= request.getAttribute("errorMessage") %>
                </div>
            <% } %>

            <% if (request.getAttribute("successMessage") != null) { %>
                <div class="message success-message">
                    <%= request.getAttribute("successMessage") %>
                </div>
            <% } %>

            <form method="POST" action="register">
                <div class="form-group">
                    <label for="name">Full Name:</label>
                    <input type="text" id="name" name="name" required>
                </div>

                <div class="form-group">
                    <label for="email">Email:</label>
                    <input type="email" id="email" name="email" required>
                </div>

                <div class="form-group">
                    <label for="password">Password:</label>
                    <input type="password" id="password" name="password" required>
                </div>

                <div class="form-group">
                    <label for="confirmPassword">Confirm Password:</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" required>
                </div>

                <button type="submit">Register</button>
            </form>

            <p style="margin-top: 20px;">Already have an account? <a href="login">Login here</a></p>
        </div>
    </div>

    <footer>
        <p>&copy; 2024 Campus Event Registration System. All rights reserved.</p>
    </footer>
</body>
</html>
