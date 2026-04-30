package com.campusevent.servlets;

import com.campusevent.dao.RegistrationDAO;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;

public class ApplyEventServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private RegistrationDAO registrationDAO = new RegistrationDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login");
            return;
        }

        String userRole = (String) session.getAttribute("userRole");
        if (!"student".equals(userRole)) {
            response.sendRedirect("login");
            return;
        }

        int studentId = (Integer) session.getAttribute("userId");
        String eventIdStr = request.getParameter("eventId");

        if (eventIdStr == null || eventIdStr.trim().isEmpty()) {
            response.sendRedirect("viewEvents");
            return;
        }

        try {
            int eventId = Integer.parseInt(eventIdStr);

            if (registrationDAO.isStudentRegistered(studentId, eventId)) {
                request.setAttribute("errorMessage", "You are already registered for this event!");
                request.getRequestDispatcher("viewEvents").forward(request, response);
                return;
            }

            boolean isRegistered = registrationDAO.registerForEvent(studentId, eventId);

            if (isRegistered) {
                response.sendRedirect("viewEvents");
            } else {
                request.setAttribute("errorMessage", "Registration failed. Please try again.");
                request.getRequestDispatcher("viewEvents").forward(request, response);
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("viewEvents");
        }
    }
}
