<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.campusevent.models.Event" %>
<%@ page import="com.campusevent.models.User" %>
<%@ page import="com.campusevent.models.Registration" %>
<%
    String userName = (String) session.getAttribute("userName");
    String userRole = (String) session.getAttribute("userRole");

    if (userName == null) {
        response.sendRedirect("login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Registrations - Campus Event Registration</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <header>
        <h1>Campus Event Registration System</h1>
        <nav>
            <span>Welcome, <%= userName %></span> |
            <% if ("admin".equals(userRole)) { %>
                <a href="adminDashboard">Dashboard</a> |
                <a href="viewEvents">My Events</a> |
            <% } else { %>
                <a href="studentDashboard">Dashboard</a> |
                <a href="viewEvents">Available Events</a> |
            <% } %>
            <a href="logout">Logout</a>
        </nav>
    </header>

    <div class="container">
        <div class="card">
            <% if ("admin".equals(userRole)) { %>
                <%
                    Event event = (Event) request.getAttribute("event");
                    @SuppressWarnings("unchecked")
                    List<User> students = (List<User>) request.getAttribute("students");
                    if (students == null) {
                        students = new java.util.ArrayList<>();
                    }
                %>

                <h2>Event: <%= event != null ? event.getTitle() : "Event" %></h2>

                <% if (event != null) { %>
                    <div class="event-item">
                        <h3><%= event.getTitle() %></h3>
                        <p><strong>Description:</strong> <%= event.getDescription() %></p>
                        <p><strong>Date:</strong> <%= event.getDate() %></p>
                        <p><strong>Total Registrations:</strong> <%= students.size() %></p>
                    </div>
                <% } %>

                <h3>Registered Students:</h3>
                <% if (students.isEmpty()) { %>
                    <p class="text-center text-muted">No students registered yet.</p>
                <% } else { %>
                    <table>
                        <thead>
                            <tr>
                                <th>Student ID</th>
                                <th>Name</th>
                                <th>Email</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (User student : students) { %>
                                <tr>
                                    <td><%= student.getId() %></td>
                                    <td><%= student.getName() %></td>
                                    <td><%= student.getEmail() %></td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                <% } %>

                <a href="viewEvents" style="margin-top: 20px; display: inline-block;">
                    <button type="button">Back to My Events</button>
                </a>

            <% } else { %>
                <h2>My Registrations</h2>

                <%
                    @SuppressWarnings("unchecked")
                    List<Event> events = (List<Event>) request.getAttribute("events");
                    if (events == null) {
                        events = new java.util.ArrayList<>();
                    }
                %>

                <% if (events.isEmpty()) { %>
                    <p class="text-center text-muted">You haven't registered for any events yet.</p>
                    <a href="viewEvents" style="margin-top: 20px; display: inline-block;">
                        <button type="button">Browse Available Events</button>
                    </a>
                <% } else { %>
                    <table>
                        <thead>
                            <tr>
                                <th>Event Title</th>
                                <th>Description</th>
                                <th>Date</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Event event : events) { %>
                                <tr>
                                    <td><strong><%= event.getTitle() %></strong></td>
                                    <td><%= event.getDescription() %></td>
                                    <td><%= event.getDate() %></td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                <% } %>
            <% } %>
        </div>
    </div>

    <footer>
        <p>&copy; 2024 Campus Event Registration System. All rights reserved.</p>
    </footer>
</body>
</html>
