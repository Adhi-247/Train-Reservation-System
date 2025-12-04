<%@ page import="src.Schedule_management.model.Schedule" %>
<%
    Schedule schedule = (Schedule) request.getAttribute("schedule");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Schedule</title>
    <style>
        body { font-family: Arial; background-color: #f8f8f8; padding: 20px; }
        form { background: white; padding: 20px; width: 50%; margin: auto; border-radius: 10px; }
        input[type="text"], input[type="time"] {
            width: 100%; padding: 10px; margin-bottom: 10px; border-radius: 5px; border: 1px solid #ccc;
        }
        input[type="submit"] {
            background-color: #28a745; color: white; padding: 10px 20px; border: none; border-radius: 5px;
        }
    </style>
</head>
<body>
    <h2>Edit Schedule</h2>
    <form action="EditScheduleServlet" method="post">
    <input type="hidden" name="scheduleId" value="<%= schedule.getScheduleId() %>">

    <label for="trainId">Train ID</label>
    <select name="trainId" id="trainId" required>
        <option value="<%= schedule.getTrainId() %>"><%= schedule.getTrainId() %></option>
        <!-- Add other options if needed -->
    </select>

    <label for="routeFrom">From</label>
    <input type="text" name="routeFrom" id="routeFrom" value="<%= schedule.getRouteFrom() %>" required>

    <label for="routeTo">To</label>
    <input type="text" name="routeTo" id="routeTo" value="<%= schedule.getRouteTo() %>" required>

    <label for="departureTime">Departure</label>
    <input type="time" name="departureTime" id="departureTime" value="<%= schedule.getDepartureTime() %>" required>

    <label for="arrivalTime">Arrival</label>
    <input type="time" name="arrivalTime" id="arrivalTime" value="<%= schedule.getArrivalTime() %>" required>

    <!-- Frequency -->
    <label for="frequency">Frequency</label>
    <input type="text" name="frequency" id="frequency" value="<%= schedule.getFrequency() %>" required>

    <!-- Available Seats -->
    <label for="availableSeats">Available Seats</label>
    <input type="number" name="availableSeats" id="availableSeats" value="<%= schedule.getAvailableSeats() %>" required>

    <input type="submit" value="Update Schedule">
</form>


</body>
</html>
