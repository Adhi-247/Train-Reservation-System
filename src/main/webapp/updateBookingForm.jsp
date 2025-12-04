<%@ page import="java.util.List" %>
<%@ page import="src.Schedule_management.dao.ScheduleDAO" %>
<%@ page import="src.Schedule_management.model.Schedule" %>
<%@ page import="src.Booking.dao.BookingDAO" %>

<%
    String[] bookingDetails = (String[]) request.getAttribute("bookingDetails");
    String currentSeat = bookingDetails[2]; // The current seat number
    String bookingId = bookingDetails[0]; // The booking ID

    // Fetch available seats for the selected schedule (train)
    int scheduleId = Integer.parseInt(bookingDetails[1]); // Train ID from booking details
    ScheduleDAO scheduleDAO = new ScheduleDAO();
    List<Integer> availableSeats = scheduleDAO.getAvailableSeats(scheduleId);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Booking</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f5f5;
        }

        .container {
            width: 80%;
            margin: 50px auto;
            background-color: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
        }

        label {
            font-size: 1.1em;
            margin-bottom: 5px;
            display: block;
        }

        select, input[type="submit"] {
            padding: 10px;
            font-size: 1em;
            margin-top: 10px;
            width: 100%;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        input[type="submit"] {
            background-color: #4CAF50;
            color: white;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background-color: #45a049;
        }

        .back-btn {
            background-color: #f0ad4e;
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 5px;
            margin-top: 10px;
            display: inline-block;
        }

        .back-btn:hover {
            background-color: #ec971f;
        }
    </style>
</head>
<body>

    <div class="container">
        <h2>Update Booking for Booking ID: <%= bookingId %></h2>
       <form action="UpdateBookingServlet" method="post">
    <input type="hidden" name="bookingId" value="<%= bookingId %>" />
    <input type="submit" value="Update Seat" />


            <label for="newSeatNumber">Select New Seat:</label>
            <select id="newSeatNumber" name="newSeatNumber" required>
                <% for (Integer seat : availableSeats) { %>
                    <option value="<%= seat %>"><%= seat %></option>
                <% } %>
            </select>

            <input type="hidden" name="bookingId" value="<%= bookingId %>" />

            <input type="submit" value="Update Seat" />
        </form>

        <a href="view-bookings.jsp" class="back-btn">Back to My Bookings</a>
    </div>

</body>
</html>
