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

@WebServlet("/admin-dashboard")
public class AdminServlet extends HttpServlet {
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

        EventDAO eventDAO = new EventDAO();
        List<Event> events = eventDAO.getAllEventsForAdmin();
        
        int totalRegistrations = 0;
        for(Event e : events) {
            totalRegistrations += e.getTotalRegistrations();
        }
        
        com.eventaggregator.dao.UserDAO userDAO = new com.eventaggregator.dao.UserDAO();
        int totalStudents = userDAO.getTotalStudents();
        
        request.setAttribute("events", events);
        request.setAttribute("totalRegistrations", totalRegistrations);
        request.setAttribute("totalStudents", totalStudents);
        request.getRequestDispatcher("admin-dashboard.jsp").forward(request, response);
    }
}
