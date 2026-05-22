<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.eventaggregator.model.Event" %>
<%@ page import="com.eventaggregator.model.User" %>
<%@ page import="java.util.List" %>
<%
    User loggedInUser = (User) session.getAttribute("user");
    if (loggedInUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Event> availableEvents = (List<Event>) request.getAttribute("availableEvents");
    List<Event> registeredEvents = (List<Event>) request.getAttribute("registeredEvents");
%>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - EventHub</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <nav>
        <a href="dashboard" class="nav-brand">EventHub</a>
        <div class="nav-links">
            <span class="user-greeting" style="font-weight: 600; margin-right: 1rem;">Hello, <%= loggedInUser.getName() %>!</span>
            <a href="dashboard" class="active">Dashboard</a>
            <a href="bookmarks" class="btn btn-outline" style="padding: 0.5rem 1rem;" title="Bookmarks"><i class="fas fa-bookmark"></i></a>
            <button id="theme-toggle" class="theme-toggle" title="Toggle Theme">
                <i class="fas fa-moon"></i>
            </button>
            <a href="logout" class="btn btn-outline" style="padding: 0.5rem 1rem;" title="Logout"><i class="fas fa-sign-out-alt"></i></a>
        </div>
    </nav>

    <main class="container">
        <!-- Error/Success Alerts -->
        <% 
            String errorMsg = request.getParameter("error");
            String successMsg = request.getParameter("success");
            if (errorMsg != null) {
        %>
            <div class="alert alert-error"><i class="fas fa-exclamation-circle"></i> <%= errorMsg %></div>
        <% } else if (successMsg != null) { %>
            <div class="alert alert-success"><i class="fas fa-check-circle"></i> <%= successMsg %></div>
        <% } %>

        <div class="dashboard-grid">
            
            <!-- Sidebar: Profile Details -->
            <aside class="profile-card glass">
                <div class="profile-avatar">
                    <i class="fas fa-user-graduate"></i>
                </div>
                <h3><%= loggedInUser.getName() %></h3>
                <p><%= loggedInUser.getEmail() %></p>
                <div style="background: rgba(99, 102, 241, 0.1); padding: 1rem; border-radius: 12px; margin-bottom: 1rem;">
                    <span style="display: block; font-size: 0.85rem; color: var(--text-secondary); text-transform: uppercase;">Status</span>
                    <strong style="color: var(--primary-color);">Active Student</strong>
                </div>
                <div style="background: rgba(16, 185, 129, 0.1); padding: 1rem; border-radius: 12px;">
                    <span style="display: block; font-size: 0.85rem; color: var(--text-secondary); text-transform: uppercase;">Total Registrations</span>
                    <strong style="color: #10b981; font-size: 1.2rem;"><%= registeredEvents != null ? registeredEvents.size() : 0 %></strong>
                </div>
            </aside>

            <!-- Main Content Area -->
            <section class="dashboard-main">
                
                <!-- My Registered Events Section -->
                <div style="margin-bottom: 4rem;">
                    <h2 style="margin-bottom: 1.5rem; display: flex; align-items: center; gap: 0.5rem;">
                        <i class="fas fa-ticket-alt" style="color: #10b981;"></i> My Registered Events
                    </h2>
                    
                    <div class="events-grid" style="grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));">
                        <% if (registeredEvents != null && !registeredEvents.isEmpty()) { 
                            for (Event e : registeredEvents) {
                        %>
                        <div class="event-card glass">
                            <div class="event-header">
                                <span class="event-badge"><%= e.getCategory() %></span>
                                <span style="background: #10b981; color: white; padding: 0.2rem 0.6rem; border-radius: 50px; font-size: 0.7rem; font-weight: bold;"><i class="fas fa-check"></i> Registered</span>
                            </div>
                            <h3 class="event-title"><%= e.getTitle() %></h3>
                            <div class="event-date">
                                <i class="far fa-calendar-alt"></i> <%= e.getDate() %>
                            </div>
                            <p class="event-desc" style="font-size: 0.9rem; margin-bottom: 1rem;"><i class="fas fa-map-marker-alt"></i> <%= e.getLocation() != null ? e.getLocation() : "TBA" %></p>
                            
                            <div style="margin-top:auto;">
                                <a href="eventDetails?id=<%= e.getId() %>" class="btn btn-outline" style="width: 100%;">
                                    View Details
                                </a>
                            </div>
                        </div>
                        <%  } } else { %>
                           <div style="grid-column: 1 / -1; padding: 2rem; text-align: center; background: var(--input-bg); border-radius: var(--card-border-radius); border: 1px dashed var(--border-color);">
                               <h3 style="color: var(--text-secondary); font-size: 1.1rem;">You haven't registered for any events yet.</h3>
                           </div>
                        <% } %>
                    </div>
                </div>

                <!-- Available Upcoming Events Section -->
                <div>
                    <h2 style="margin-bottom: 1.5rem; display: flex; align-items: center; gap: 0.5rem;">
                        <i class="fas fa-compass" style="color: var(--primary-color);"></i> Discover Events
                    </h2>
                    
                    <div class="search-container" style="margin-top: 0;">
                        <input type="text" id="searchInput" class="search-input" placeholder="Search available events..." onkeyup="filterEvents()">
                    </div>

                    <div class="events-grid" id="eventsContainer">
                        <% if (availableEvents != null && !availableEvents.isEmpty()) { 
                            for (Event e : availableEvents) {
                        %>
                        <div class="event-card glass event-item" data-title="<%= e.getTitle().toLowerCase() %>" data-category="<%= e.getCategory().toLowerCase() %>">
                            <div class="event-header">
                                <span class="event-badge"><%= e.getCategory() %></span>
                                <div class="event-actions">
                                    <form action="toggleBookmark" method="POST" style="display:inline;">
                                        <input type="hidden" name="eventId" value="<%= e.getId() %>">
                                        <input type="hidden" name="source" value="dashboard">
                                        <button type="submit" class="btn-icon <%= e.isBookmarked() ? "active" : "" %>" title="Bookmark">
                                            <i class="<%= e.isBookmarked() ? "fas" : "far" %> fa-bookmark"></i>
                                        </button>
                                    </form>
                                </div>
                            </div>
                            <h3 class="event-title"><%= e.getTitle() %></h3>
                            <div class="event-date">
                                <i class="far fa-calendar-alt"></i> <%= e.getDate() %>
                            </div>
                            <p class="event-desc"><%= e.getDescription() %></p>
                            
                            <div style="margin-top:auto; display:flex; gap: 1rem; align-items:center;">
                                <a href="eventDetails?id=<%= e.getId() %>" class="btn btn-primary" style="flex:1; text-align:center;">
                                    View Details <i class="fas fa-arrow-right"></i>
                                </a>
                            </div>
                        </div>
                        <%  } } else { %>
                           <div style="grid-column: 1 / -1; text-align: center; padding: 4rem 1rem;">
                               <h3 style="color: var(--text-secondary);">No new events available right now.</h3>
                           </div>
                        <% } %>
                    </div>
                </div>

            </section>
        </div>
    </main>

    <!-- Global Footer -->
    <footer>
        <div class="footer-content">
            <div class="footer-col">
                <a href="index.jsp" class="nav-brand" style="font-size: 1.5rem; display: block; margin-bottom: 1rem;">EventHub</a>
                <p>Empowering students to find the best career and academic opportunities across universities worldwide.</p>
            </div>
            <div class="footer-col">
                <h3>Quick Links</h3>
                <a href="dashboard">Student Dashboard</a>
                <a href="bookmarks">My Bookmarks</a>
                <a href="logout">Logout</a>
            </div>
            <div class="footer-col">
                <h3>Legal</h3>
                <a href="#">Privacy Policy</a>
                <a href="#">Terms of Service</a>
            </div>
        </div>
        <div class="footer-bottom">
            &copy; 2026 EventHub Platform. All rights reserved.
        </div>
    </footer>

    <script src="${pageContext.request.contextPath}/js/script.js"></script>
    <script>
        function filterEvents() {
            let input = document.getElementById('searchInput').value.toLowerCase();
            let items = document.querySelectorAll('.event-item');
            
            items.forEach(item => {
                let title = item.getAttribute('data-title');
                let category = item.getAttribute('data-category');
                
                if (title.includes(input) || category.includes(input)) {
                    item.style.display = 'flex';
                } else {
                    item.style.display = 'none';
                }
            });
        }
    </script>
</body>
</html>
