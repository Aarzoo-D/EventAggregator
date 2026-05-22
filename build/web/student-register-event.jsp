<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.eventaggregator.model.User, com.eventaggregator.dao.EventDAO, com.eventaggregator.model.Event" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"student".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    String eventIdParam = request.getParameter("id");
    if (eventIdParam == null) {
        response.sendRedirect("dashboard");
        return;
    }
    
    EventDAO dao = new EventDAO();
    Event event = dao.getEventById(Integer.parseInt(eventIdParam));
    if (event == null) {
        response.sendRedirect("dashboard");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register for <%= event.getTitle() %> - EventHub</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <nav>
        <a href="dashboard" class="nav-brand">EventHub</a>
        <div class="nav-links">
            <a href="dashboard">Dashboard</a>
            <button class="theme-toggle" id="theme-toggle"><i class="fas fa-moon"></i></button>
            <a href="logout" class="btn btn-outline" style="padding: 0.5rem 1.2rem;">Logout</a>
        </div>
    </nav>

    <div class="container">
        <div class="form-container" style="max-width: 600px;">
            <h2>Register for Event</h2>
            <p style="text-align: center; color: var(--text-secondary); margin-bottom: 2rem;">
                <%= event.getTitle() %>
            </p>

            <form action="registerEvent" method="POST">
                <input type="hidden" name="eventId" value="<%= event.getId() %>">
                
                <div class="form-group">
                    <label>Full Name *</label>
                    <input type="text" name="name" value="<%= user.getName() %>" required disabled style="opacity:0.7;">
                </div>
                
                <div class="form-group">
                    <label>College/University Name *</label>
                    <input type="text" name="collegeName" placeholder="E.g., Stanford University" required>
                </div>

                <div class="form-group">
                    <label>Branch / Department *</label>
                    <input type="text" name="branch" placeholder="E.g., Computer Science" required>
                </div>

                <div class="form-group">
                    <label>Year / Semester *</label>
                    <select name="year" required>
                        <option value="">Select Year</option>
                        <option value="1st Year">1st Year</option>
                        <option value="2nd Year">2nd Year</option>
                        <option value="3rd Year">3rd Year</option>
                        <option value="4th Year">4th Year</option>
                        <option value="Alumni">Alumni</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Contact Number *</label>
                    <input type="tel" name="phone" placeholder="+1 234 567 8900" required>
                </div>
                
                <div class="form-group">
                    <label>Top Skills (Comma Separated)</label>
                    <input type="text" name="skills" placeholder="E.g., Java, React, ML">
                </div>

                <div class="form-group">
                    <label>Why do you want to participate? (Optional)</label>
                    <textarea name="message" rows="3" placeholder="Let the organizers know your motivation..."></textarea>
                </div>

                <div class="form-group">
                    <label>Resume Link / Portfolio Link (Optional)</label>
                    <input type="url" name="resumePath" placeholder="https://linkedin.com/in/yourprofile">
                </div>

                <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 1rem;">Complete Registration <i class="fas fa-check-circle"></i></button>
            </form>
        </div>
    </div>
    
    <script src="js/script.js"></script>
</body>
</html>
