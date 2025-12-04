<%@ page import="java.util.List, src.Schedule_management.model.Schedule" %>
<%@ page import="src.Booking.dao.BookingDAO" %>
<%@ page import="src.Booking.model.Booking" %>
<%@ page import="java.util.Date" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Select Seat</title>
    
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url('images/b2.jpg') no-repeat center center fixed;
            background-size: cover;
            color: #ffffff;
            scroll-behavior: smooth;
        }

        .container {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background: rgba(0, 0, 0, 0.5); /* Semi-transparent background */
        }

        .seat-form {
            background-color: rgba(255, 255, 255, 0.8); /* White with transparency */
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.3);
            max-width: 500px;
            width: 100%;
            text-align: center;
        }

        .seat-form h1 {
            color: #003366;
            font-size: 2em;
            margin-bottom: 20px;
        }
        .seat-form label {
            color: #000000;
            font-size: 1em;
            
        }

        .seat-form select {
            padding: 15px;
            font-size: 1.1em;
            width: 100%;
            border-radius: 5px;
            border: 1px solid #ccc;
            margin-bottom: 20px;
        }

        .seat-form input[type="submit"] {
            padding: 15px;
            font-size: 1.1em;
            width: 100%;
            border-radius: 5px;
            border: none;
            background-color: #003366;
            color: white;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .seat-form input[type="submit"]:hover {
            background-color: #0056b3; /* Change on hover */
        }

        footer {
            background-color: #003366;
            color: white;
            text-align: center;
            padding: 10px 0;
            position: fixed;
            bottom: 0;
            width: 100%;
        }
    </style>
</head>
    <%@ include file="header.jsp" %>

<body>

    <div class="container">
        <div class="seat-form">
            <h1>Available Seats </h1>

            <form action="ShowAvailableSeatsServlet" method="get">
                <label for="seatNumber">Select Seat:</label>
                <select id="seatNumber" name="seatNumber" required>
                    <% 
                        List<Integer> availableSeats = (List<Integer>) request.getAttribute("availableSeats");
                        for (Integer seat : availableSeats) {
                    %>
                        <option value="<%= seat %>"><%= seat %></option>
                    <% } %>
                </select>

                <input type="hidden" name="scheduleId" value="<%= ((Schedule) request.getAttribute("schedule")).getScheduleId() %>">

                <br>
                <input type="submit" value="Book Seat">
            </form>
        </div>
    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; 2025 Train Reservation System</p>
    </footer>

</body>
</html>
