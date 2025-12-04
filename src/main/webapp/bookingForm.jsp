<%@ page import="java.util.*, src.Schedule_management.dao.ScheduleDAO, src.Schedule_management.model.Schedule" %>
<%@ page import="src.Booking.dao.BookingDAO" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<%
    // Retrieve all available schedules
    ScheduleDAO scheduleDAO = new ScheduleDAO();
    List<Schedule> schedules = scheduleDAO.getAllSchedules();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Train Ticket</title>

    <script>
        // AJAX function to fetch available seats based on selected schedule
        function fetchAvailableSeats() {
            var scheduleId = document.getElementById("scheduleId").value;
            var seatSelect = document.getElementById("seatNumber");

            // Clear the current seat numbers
            seatSelect.innerHTML = '<option value="">--Select Seat--</option>';

            if (scheduleId) {
                // Send an AJAX request to the GetAvailableSeatsServlet
                var xhr = new XMLHttpRequest();
                xhr.open('GET', 'GetAvailableSeatsServlet?scheduleId=' + scheduleId, true);
                xhr.onload = function() {
                    if (xhr.status === 200) {
                        var availableSeats = JSON.parse(xhr.responseText);

                        // Populate the seat select dropdown with available seats
                        availableSeats.forEach(function(seat) {
                            var option = document.createElement("option");
                            option.value = seat;
                            option.textContent = seat;
                            seatSelect.appendChild(option);
                        });
                    }
                };
                xhr.send();
            }
        }
    </script>
</head>
<body>
    <h2>Book Your Train Ticket</h2>
    <form action="BookTicketServlet" method="post" onsubmit="return validateForm()">
        <label for="scheduleId">Select Train Schedule:</label>
        <select name="scheduleId" id="scheduleId" required onchange="fetchAvailableSeats()">
            <option value="">--Select Schedule--</option>
            <% for (Schedule schedule : schedules) { %>
                <option value="<%= schedule.getScheduleId() %>">
                    <%= schedule.getTrainId() %> - <%= schedule.getRouteFrom() %> to <%= schedule.getRouteTo() %>
                </option>
            <% } %>
        </select>
        <br>

        <label for="seatNumber">Select Seat Number:</label>
        <select name="seatNumber" id="seatNumber" required>
            <option value="">--Select Seat--</option>
            <!-- Available seats will be populated dynamically here -->
        </select>
        <br>

        <label for="passengerEmail">Your Email:</label>
        <input type="email" name="passengerEmail" required>
        <br>

        <input type="submit" value="Book Ticket">
    </form>
</body>
</html>
