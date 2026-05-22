<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.eventaggregator.model.User, com.eventaggregator.model.Event" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"student".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    Event event = (Event) request.getAttribute("event");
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
    <title><%= event.getTitle() %> - EventHub</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .event-hero {
            background: var(--card-bg);
            backdrop-filter: var(--glass-blur);
            border: 1px solid var(--border-color);
            border-radius: var(--card-border-radius);
            padding: 3rem;
            margin-bottom: 2rem;
            box-shadow: var(--shadow-soft);
            position: relative;
            overflow: hidden;
        }
        .event-hero::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0;
            height: 8px;
            background: var(--accent-gradient);
        }
        .event-hero-title {
            font-size: 2.5rem;
            font-weight: 800;
            margin-bottom: 1rem;
            line-height: 1.2;
        }
        .event-meta-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem;
            margin: 2.5rem 0;
        }
        .meta-item {
            display: flex;
            align-items: flex-start;
            gap: 1rem;
        }
        .meta-icon {
            font-size: 1.5rem;
            color: var(--primary-color);
            background: rgba(99, 102, 241, 0.1);
            width: 50px; height: 50px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 12px;
        }
        .meta-text h4 {
            font-size: 0.85rem;
            color: var(--text-secondary);
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 0.3rem;
        }
        .meta-text p {
            font-weight: 600;
            color: var(--text-primary);
            font-size: 1.05rem;
        }
        .event-desc-section {
            background: var(--card-bg);
            backdrop-filter: var(--glass-blur);
            border: 1px solid var(--border-color);
            border-radius: var(--card-border-radius);
            padding: 2.5rem;
            margin-bottom: 3rem;
            line-height: 1.7;
        }
        .event-desc-section h3 {
            font-size: 1.5rem;
            margin-bottom: 1rem;
            color: var(--primary-color);
        }
        .action-bar {
            display: flex;
            gap: 1rem;
            margin-top: 2rem;
        }
    </style>
</head>
<body>
    <nav>
        <a href="dashboard" class="nav-brand">EventHub</a>
        <div class="nav-links">
            <a href="dashboard">Dashboard</a>
            <a href="bookmarks">My Bookmarks</a>
            <button class="theme-toggle" id="theme-toggle"><i class="fas fa-moon"></i></button>
            <a href="logout" class="btn btn-outline" style="padding: 0.5rem 1.2rem;">Logout</a>
        </div>
    </nav>

    <div class="container" style="max-width: 900px;">
        <a href="dashboard" style="color: var(--primary-color); text-decoration: none; margin-bottom: 1.5rem; display: inline-block; font-weight: 600;">
            <i class="fas fa-arrow-left"></i> Back to Events
        </a>

        <div class="event-hero">
            <span class="event-badge" style="margin-bottom: 1rem; display: inline-block;"><%= event.getCategory() %></span>
            <h1 class="event-hero-title"><%= event.getTitle() %></h1>
            
            <div class="event-meta-grid">
                <div class="meta-item">
                    <div class="meta-icon"><i class="fas fa-calendar-alt"></i></div>
                    <div class="meta-text">
                        <h4>Date & Time</h4>
                        <p><%= event.getDate() %> <%= event.getTime() != null ? event.getTime() : "" %></p>
                    </div>
                </div>
                <div class="meta-item">
                    <div class="meta-icon"><i class="fas fa-map-marker-alt"></i></div>
                    <div class="meta-text">
                        <h4>Location / Venue</h4>
                        <p><%= event.getLocation() != null && !event.getLocation().isEmpty() ? event.getLocation() : "TBA" %></p>
                    </div>
                </div>
                <div class="meta-item">
                    <div class="meta-icon"><i class="fas fa-users"></i></div>
                    <div class="meta-text">
                        <h4>Available Seats</h4>
                        <p><%= event.getSeats() > 0 ? event.getSeats() : "Unlimited" %></p>
                    </div>
                </div>
                <div class="meta-item">
                    <div class="meta-icon"><i class="fas fa-trophy"></i></div>
                    <div class="meta-text">
                        <h4>Prize / Benefits</h4>
                        <p><%= event.getPrize() != null && !event.getPrize().isEmpty() ? event.getPrize() : "Certificate of Participation" %></p>
                    </div>
                </div>
                <div class="meta-item">
                    <div class="meta-icon"><i class="fas fa-laptop-house"></i></div>
                    <div class="meta-text">
                        <h4>Event Mode</h4>
                        <p><%= event.getMode() != null && !event.getMode().isEmpty() ? event.getMode() : "Hybrid" %></p>
                    </div>
                </div>
                <div class="meta-item">
                    <div class="meta-icon"><i class="fas fa-clock"></i></div>
                    <div class="meta-text">
                        <h4>Last Date to Register</h4>
                        <p><%= event.getLastDate() != null ? event.getLastDate() : "Rolling" %></p>
                    </div>
                </div>
            </div>
            
            <div class="action-bar">
                <a href="student-register-event.jsp?id=<%= event.getId() %>" class="btn btn-primary" style="font-size: 1.1rem; padding: 1rem 2rem;">
                    <i class="fas fa-ticket-alt"></i> Apply for Registration
                </a>
                <!-- Existing quick toggle for bookmarks (assuming this redirects back to dashboard, we can update it later if desired, for now we leave as is) -->
                <form action="toggleBookmark" method="post" style="display:inline;">
                    <input type="hidden" name="eventId" value="<%= event.getId() %>">
                    <button type="submit" class="btn btn-outline" style="font-size: 1.1rem; padding: 1rem 2rem;">
                        <i class="far fa-bookmark"></i> Bookmark
                    </button>
                </form>
            </div>
        </div>

        <div class="event-desc-section">
            <h3>About the Event</h3>
            <p style="white-space: pre-wrap;"><%= event.getDescription() %></p>
            
            <% if(event.getEligibility() != null && !event.getEligibility().isEmpty()) { %>
                <h3 style="margin-top: 2rem;">Eligibility Criteria</h3>
                <p><%= event.getEligibility() %></p>
            <% } %>
        </div>
    </div>
    
    <script src="js/script.js"></script>
</body>
</html>
