# EventHub (Event Aggregator) 🚀

EventHub is a robust, full-stack event management platform designed specifically for college students. It allows students to discover, bookmark, and register for various academic and career events (like Hackathons, Internships, Seminars, and Placement Drives). Administrators can easily create, manage, and track event registrations.

## 🌟 Key Features

### For Students
* **Modern UI & Dark Mode:** A sleek, glassmorphism-inspired UI that supports a dedicated Dark Mode switch.
* **Discover Events:** Browse and search for upcoming campus events, workshops, and placement drives.
* **Smart Dashboard:** Split views between "My Registered Events" and "Discover Events" so students never lose track of their commitments.
* **Professional Registration:** A detailed application form collecting branch, college, skills, phone, and resume links.
* **Bookmarking:** Save interesting events for later without immediately registering.

### For Administrators
* **Global Analytics:** Admin dashboard featuring top-level statistics (Total Events, Total Students, Total Registrations).
* **Rich Event Creation:** Add intricate event details including Location, Prize, Available Seats, Eligibility Criteria, and Mode (Online/Offline).
* **Registration Spying:** View exactly *who* applied for an event, displaying their branch, skills, and direct link to their Resume/Portfolio.
* **Full CRUD Support:** Create, read, update, and completely delete events from the platform.

---

## 🛠️ Technology Stack

* **Frontend:** HTML5, Vanilla CSS3 (Custom Properties, Glassmorphism, CSS Grid/Flexbox), JSP (JavaServer Pages), FontAwesome Icons.
* **Backend:** Java 21, Servlets (`javax.servlet` API for Tomcat 9 compatibility), JDBC.
* **Database:** MySQL.
* **Server:** Apache Tomcat 9.
* **IDE/Environment:** Apache NetBeans.

---

## ⚙️ Prerequisites

Before you begin, ensure you have the following installed on your local machine:
* [Java Development Kit (JDK) 21](https://www.oracle.com/java/technologies/downloads/)
* [Apache Tomcat 9.0](https://tomcat.apache.org/download-90.cgi)
* [MySQL Server](https://dev.mysql.com/downloads/mysql/)
* [Apache NetBeans](https://netbeans.apache.org/) (or your preferred Java IDE)
* MySQL JDBC Connector (should be placed in your `WEB-INF/lib` folder).

---

## 🚀 Installation & Setup

### 1. Database Setup
You need to set up the MySQL database before running the project. 

1. Open your MySQL client (e.g., MySQL Workbench or phpMyAdmin).
2. Locate the `database.sql` file provided in the root of the project.
3. Execute the **entire contents** of `database.sql`.
   * *This will create the `event_aggregator` database, all necessary tables (`users`, `events`, `bookmarks`, `registrations`), and automatically insert realistic dummy data so you can test the platform immediately.*

### 2. Configure Database Credentials
If your local MySQL uses a different username or password, update the `DBConnection.java` file:
```java
// Path: src/java/com/eventaggregator/dao/DBConnection.java

private static final String URL = "jdbc:mysql://localhost:3306/event_aggregator";
private static final String USER = "root";     // Change if your MySQL user is different
private static final String PASSWORD = "root"; // Change if your MySQL password is different
```

### 3. Build and Deploy
1. Open **Apache NetBeans**.
2. Go to `File > Open Project...` and select the `EventAggregator` folder.
3. Right-click the project in the Project Explorer and select **Clean and Build**.
4. Right-click the project and select **Run**.
5. The application will deploy to Tomcat and automatically open in your browser at `http://localhost:8080/EventAggregator/` (or similar).

---

## 🔐 Default Demo Accounts

The `database.sql` script creates several accounts for you to test with immediately:

**Admin Account**
* **Email:** `admin@eventhub.com`
* **Password:** `admin123`

**Student Account**
* **Email:** `student1@gmail.com`
* **Password:** `password123`

*(Note: There are over 8 student accounts created, e.g., `student2@gmail.com`, `student3@gmail.com` etc. all using `password123`).*

---

## 📂 Project Structure Overview

```text
EventAggregator/
├── web/                           # All Frontend JSP & Static Assets
│   ├── css/style.css              # Global styling, theme tokens, and animations
│   ├── js/script.js               # Dark mode toggles and client-side logic
│   ├── index.jsp                  # Scrolling Landing Page
│   ├── dashboard.jsp              # Student Portal
│   ├── admin-dashboard.jsp        # Admin Portal & Analytics
│   ├── event-details.jsp          # Rich UI for viewing single event metadata
│   └── student-register-event.jsp # Registration form
├── src/java/com/eventaggregator/
│   ├── controller/                # Servlets handling HTTP requests (MVC Controllers)
│   ├── dao/                       # Data Access Objects (JDBC MySQL Queries)
│   └── model/                     # Java Bean Classes (User, Event, Registration)
└── database.sql                   # MySQL Schema and Dummy Data
```

---

*Developed with ❤️ as a modern, high-performance Java Web Application.*
