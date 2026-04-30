package com.campusevent.servlets;

import com.campusevent.dao.EventDAO;
import com.campusevent.dao.RegistrationDAO;
import com.campusevent.models.Event;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

public class ViewEventsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EventDAO eventDAO = new EventDAO();
    private RegistrationDAO registrationDAO = new RegistrationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login");
            return;
        }

        String userRole = (String) session.getAttribute("userRole");
        List<Event> events;

        if ("admin".equals(userRole)) {
            int adminId = (Integer) session.getAttribute("userId");
            events = eventDAO.getEventsByAdmin(adminId);
        } else {
            events = eventDAO.getAllEvents();
        }

        // Get registration counts for each event
        for (Event event : events) {
            int count = registrationDAO.getRegistrationCount(event.getEventId());
            request.setAttribute("registrationCount_" + event.getEventId(), count);
        }

        request.setAttribute("events", events);
        request.setAttribute("userRole", userRole);
        request.getRequestDispatcher("viewEvents.jsp").forward(request, response);
    }
}
