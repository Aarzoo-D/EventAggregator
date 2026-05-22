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
import java.sql.Date;

@WebServlet("/addEvent")
public class AddEventServlet extends HttpServlet {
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
        
        String title = request.getParameter("title");
        String category = request.getParameter("category");
        Date date = Date.valueOf(request.getParameter("date"));
        String description = request.getParameter("description");
        
        // Advanced Fields
        String timeStr = request.getParameter("time");
        java.sql.Time time = (timeStr != null && !timeStr.isEmpty()) ? java.sql.Time.valueOf(timeStr + ":00") : null;
        String location = request.getParameter("location");
        String eligibility = request.getParameter("eligibility");
        String lastDateStr = request.getParameter("lastDate");
        java.sql.Date lastDate = (lastDateStr != null && !lastDateStr.isEmpty()) ? java.sql.Date.valueOf(lastDateStr) : null;
        int seats = request.getParameter("seats") != null && !request.getParameter("seats").isEmpty() ? Integer.parseInt(request.getParameter("seats")) : 0;
        String mode = request.getParameter("mode");
        String prize = request.getParameter("prize");
        
        Event event = new Event();
        event.setTitle(title);
        event.setCategory(category);
        event.setDate(date);
        event.setDescription(description);
        
        event.setTime(time);
        event.setLocation(location);
        event.setEligibility(eligibility);
        event.setLastDate(lastDate);
        event.setSeats(seats);
        event.setMode(mode);
        event.setPrize(prize);
        
        event.setCreatedBy(user.getId());
        
        EventDAO eventDAO = new EventDAO();
        if (eventDAO.addEvent(event)) {
            response.sendRedirect("admin-dashboard?success=Event added successfully.");
        } else {
            response.sendRedirect("add-event.jsp?error=Failed to add event.");
        }
    }
}
