<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.campusevent.models.Event" %>
<%
    String userName = (String) session.getAttribute("userName");
    String userRole = (String) session.getAttribute("userRole");

    if (userName == null) {
        response.sendRedirect("login");
        return;
    }

    @SuppressWarnings("unchecked")
    List<Event> events = (List<Event>) request.getAttribute("events");
    if (events == null) {
        events = new java.util.ArrayList<>();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Events - Campus Event Registration</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <header>
        <h1>Campus Event Registration System</h1>
        <nav>
            <span>Welcome, <%= userName %></span> |
            <% if ("admin".equals(userRole)) { %>
                <a href="adminDashboard">Dashboard</a> |
                <a href="createEvent">Create Event</a> |
            <% } else { %>
                <a href="studentDashboard">Dashboard</a> |
                <a href="viewRegistrations">My Registrations</a> |
            <% } %>
            <a href="logout">Logout</a>
        </nav>
    </header>

    <div class="container">
        <div class="card">
            <h2><% if ("admin".equals(userRole)) { %>My Events<% } else { %>Available Events<% } %></h2>

            <% if (events.isEmpty()) { %>
                <p class="text-center text-muted">No events available at the moment.</p>
            <% } else { %>
                <table>
                    <thead>
                        <tr>
                            <th>Event Title</th>
                            <th>Description</th>
                            <th>Date</th>
                            <% if ("admin".equals(userRole)) { %>
                                <th>Registrations</th>
                                <th>Actions</th>
                            <% } else { %>
                                <th>Registrations</th>
                                <th>Action</th>
                            <% } %>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Event event : events) {
                            Integer regCount = (Integer) request.getAttribute("registrationCount_" + event.getEventId());
                            if (regCount == null) regCount = 0;
                        %>
                            <tr>
                                <td><strong><%= event.getTitle() %></strong></td>
                                <td><%= event.getDescription() %></td>
                                <td><%= event.getDate() %></td>
                                <td><span class="info-badge"><%= regCount %> students</span></td>
                                <td>
                                    <% if ("admin".equals(userRole)) { %>
                                        <a href="viewRegistrations?eventId=<%= event.getEventId() %>">
                                            <button type="button" class="btn-small">View Registrations</button>
                                        </a>
                                    <% } else { %>
                                        <form method="POST" action="applyEvent" style="display: inline;">
                                            <input type="hidden" name="eventId" value="<%= event.getEventId() %>">
                                            <button type="submit" class="btn-small">Register</button>
                                        </form>
                                    <% } %>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } %>
        </div>
    </div>

    <footer>
        <p>&copy; 2024 Campus Event Registration System. All rights reserved.</p>
    </footer>
</body>
</html>
