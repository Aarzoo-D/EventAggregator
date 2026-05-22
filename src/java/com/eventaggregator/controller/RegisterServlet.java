package com.eventaggregator.controller;

import com.eventaggregator.dao.UserDAO;
import com.eventaggregator.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");
        if (role == null || role.isEmpty()) role = "student"; // Default
        
        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password); // Note: Should hash in production
        user.setRole(role);
        
        UserDAO userDAO = new UserDAO();
        String registrationResult = userDAO.registerUser(user);
        
        if ("SUCCESS".equals(registrationResult)) {
            response.sendRedirect("login.jsp?success=Registration successful. Please login.");
        } else {
            // Safely encode the dynamic error message to pass it via URL
            String encodedError = java.net.URLEncoder.encode(registrationResult, "UTF-8");
            response.sendRedirect("register.jsp?error=" + encodedError);
        }
    }
}
