<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.eventaggregator.model.User" %>
<%
    User loggedInUser = (User) session.getAttribute("user");
    if (loggedInUser == null || !"admin".equals(loggedInUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Post New Event - Event Aggregator</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <nav>
        <a href="admin-dashboard" class="nav-brand">EventAggregator <span style="font-size: 0.8rem; background: var(--primary); padding: 2px 8px; border-radius: 12px; color: white;">Admin</span></a>
        
        <div class="nav-links">
            <a href="admin-dashboard">Back to Dashboard</a>
            <button id="theme-toggle" class="theme-toggle">
                <i class="fas fa-moon"></i>
            </button>
            <a href="logout" class="btn btn-outline" style="padding: 0.5rem 1rem;"><i class="fas fa-sign-out-alt"></i></a>
        </div>
    </nav>

    <main class="container">
        <div class="form-container glass">
            <h2>Post New Event</h2>
            
            <% 
                String error = request.getParameter("error");
                if (error != null) {
            %>
                <div class="alert alert-error"><i class="fas fa-exclamation-circle"></i> <%= error %></div>
            <% } %>

            <form action="${pageContext.request.contextPath}/addEvent" method="POST">
                <div class="form-group">
                    <label for="title">Event Title</label>
                    <input type="text" id="title" name="title" required placeholder="e.g. Google Next Hackathon">
                </div>
                <div class="form-group">
                    <label for="category">Category</label>
                    <select id="category" name="category" required class="form-control">
                        <option value="Hackathon">Hackathon</option>
                        <option value="Caltuarl">Caltuarl</option>
                        <option value="Workshop">Workshop</option>
                        <option value="Internship">Internship</option>
                        <option value="Seminar">Seminar</option>
                        <option value="Competition">Competition</option>
                        <option value="Placement Drive">Placement Drive</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="date">Event Date</label>
                    <input type="date" id="date" name="date" required>
                </div>
                <div class="form-group" style="grid-column: 1 / -1;">
                    <label>Event Description *</label>
                    <textarea name="description" rows="5" required></textarea>
                </div>
                
                <h3 style="grid-column: 1 / -1; margin-top: 1.5rem; margin-bottom: 0.5rem; color: var(--primary-color);">Advanced Details (Optional)</h3>
                
                <div class="form-group">
                    <label>Event Time</label>
                    <input type="time" name="time">
                </div>
                <div class="form-group">
                    <label>Location / Venue</label>
                    <input type="text" name="location" placeholder="e.g., Auditorium A">
                </div>
                <div class="form-group">
                    <label>Eligibility Criteria</label>
                    <input type="text" name="eligibility" placeholder="e.g., 3rd Year CS Students">
                </div>
                <div class="form-group">
                    <label>Last Date to Register</label>
                    <input type="date" name="lastDate">
                </div>
                <div class="form-group">
                    <label>Available Seats</label>
                    <input type="number" name="seats" placeholder="Leave empty for unlimited" min="1">
                </div>
                <div class="form-group">
                    <label>Event Mode</label>
                    <select name="mode">
                        <option value="">Select Mode</option>
                        <option value="Offline">Offline</option>
                        <option value="Online">Online</option>
                        <option value="Hybrid">Hybrid</option>
                    </select>
                </div>
                <div class="form-group" style="grid-column: 1 / -1;">
                    <label>Prize / Benefits</label>
                    <input type="text" name="prize" placeholder="e.g., $1000 Cash Prize or Certificate">
                </div>

                <div style="grid-column: 1 / -1; margin-top: 1rem;">
                    <button type="submit" class="btn btn-primary" style="width: 100%;"><i class="fas fa-plus-circle"></i> Create Event</button>
                </div>
            </form>
        </div>
    </main>

    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
