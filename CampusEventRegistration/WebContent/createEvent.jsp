<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String userName = (String) session.getAttribute("userName");
    String userRole = (String) session.getAttribute("userRole");

    if (userName == null) {
        response.sendRedirect("login");
        return;
    }

    if (!"admin".equals(userRole)) {
        response.sendRedirect("login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Event - Campus Event Registration</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <header>
        <h1>Campus Event Registration System</h1>
        <nav>
            <span>Welcome, <%= userName %></span> |
            <a href="adminDashboard">Dashboard</a> |
            <a href="viewEvents">My Events</a> |
            <a href="logout">Logout</a>
        </nav>
    </header>

    <div class="container">
        <div class="card">
            <h2>Create New Event</h2>

            <% if (request.getAttribute("errorMessage") != null) { %>
                <div class="message error-message">
                    <%= request.getAttribute("errorMessage") %>
                </div>
            <% } %>

            <form method="POST" action="createEvent">
                <div class="form-group">
                    <label for="title">Event Title:</label>
                    <input type="text" id="title" name="title" required>
                </div>

                <div class="form-group">
                    <label for="description">Description:</label>
                    <textarea id="description" name="description" required></textarea>
                </div>

                <div class="form-group">
                    <label for="date">Event Date:</label>
                    <input type="date" id="date" name="date" required>
                </div>

                <button type="submit">Create Event</button>
                <a href="viewEvents" style="margin-left: 10px;">
                    <button type="button" style="background-color: #7f8c8d;">Cancel</button>
                </a>
            </form>
        </div>
    </div>

    <footer>
        <p>&copy; 2024 Campus Event Registration System. All rights reserved.</p>
    </footer>
</body>
</html>
