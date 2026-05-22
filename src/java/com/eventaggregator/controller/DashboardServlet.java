package com.eventaggregator.controller;

import com.eventaggregator.dao.EventDAO;
import com.eventaggregator.model.Event;
import com.eventaggregator.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        
        EventDAO eventDAO = new EventDAO();
        List<Event> availableEvents = eventDAO.getAvailableEvents(user.getId());
        List<Event> registeredEvents = eventDAO.getRegisteredEventsForStudent(user.getId());
        
        request.setAttribute("availableEvents", availableEvents);
        request.setAttribute("registeredEvents", registeredEvents);
        request.getRequestDispatcher("dashboard.jsp").forward(request, response);
    }
}
