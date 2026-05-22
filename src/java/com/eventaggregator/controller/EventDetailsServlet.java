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

@WebServlet("/eventDetails")
public class EventDetailsServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            int eventId = Integer.parseInt(request.getParameter("id"));
            EventDAO eventDAO = new EventDAO();
            Event event = eventDAO.getEventById(eventId);
            
            if (event != null) {
                request.setAttribute("event", event);
                request.getRequestDispatcher("event-details.jsp").forward(request, response);
            } else {
                response.sendRedirect("dashboard?error=Event not found");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("dashboard?error=Invalid Event ID");
        }
    }
}
