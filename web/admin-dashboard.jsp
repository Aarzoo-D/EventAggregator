<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.eventaggregator.model.Event" %>
<%@ page import="com.eventaggregator.model.User" %>
<%@ page import="java.util.List" %>
<%
    User loggedInUser = (User) session.getAttribute("user");
    if (loggedInUser == null || !"admin".equals(loggedInUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Event> events = (List<Event>) request.getAttribute("events");
    Integer totalStudents = (Integer) request.getAttribute("totalStudents");
    Integer totalRegistrations = (Integer) request.getAttribute("totalRegistrations");
%>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Event Aggregator</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <nav>
        <a href="admin-dashboard" class="nav-brand">EventAggregator <span style="font-size: 0.8rem; background: var(--primary); padding: 2px 8px; border-radius: 12px; color: white;">Admin</span></a>
        
        <div class="nav-links">
            <span class="user-greeting">Hello, <%= loggedInUser.getName() %>!</span>
            <a href="add-event.jsp" class="btn btn-primary"><i class="fas fa-plus"></i> Add Event</a>
            <button id="theme-toggle" class="theme-toggle">
                <i class="fas fa-moon"></i>
            </button>
            <a href="logout" class="btn btn-outline" style="padding: 0.5rem 1rem;"><i class="fas fa-sign-out-alt"></i></a>
        </div>
    </nav>

    <main class="container">
        
        <% 
            String success = request.getParameter("success");
            String error = request.getParameter("error");
            if (success != null) { out.print("<div class='alert alert-success'>" + success + "</div>"); }
            if (error != null) { out.print("<div class='alert alert-error'>" + error + "</div>"); }
        %>

        <div class="stats-grid">
            <div class="stat-card glass box-hover">
                <div class="stat-icon"><i class="fas fa-calendar-check"></i></div>
                <div class="stat-details">
                    <h3>Total Events</h3>
                    <p><%= (events != null) ? events.size() : "0" %></p>
                </div>
            </div>
            <div class="stat-card glass box-hover">
                <div class="stat-icon" style="color: #10b981; background: rgba(16,185,129,0.1);"><i class="fas fa-users"></i></div>
                <div class="stat-details">
                    <h3>Total Students</h3>
                    <p><%= (totalStudents != null) ? totalStudents : "0" %></p>
                </div>
            </div>
            <div class="stat-card glass box-hover">
                <div class="stat-icon" style="color: #f59e0b; background: rgba(245,158,11,0.1);"><i class="fas fa-ticket-alt"></i></div>
                <div class="stat-details">
                    <h3>Total Registrations</h3>
                    <p><%= (totalRegistrations != null) ? totalRegistrations : "0" %></p>
                </div>
            </div>
        </div>

        <section class="admin-events-list">
            <div style="display:flex; justify-content: space-between; align-items:center; margin-bottom: 1.5rem;">
                <h2>Manage Events</h2>
            </div>
            
            <% if (events != null && !events.isEmpty()) { %>
            <div class="table-container glass">
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>Event Name</th>
                            <th>Date</th>
                            <th>Category</th>
                            <th style="text-align:center;">Registrations</th>
                            <th style="text-align:right;">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Event e : events) { %>
                        <tr>
                            <td><strong><%= e.getTitle() %></strong></td>
                            <td><%= e.getDate() %></td>
                            <td><span class="category-tag"><%= e.getCategory() %></span></td>
                            <td style="text-align:center;">
                                <strong style="font-size: 1.1rem; color: var(--primary-color);"><%= e.getTotalRegistrations() %></strong><br>
                                <a href="eventRegistrations?id=<%= e.getId() %>" class="btn btn-sm btn-outline" style="margin-top: 5px;"><i class="fas fa-eye"></i> View list</a>
                            </td>
                            <td style="text-align:right;">
                                <a href="editEvent?id=<%= e.getId() %>" class="btn btn-icon btn-primary" title="Edit" style="display:inline-flex"><i class="fas fa-edit"></i></a>
                                <form action="deleteEvent" method="POST" style="display:inline;">
                                    <input type="hidden" name="eventId" value="<%= e.getId() %>">
                                    <button type="submit" class="btn btn-icon btn-danger" onclick="return confirm('Delete this event?');" title="Delete" style="display:inline-flex">
                                        <i class="fas fa-trash"></i>
                                    </button>
                                </form>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
            <% } else { %>
                <div class="empty-state glass">
                    <img src="https://cdni.iconscout.com/illustration/premium/thumb/folder-empty-illustration-download-in-svg-png-gif-file-formats--no-data-directory-search-not-found-business-pack-illustrations-5386411.png?f=webp" alt="No data" style="width:150px; opacity: 0.7;">
                    <h3>No Events Found</h3>
                    <p>It looks a bit empty here. Try adding some events.</p>
                    <a href="add-event.jsp" class="btn btn-primary" style="margin-top: 1rem;">Add Event</a>
                </div>
            <% } %>
        </section>

    </main>

    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
