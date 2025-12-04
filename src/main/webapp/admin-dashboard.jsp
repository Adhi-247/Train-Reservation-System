<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    String admin = (String) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>

    <!-- Custom CSS -->
    <style>
        /* General Body Styling */
       /* General Body Styling */
body {
    margin: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(to right, #c6d8ff, #6ea8fe); /* Background Gradient */
    color: #fff;
    display: flex;
    flex-direction: column;
    min-height: 100vh; /* Full height of the viewport */
}

/* Navigation Bar */
.navigation {
    background-color: #003366;
    padding: 10px 0;
    text-align: center;
}

.navigation ul {
    list-style-type: none;
    margin: 0;
    padding: 0;
}

.navigation ul li {
    display: inline;
    margin-right: 20px;
}

.navigation ul li a {
    text-decoration: none;
    color: white;
    font-weight: bold;
    font-size: 1.1em;
}

.navigation ul li a.active {
    color: #FFD700;
}

/* Header Styling */
header {
    background-color: #007bff;
    color: white;
    padding: 20px;
    text-align: center;
}

/* Admin Dashboard Section Styling */
.dashboard-container {
    display: flex;
    justify-content: center;
    align-items: center;
    margin: 60px auto;
    flex-wrap: wrap;
    gap: 20px;
    flex-grow: 1; /* Allow the dashboard to take up remaining space */
}

.card {
    background: rgba(255, 255, 255, 0.8);
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    text-align: center;
    width: 250px;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
    cursor: pointer;
}

.card:hover {
    transform: scale(1.05);
    box-shadow: 0 15px 40px rgba(0, 0, 0, 0.2);
}

.card i {
    font-size: 3em;
    margin-bottom: 20px;
    color: #007bff;
}

.card a {
    text-decoration: none;
    color: #007bff;
    font-size: 16px;
    font-weight: bold;
    transition: color 0.3s ease;
}

.card a:hover {
    color: #0056b3;
}

/* Footer Styling */
footer {
    margin-top: 40px;
    padding: 15px;
    background: #003366;
    color: white;
    text-align: center;
    width: 100%;
    position: relative;
    bottom: 0;
}

    </style>
</head>
<%@ include file="header.jsp" %>

<body>
    <!-- Admin Dashboard Content -->
    <div class="dashboard-container">
        <div class="card">
            <i class="fas fa-train"></i>
            <a href="train-info-management.jsp">Train Management</a>
        </div>

        <div class="card">
            <i class="fas fa-calendar-alt"></i>
            <a href="schedule-management.jsp">Schedule Management</a>
        </div>

        <div class="card">
            <i class="fas fa-users"></i>
            <a href="AdminPassengerListServlet">Manage Passengers</a>
        </div>
		<div class="card">
		    <i class="fas fa-calendar-check"></i>
		    <a href="AdminBookingServlet">Booking Management</a>
		</div>

        <div class="card">
            <i class="fas fa-sign-out-alt"></i>
            <a href="LogoutServlet">Logout</a>
        </div>
    </div>

    <!-- Footer -->
    <footer>
        &copy; 2025 Train Reservation System – Admin Panel
    </footer>
</body>
</html>
