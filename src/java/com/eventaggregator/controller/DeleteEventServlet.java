package com.eventaggregator.controller;

import com.eventaggregator.dao.EventDAO;
import com.eventaggregator.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/deleteEvent")
public class DeleteEventServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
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

        int eventId = Integer.parseInt(request.getParameter("eventId"));
        
        EventDAO eventDAO = new EventDAO();
        if (eventDAO.deleteEvent(eventId)) {
            response.sendRedirect("admin-dashboard?success=Event deleted.");
        } else {
            response.sendRedirect("admin-dashboard?error=Failed to delete event.");
        }
    }
}
