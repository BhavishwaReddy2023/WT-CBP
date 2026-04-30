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
    <title>Admin Dashboard - Campus Event Registration</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <header>
        <h1>Campus Event Registration System - Admin Dashboard</h1>
        <nav>
            <span>Welcome, <%= userName %> (Admin)</span> |
            <a href="createEvent">Create Event</a> |
            <a href="viewEvents">View Events</a> |
            <a href="logout">Logout</a>
        </nav>
    </header>

    <div class="container">
        <div class="card">
            <h2>Admin Dashboard</h2>
            <p>Welcome to the Admin Dashboard. You can create new events and view registrations for your events.</p>

            <h3>Quick Actions:</h3>
            <ul>
                <li><a href="createEvent">Create a New Event</a> - Add a new campus event</li>
                <li><a href="viewEvents">View My Events</a> - See all events you created</li>
            </ul>

            <h3>Features:</h3>
            <ul>
                <li>Create and manage campus events</li>
                <li>View all students registered for your events</li>
                <li>Manage event details</li>
            </ul>
        </div>
    </div>

    <footer>
        <p>&copy; 2024 Campus Event Registration System. All rights reserved.</p>
    </footer>
</body>
</html>
