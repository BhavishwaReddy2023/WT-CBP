package com.campusevent.servlets;

import com.campusevent.dao.EventDAO;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;

public class CreateEventServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EventDAO eventDAO = new EventDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login");
            return;
        }

        String userRole = (String) session.getAttribute("userRole");
        if (!"admin".equals(userRole)) {
            response.sendRedirect("login");
            return;
        }

        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String date = request.getParameter("date");
        int createdBy = (Integer) session.getAttribute("userId");

        // Validation
        if (title == null || title.trim().isEmpty() ||
            description == null || description.trim().isEmpty() ||
            date == null || date.trim().isEmpty()) {
            request.setAttribute("errorMessage", "All fields are required!");
            request.getRequestDispatcher("createEvent.jsp").forward(request, response);
            return;
        }

        boolean isCreated = eventDAO.createEvent(title, description, date, createdBy);

        if (isCreated) {
            response.sendRedirect("viewEvents");
        } else {
            request.setAttribute("errorMessage", "Event creation failed. Please try again.");
            request.getRequestDispatcher("createEvent.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login");
            return;
        }

        String userRole = (String) session.getAttribute("userRole");
        if (!"admin".equals(userRole)) {
            response.sendRedirect("login");
            return;
        }

        request.getRequestDispatcher("createEvent.jsp").forward(request, response);
    }
}
