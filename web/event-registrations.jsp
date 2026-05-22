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
    <title>Registrations - <%= event.getTitle() %></title>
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
        
        <div style="margin-bottom: 2rem;">
            <h2>Registrations for: <span style="color: var(--primary);"><%= event.getTitle() %></span></h2>
            <p style="color: var(--text-muted);"><i class="fas fa-calendar"></i> <%= event.getDate() %> &nbsp;|&nbsp; <i class="fas fa-tag"></i> <%= event.getCategory() %></p>
        </div>

    <% List<com.eventaggregator.model.Registration> registrations = (List<com.eventaggregator.model.Registration>) request.getAttribute("registrations"); %>
    
    <% if (registrations != null && !registrations.isEmpty()) { %>
        <div class="table-container glass">
            <table class="admin-table">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Student Name</th>
                        <th>Email Address</th>
                        <th>College</th>
                        <th>Branch (Year)</th>
                        <th>Phone</th>
                        <th>Resume</th>
                        <th>Reg Date</th>
                    </tr>
                </thead>
                <tbody>
                    <% int i = 1; for (com.eventaggregator.model.Registration r : registrations) { %>
                    <tr>
                        <td style="color: var(--text-muted);"><%= i++ %></td>
                        <td><strong><%= r.getUserName() %></strong></td>
                        <td><%= r.getUserEmail() %></td>
                        <td><%= r.getCollegeName() != null ? r.getCollegeName() : "-" %></td>
                        <td><%= r.getBranch() != null ? r.getBranch() : "-" %> (<%= r.getYear() != null ? r.getYear() : "-" %>)</td>
                        <td><%= r.getPhone() != null ? r.getPhone() : "-" %></td>
                        <td>
                            <% if (r.getResumePath() != null && !r.getResumePath().isEmpty()) { %>
                                <a href="<%= r.getResumePath() %>" target="_blank" style="color: var(--primary-color);">View <i class="fas fa-external-link-alt"></i></a>
                            <% } else { %>
                                -
                            <% } %>
                        </td>
                        <td><%= r.getRegistrationDate() %></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        <% } else { %>
            <div class="empty-state glass">
                <img src="https://cdni.iconscout.com/illustration/premium/thumb/empty-state-2130362-1800926.png" alt="No data" style="width:150px; opacity: 0.7;">
                <h3>No Registrations Yet</h3>
                <p>No students have registered for this event so far.</p>
            </div>
        <% } %>

    </main>

    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
