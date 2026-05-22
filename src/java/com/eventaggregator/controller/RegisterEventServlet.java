package com.eventaggregator.controller;

import com.eventaggregator.dao.RegistrationDAO;
import com.eventaggregator.model.Registration;
import com.eventaggregator.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/registerEvent")
public class RegisterEventServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        try {
            User user = (User) session.getAttribute("user");
            int eventId = Integer.parseInt(request.getParameter("eventId"));
            
            Registration reg = new Registration();
            reg.setUserId(user.getId());
            reg.setEventId(eventId);
            reg.setCollegeName(request.getParameter("collegeName"));
            reg.setBranch(request.getParameter("branch"));
            reg.setYear(request.getParameter("year"));
            reg.setPhone(request.getParameter("phone"));
            reg.setSkills(request.getParameter("skills"));
            reg.setMessage(request.getParameter("message"));
            // For file uploads, a dedicated mechanism is needed, using plain path for now
            reg.setResumePath(request.getParameter("resumePath"));
            
            RegistrationDAO regDAO = new RegistrationDAO();
            String status = regDAO.registerStudent(reg);
            
            if ("SUCCESS".equals(status)) {
                response.sendRedirect("dashboard?success=Successfully registered for event!");
            } else if ("DUPLICATE".equals(status)) {
                response.sendRedirect("dashboard?error=You already registered for this event.");
            } else {
                response.sendRedirect("dashboard?error=Registration failed: " + java.net.URLEncoder.encode(status, "UTF-8"));
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("dashboard?error=Invalid Event Data");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard?error=Unexpected error occurred");
        }
    }
}
