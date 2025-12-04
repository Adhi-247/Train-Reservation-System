<%@ page import="java.util.*, src.Schedule_management.dao.ScheduleDAO, src.Schedule_management.model.Schedule" %>
<%@ page import="src.Booking.dao.BookingDAO" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<%
    // Retrieve all available schedules
    ScheduleDAO scheduleDAO = new ScheduleDAO();
    List<Schedule> schedules = scheduleDAO.getAllSchedules();

    // Ensure that the user is logged in
    String email = session.getAttribute("email") != null ? session.getAttribute("email").toString() : null;
    if (email == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Select Train Schedule - Train Reservation System</title>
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

        footer {
            background-color: #003366;
            color: white;
            text-align: center;
            padding: 10px 0;
            margin-top: 146px;
        }

        /* Style for the select schedule form */
        .schedule-form {
            background-color: rgba(255, 255, 255, 0.4);
            padding: 20px;
            border-radius: 10px;
            margin-top: 60px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            max-width: 600px;
            margin: 100px auto;
            text-align: center;
        }

        .schedule-form select, .schedule-form input[type="submit"] {
            padding: 15px;
            font-size: 1em;
            margin-top: 20px;
            width: 100%;
            border-radius: 5px;
            border: 1px solid #ccc;
        }
    </style>
</head>

<body>

    <!-- Schedule Selection Form -->
    <div class="schedule-form">
        <h1>Select Train Schedule</h1>
        <form action="showAvailableSeats" method="post">
            <label for="scheduleId">Choose Schedule:</label>
            <select id="scheduleId" name="scheduleId" required>
                <% for (Schedule schedule : schedules) { %>
                    <option value="<%= schedule.getScheduleId() %>">
                        <%= schedule.getRouteFrom() + " to " + schedule.getRouteTo() %>
                    </option>
                <% } %>
            </select>
            <br><br>
            <input type="submit" value="View Available Seats">
        </form>
    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; 2025 Train Reservation System</p>
    </footer>

</body>
</html>
