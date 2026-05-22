package com.eventaggregator.controller;

import com.eventaggregator.dao.BookmarkDAO;
import com.eventaggregator.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/toggleBookmark")
public class BookmarkServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        int eventId = Integer.parseInt(request.getParameter("eventId"));
        String source = request.getParameter("source"); // to know where to redirect
        
        BookmarkDAO bookmarkDAO = new BookmarkDAO();
        boolean isBookmarked = bookmarkDAO.toggleBookmark(user.getId(), eventId);
        
        if ("bookmarks".equals(source)) {
            response.sendRedirect("bookmarks");
        } else {
            response.sendRedirect("dashboard");
        }
    }
}
