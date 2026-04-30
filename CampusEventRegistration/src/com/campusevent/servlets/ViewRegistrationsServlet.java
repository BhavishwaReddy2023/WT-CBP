package com.campusevent.servlets;

import com.campusevent.dao.EventDAO;
import com.campusevent.dao.RegistrationDAO;
import com.campusevent.dao.UserDAO;
import com.campusevent.models.Event;
import com.campusevent.models.Registration;
import com.campusevent.models.User;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class ViewRegistrationsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private RegistrationDAO registrationDAO = new RegistrationDAO();
    private EventDAO eventDAO = new EventDAO();
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login");
            return;
        }

        String userRole = (String) session.getAttribute("userRole");
        int userId = (Integer) session.getAttribute("userId");

        if ("admin".equals(userRole)) {
            handleAdminRegistrations(request, response, userId);
        } else if ("student".equals(userRole)) {
            handleStudentRegistrations(request, response, userId);
        } else {
            response.sendRedirect("login");
        }
    }

    private void handleAdminRegistrations(HttpServletRequest request, HttpServletResponse response, int adminId)
            throws ServletException, IOException {

        String eventIdStr = request.getParameter("eventId");

        if (eventIdStr == null || eventIdStr.trim().isEmpty()) {
            response.sendRedirect("viewEvents");
            return;
        }

        try {
            int eventId = Integer.parseInt(eventIdStr);
            Event event = eventDAO.getEventById(eventId);

            if (event == null || event.getCreatedBy() != adminId) {
                response.sendRedirect("viewEvents");
                return;
            }

            List<Registration> registrations = registrationDAO.getRegistrationsByEvent(eventId);
            List<User> students = new ArrayList<>();

            for (Registration reg : registrations) {
                User student = userDAO.getUserById(reg.getStudentId());
                if (student != null) {
                    students.add(student);
                }
            }

            request.setAttribute("event", event);
            request.setAttribute("students", students);
            request.getRequestDispatcher("viewRegistrations.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect("viewEvents");
        }
    }

    private void handleStudentRegistrations(HttpServletRequest request, HttpServletResponse response, int studentId)
            throws ServletException, IOException {

        List<Registration> registrations = registrationDAO.getRegistrationsByStudent(studentId);
        List<Event> events = new ArrayList<>();

        for (Registration reg : registrations) {
            Event event = eventDAO.getEventById(reg.getEventId());
            if (event != null) {
                events.add(event);
            }
        }

        request.setAttribute("events", events);
        request.setAttribute("registrations", registrations);
        request.getRequestDispatcher("viewRegistrations.jsp").forward(request, response);
    }
}
