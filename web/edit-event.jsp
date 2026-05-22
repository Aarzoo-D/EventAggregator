<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.eventaggregator.model.Event" %>
<%@ page import="com.eventaggregator.model.User" %>
<%
    User loggedInUser = (User) session.getAttribute("user");
    if (loggedInUser == null || !"admin".equals(loggedInUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    Event event = (Event) request.getAttribute("event");
    if (event == null) {
        response.sendRedirect("admin-dashboard");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Event - Event Aggregator</title>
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
        </div>
    </nav>

    <main class="container">
        <div class="form-container glass">
            <h2><i class="fas fa-edit"></i> Edit Event</h2>
            
            <% 
                String error = request.getParameter("error");
                if (error != null) {
            %>
                <div class="alert alert-error"><%= error %></div>
            <% } %>

            <form action="editEvent" method="POST">
                <input type="hidden" name="id" value="<%= event.getId() %>">
                <div class="form-group">
                    <label for="title">Event Title</label>
                    <input type="text" id="title" name="title" value="<%= event.getTitle() %>" required>
                </div>
                <div class="form-group">
                    <label for="category">Category</label>
                    <select id="category" name="category" required class="form-control">
                        <option value="Hackathon" <%= "Hackathon".equals(event.getCategory()) ? "selected" : "" %>>Hackathon</option>
                        <option value="Cultural" <%= "Cultural".equals(event.getCategory()) ? "selected" : "" %>>Cultural</option>
                        <option value="Workshop" <%= "Workshop".equals(event.getCategory()) ? "selected" : "" %>>Workshop</option>
                        <option value="Internship" <%= "Internship".equals(event.getCategory()) ? "selected" : "" %>>Internship</option>
                        <option value="Seminar" <%= "Seminar".equals(event.getCategory()) ? "selected" : "" %>>Seminar</option>
                        <option value="Competition" <%= "Competition".equals(event.getCategory()) ? "selected" : "" %>>Competition</option>
                        <option value="Placement Drive" <%= "Placement Drive".equals(event.getCategory()) ? "selected" : "" %>>Placement Drive</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="date">Event Date</label>
                    <input type="date" id="date" name="date" value="<%= event.getDate() %>" required>
                </div>
                <div class="form-group" style="grid-column: 1 / -1;">
                    <label>Event Description *</label>
                    <textarea name="description" rows="5" required><%= event.getDescription() %></textarea>
                </div>
                
                <h3 style="grid-column: 1 / -1; margin-top: 1.5rem; margin-bottom: 0.5rem; color: var(--primary-color);">Advanced Details (Optional)</h3>
                
                <div class="form-group">
                    <label>Event Time</label>
                    <input type="time" name="time" value="<%= event.getTime() != null ? event.getTime().toString().substring(0,5) : "" %>">
                </div>
                <div class="form-group">
                    <label>Location / Venue</label>
                    <input type="text" name="location" value="<%= event.getLocation() != null ? event.getLocation() : "" %>">
                </div>
                <div class="form-group">
                    <label>Eligibility Criteria</label>
                    <input type="text" name="eligibility" value="<%= event.getEligibility() != null ? event.getEligibility() : "" %>">
                </div>
                <div class="form-group">
                    <label>Last Date to Register</label>
                    <input type="date" name="lastDate" value="<%= event.getLastDate() != null ? event.getLastDate() : "" %>">
                </div>
                <div class="form-group">
                    <label>Available Seats</label>
                    <input type="number" name="seats" value="<%= event.getSeats() > 0 ? event.getSeats() : "" %>" min="1">
                </div>
                <div class="form-group">
                    <label>Event Mode</label>
                    <select name="mode">
                        <option value="Offline" <%= "Offline".equals(event.getMode()) ? "selected" : "" %>>Offline</option>
                        <option value="Online" <%= "Online".equals(event.getMode()) ? "selected" : "" %>>Online</option>
                        <option value="Hybrid" <%= "Hybrid".equals(event.getMode()) ? "selected" : "" %>>Hybrid</option>
                        <option value="" <%= event.getMode() == null ? "selected" : "" %>>Select Mode</option>
                    </select>
                </div>
                <div class="form-group" style="grid-column: 1 / -1;">
                    <label>Prize / Benefits</label>
                    <input type="text" name="prize" value="<%= event.getPrize() != null ? event.getPrize() : "" %>">
                </div>

                <div style="grid-column: 1 / -1; margin-top: 1rem;">
                    <button type="submit" class="btn btn-primary" style="width: 100%;"><i class="fas fa-save"></i> Update Event</button>
                </div>
            </form>
        </div>
    </main>

    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
