<%@ page import="java.util.List" %>
<%@ page import="src.Booking.dao.BookingDAO" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<%
    // Ensure that the user is logged in
    String email = session.getAttribute("email") != null ? session.getAttribute("email").toString() : null;
    if (email == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Get user bookings from the database
    BookingDAO dao = new BookingDAO();
    List<String[]> bookings = dao.getUserBookings(email);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Welcome - Train Reservation System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <%@ include file="header.jsp" %>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url('images/b2.jpg') no-repeat center center fixed;
            background-size: cover;
            color: #ffffff;
            scroll-behavior: smooth;
        }

        /* Welcome Section */
        .welcome-section {
            background-color: transparent;
            padding: 60px 20px;
            text-align: center;
            max-width: 800px;
            margin: 100px auto;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
        }

        .welcome-section h2 {
            color: #003366;
            margin-bottom: 20px;
        }

        .booking-card-wrapper {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            gap: 20px;
            margin-top: 30px;
        }

        .booking-card {
    		background-color: rgba(255, 255, 255, 0.7);  /* Transparent white background */
    		color: #003366;
    		border-radius: 10px;
    		padding: 20px;
    		box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
    		width: 30%;
    		transition: transform 0.3s ease, box-shadow 0.3s ease;
}
        

        .booking-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 8px 15px rgba(0, 0, 0, 0.2);
        }

        .booking-card h3 {
            font-size: 1.2em;
            margin-bottom: 10px;
        }

        .booking-card p {
            font-size: 1.1em;
            margin: 5px 0;
        }

        .booking-card .booking-info {
            margin-top: 10px;
            padding-top: 10px;
            border-top: 1px solid #ddd;
        }

        footer {
            background-color: #003366;
            color: white;
            text-align: center;
            padding: 10px 0;
            margin-top: 60px;
        }

    </style>
</head>

<body>

    <!-- Navigation -->

    <!-- Welcome Section -->
    <div class="welcome-section">
        <h2>Welcome Passenger, <%= email %>!</h2>
        <p>Choose an action below to manage your train bookings and profile:</p>


        <!-- Displaying Bookings -->
        <h3>Your Upcoming Bookings</h3>
        <div class="booking-card-wrapper">
            <% if (bookings != null && !bookings.isEmpty()) { 
                for (String[] b : bookings) { 
            %>
            <div class="booking-card">
                <h3>Booking ID: <%= b[0] %></h3>
                <p><strong>Seat No:</strong> <%= b[2] %></p>
                <p><strong>From:</strong> <%= b[3] %></p>
                <p><strong>To:</strong> <%= b[4] %></p>
                <p><strong>Departure:</strong> <%= b[5] %></p>
                <div class="booking-info">
                </div>
            </div>
            <% } } else { %>
            <div class="booking-card" style="width: 100%; text-align: center;">
                <p>No bookings found.</p>
            </div>
            <% } %>
        </div>
    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; 2025 Train Reservation System</p>
    </footer>

</body>
</html>
