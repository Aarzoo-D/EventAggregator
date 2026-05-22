package com.eventaggregator.controller;

import com.eventaggregator.dao.EventDAO;
import com.eventaggregator.dao.RegistrationDAO;
import com.eventaggregator.model.Event;
import com.eventaggregator.model.Registration;
import com.eventaggregator.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/eventRegistrations")
public class EventRegistrationsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        if (!"admin".equals(user.getRole())) {
            response.sendRedirect("dashboard");
            return;
        }

        try {
            int eventId = Integer.parseInt(request.getParameter("id"));
            
            EventDAO eventDAO = new EventDAO();
            Event event = eventDAO.getEventById(eventId);
            
            RegistrationDAO regDAO = new RegistrationDAO();
            List<Registration> registrations = regDAO.getDetailedRegistrations(eventId);
            
            request.setAttribute("event", event);
            request.setAttribute("registrations", registrations);
            request.getRequestDispatcher("event-registrations.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendRedirect("admin-dashboard?error=Invalid Event ID");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin-dashboard?error=An unexpected error occurred");
        }
    }
}
