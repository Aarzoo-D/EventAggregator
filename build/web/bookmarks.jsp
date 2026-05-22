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
    List<Event> events = (List<Event>) request.getAttribute("events");
%>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Bookmarks - Event Aggregator</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <nav>
        <a href="dashboard" class="nav-brand">EventAggregator</a>
        
        <div class="nav-links">
            <span class="user-greeting">Hello, <%= loggedInUser.getName() %>!</span>
            <a href="dashboard">Upcoming</a>
            <a href="bookmarks" class="btn btn-outline active" style="padding: 0.5rem 1rem;"><i class="fas fa-bookmark"></i></a>
            <button id="theme-toggle" class="theme-toggle">
                <i class="fas fa-moon"></i>
            </button>
            <a href="logout" class="btn btn-outline" style="padding: 0.5rem 1rem;"><i class="fas fa-sign-out-alt"></i></a>
        </div>
    </nav>

    <main class="container">
        
        <section class="events-list" style="margin-top: 2rem;">
            <div style="display:flex; justify-content: space-between; align-items:center; margin-bottom: 2rem;">
                <h2><i class="fas fa-bookmark" style="color: var(--primary-color);"></i> Saved Opportunities</h2>
            </div>
            
            <div class="events-grid">
                <% if (events != null && !events.isEmpty()) { 
                    for (Event e : events) {
                %>
                <div class="event-card glass">
                    <div class="event-header">
                        <span class="event-badge"><%= e.getCategory() %></span>
                        <div class="event-actions">
                            <form action="toggleBookmark" method="POST" style="display:inline;">
                                <input type="hidden" name="eventId" value="<%= e.getId() %>">
                                <input type="hidden" name="source" value="bookmarks">
                                <button type="submit" class="btn-icon active" title="Remove Bookmark">
                                    <i class="fas fa-bookmark"></i>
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
                        <form action="toggleBookmark" method="post" style="display:inline;">
                            <input type="hidden" name="eventId" value="<%= e.getId() %>">
                            <input type="hidden" name="source" value="bookmarks">
                            <button type="submit" class="btn-icon active" title="Remove Bookmark">
                                <i class="fas fa-bookmark"></i>
                            </button>
                        </form>
                        <a href="eventDetails?id=<%= e.getId() %>" class="btn btn-primary" style="flex:1; text-align:center;">
                            View Details <i class="fas fa-arrow-right"></i>
                        </a>
                    </div>
                </div>
                <%  }
                   } else { %>
                   <div style="grid-column: 1 / -1; text-align: center; padding: 4rem 1rem;">
                       <h3 style="color: var(--text-secondary);">You haven't saved any events yet.</h3>
                       <a href="dashboard" class="btn btn-primary" style="margin-top: 1rem;">Browse Events</a>
                   </div>
                <% } %>
            </div>
        </section>

    </main>

    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
