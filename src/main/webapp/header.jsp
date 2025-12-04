<%@ page import="jakarta.servlet.http.HttpSession" %>
<%
    HttpSession currentSession = request.getSession(false);
    String loggedInEmail = (currentSession != null) ? (String) currentSession.getAttribute("email") : null;
    String username = null;
    boolean isAdmin = false;

    if (loggedInEmail != null) {
        if (loggedInEmail.equalsIgnoreCase("admin@gmail.com")) {
            isAdmin = true;
            username = "Admin";
        } else if (loggedInEmail.contains("@")) {
            username = loggedInEmail.substring(0, loggedInEmail.indexOf("@"));
        }
    }
%>

<style>
    .username-box {
        background-color: #FFD700;
        color: #003366;
        padding: 8px 16px;
        border-radius: 10px;
        margin-left: 20px;
        font-weight: bold;
        text-decoration: none;
        transition: transform 0.3s ease, background-color 0.3s ease;
    }

    .username-box:hover {
        transform: scale(1.05);
        background-color: #ffc107;
    }

    .logout-btn {
        background-color: #d9534f;
        color: white;
        padding: 8px 16px;
        text-decoration: none;
        margin-left: 20px;
        border-radius: 10px;
        font-weight: bold;
        transition: background-color 0.3s ease;
    }

    .logout-btn:hover {
        background-color: #c9302c;
    }

    header {
        background-color: #003366;
        padding: 25px 30px;
        color: white;
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
    }

    header h2 {
        margin: 0;
    }

    header nav {
        display: flex;
        align-items: center;
        flex-wrap: wrap;
    }

    header nav a {
        color: white;
        margin-right: 20px;
        text-decoration: none;
        font-weight: bold;
    }

    header nav a:hover {
        text-decoration: underline;
    }
</style>

<header>
    <h2>Train Reservation</h2>
    <nav>
        <% if (username == null) { %>
            <!-- Guest User -->
            <a href="index.jsp">Home</a>
            <a href="selectSchedule.jsp">Book a Train</a>
            <a href="#contact">Contact</a>
            <a href="login.jsp">Login</a>
        <% } else if (isAdmin) { %>
            <!-- Admin User -->
            <a href="adminDashboard.jsp">Admin Dashboard</a>
            <a href="AdminBookingServlet">Manage Bookings</a>
            <a href="#contact">Contact</a>
            <a href="ViewProfileServlet" class="username-box">Hi, Admin!</a>
            <a href="LogoutServlet" class="logout-btn">Logout</a>
        <% } else { %>
            <!-- Regular Logged-in User -->
            <a href="welcome.jsp">Home</a>
            <a href="view-bookings.jsp">My Bookings</a>
            <a href="selectSchedule.jsp">Book a Train</a>
            <a href="#contact">Contact</a>
            <a href="ViewProfileServlet" class="username-box">Hi, <%= username %>!</a>
            <a href="LogoutServlet" class="logout-btn">Logout</a>
        <% } %>
    </nav>
</header>
