<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String userName = (String) session.getAttribute("userName");
    String userRole = (String) session.getAttribute("userRole");

    if (userName == null) {
        response.sendRedirect("login");
        return;
    }

    if (!"student".equals(userRole)) {
        response.sendRedirect("login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard - Campus Event Registration</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <header>
        <h1>Campus Event Registration System - Student Dashboard</h1>
        <nav>
            <span>Welcome, <%= userName %></span> |
            <a href="viewEvents">Available Events</a> |
            <a href="viewRegistrations">My Registrations</a> |
            <a href="logout">Logout</a>
        </nav>
    </header>

    <div class="container">
        <div class="card">
            <h2>Student Dashboard</h2>
            <p>Welcome to your Student Dashboard. You can browse available events and register for events you're interested in.</p>

            <h3>Quick Actions:</h3>
            <ul>
                <li><a href="viewEvents">Browse Events</a> - View all available campus events</li>
                <li><a href="viewRegistrations">My Registrations</a> - See events you've registered for</li>
            </ul>

            <h3>Features:</h3>
            <ul>
                <li>View all available campus events</li>
                <li>Register for events of your choice</li>
                <li>Manage your event registrations</li>
                <li>View your registration history</li>
            </ul>
        </div>
    </div>

    <footer>
        <p>&copy; 2024 Campus Event Registration System. All rights reserved.</p>
    </footer>
</body>
</html>
