<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EventHub - Never Miss an Opportunity</title>
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <nav>
        <a href="index.jsp" class="nav-brand">EventHub</a>
        <div class="nav-links">
            <a href="#features">Features</a>
            <a href="login.jsp">Student Login</a>
            <a href="login.jsp" style="color: var(--primary-color);">Admin Login</a>
            <a href="register.jsp" class="btn btn-primary">Sign Up Free</a>
            <button id="theme-toggle" class="theme-toggle">
                <i class="fas fa-moon"></i>
            </button>
        </div>
    </nav>

    <main>
        <!-- Hero Section -->
        <section class="container hero" style="min-height: 80vh;">
            <h1>Elevate Your College <br>Experience</h1>
            <p>
                The ultimate platform for college students to discover, register, and track academic and career events. Join thousands of students attending hackathons, internships, seminars, and coding competitions.
            </p>
            <div style="display: flex; gap: 1rem; margin-top: 1rem;">
                <a href="register.jsp" class="btn btn-primary" style="font-size: 1.1rem; padding: 1.2rem 2.5rem; border-radius: 50px;">
                    <i class="fas fa-rocket"></i> Explore Events Now
                </a>
                <a href="#features" class="btn btn-outline" style="font-size: 1.1rem; padding: 1.2rem 2.5rem; border-radius: 50px;">
                    <i class="fas fa-info-circle"></i> Learn More
                </a>
            </div>
        </section>

        <!-- Stats Banner -->
        <section class="stats-banner">
            <div class="container stats-container">
                <div class="stat-item">
                    <h2>500+</h2>
                    <p>Active Events</p>
                </div>
                <div class="stat-item">
                    <h2>10k+</h2>
                    <p>Registered Students</p>
                </div>
                <div class="stat-item">
                    <h2>50+</h2>
                    <p>Partner Colleges</p>
                </div>
            </div>
        </section>

        <!-- Features / Why Choose Us -->
        <section id="features" class="container features-section">
            <h2 class="section-title">Why Choose EventHub?</h2>
            <div class="features-grid">
                <div class="feature-card glass">
                    <div class="feature-icon"><i class="fas fa-search"></i></div>
                    <h3>Discover Opportunities</h3>
                    <p style="color: var(--text-secondary); margin-top: 1rem; line-height: 1.6;">Easily search and filter through hundreds of college events tailored to your major and interests.</p>
                </div>
                <div class="feature-card glass">
                    <div class="feature-icon"><i class="fas fa-calendar-check"></i></div>
                    <h3>Seamless Registration</h3>
                    <p style="color: var(--text-secondary); margin-top: 1rem; line-height: 1.6;">Apply to events with a single click and track your registration status in real-time from your dashboard.</p>
                </div>
                <div class="feature-card glass">
                    <div class="feature-icon"><i class="fas fa-bookmark"></i></div>
                    <h3>Save for Later</h3>
                    <p style="color: var(--text-secondary); margin-top: 1rem; line-height: 1.6;">Not ready to register? Bookmark events to your personal list and get reminded before the deadline.</p>
                </div>
            </div>
        </section>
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
                <a href="login.jsp">Student Login</a>
                <a href="login.jsp">Admin Portal</a>
                <a href="register.jsp">Create Account</a>
            </div>
            <div class="footer-col">
                <h3>Legal</h3>
                <a href="#">Privacy Policy</a>
                <a href="#">Terms of Service</a>
                <a href="#">Cookie Policy</a>
            </div>
            <div class="footer-col">
                <h3>Connect With Us</h3>
                <div style="display: flex; gap: 1rem; margin-top: 1rem; font-size: 1.5rem;">
                    <a href="#"><i class="fab fa-twitter"></i></a>
                    <a href="#"><i class="fab fa-linkedin"></i></a>
                    <a href="#"><i class="fab fa-github"></i></a>
                </div>
            </div>
        </div>
        <div class="footer-bottom">
            &copy; 2026 EventHub Platform. All rights reserved.
        </div>
    </footer>

    <!-- Custom JS -->
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
