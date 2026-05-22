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
    <title>Dashboard - Event Aggregator</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <nav>
        <a href="dashboard" class="nav-brand">EventAggregator</a>
        
        <div class="nav-links">
            <span class="user-greeting">Hello, <%= loggedInUser.getName() %>!</span>
            <a href="dashboard" class="active">Upcoming</a>
            <a href="bookmarks" class="btn btn-outline" style="padding: 0.5rem 1rem;"><i class="fas fa-bookmark"></i></a>
            <button id="theme-toggle" class="theme-toggle">
                <i class="fas fa-moon"></i>
            </button>
            <a href="logout" class="btn btn-outline" style="padding: 0.5rem 1rem;"><i class="fas fa-sign-out-alt"></i></a>
        </div>
    </nav>

    <main class="container">
        
        <div class="search-container">
            <input type="text" id="searchInput" class="search-input" placeholder="Search events by title or category..." onkeyup="filterEvents()">
        </div>

        <section class="events-list">
            <div style="display:flex; justify-content: space-between; align-items:center; margin-bottom: 2rem;">
                <h2>Upcoming Opportunities</h2>
            </div>
            
            <div class="events-grid" id="eventsContainer">
                <% if (events != null && !events.isEmpty()) { 
                    for (Event e : events) {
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
                        <form action="toggleBookmark" method="post" style="display:inline;">
                            <input type="hidden" name="eventId" value="<%= e.getId() %>">
                            <input type="hidden" name="source" value="dashboard">
                            <button type="submit" class="btn-icon <%= e.isBookmarked() ? "active" : "" %>" title="<%= e.isBookmarked() ? "Remove Bookmark" : "Save Event" %>">
                                <i class="<%= e.isBookmarked() ? "fas" : "far" %> fa-bookmark"></i>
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
                       <h3 style="color: var(--text-secondary);">No events found right now. Check back later!</h3>
                   </div>
                <% } %>
            </div>
        </section>

    </main>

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
