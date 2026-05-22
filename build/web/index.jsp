<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Event Aggregator - Never Miss an Opportunity</title>
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <nav>
        <a href="index.jsp" class="nav-brand">EventAggregator</a>
        <div class="nav-links">
            <a href="login.jsp">Login</a>
            <a href="register.jsp" class="btn btn-primary">Sign Up</a>
            <button id="theme-toggle" class="theme-toggle">
                <i class="fas fa-moon"></i>
            </button>
        </div>
    </nav>

    <main class="container hero">
        <h1>Never Miss an Opportunity!</h1>
        <p>
            The ultimate platform for college students to discover, manage, and track academic and career events like hackathons, internships, seminars, and coding competitions.
        </p>
        <div style="display: flex; gap: 1rem; margin-top: 2rem;">
            <a href="register.jsp" class="btn btn-primary" style="font-size: 1.1rem; padding: 1rem 2.5rem; border-radius: 50px;">
                <i class="fas fa-rocket"></i> Get Started Free
            </a>
            <a href="login.jsp" class="btn btn-outline" style="font-size: 1.1rem; padding: 1rem 2.5rem; border-radius: 50px;">
                <i class="fas fa-lock"></i> Login to Dashboard
            </a>
        </div>
    </main>

    <!-- Custom JS -->
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
