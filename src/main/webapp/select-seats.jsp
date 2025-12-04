<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>

<%
    List<Integer> availableSeats = (List<Integer>) request.getAttribute("availableSeats");
    int scheduleId = (int) request.getAttribute("scheduleId");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Select Seat</title>
</head>
<body>
    <h2>Select Your Seat</h2>

    <form action="ConfirmBookingServlet" method="post">
        <label for="seatNumber">Select Seat:</label>
        <select name="seatNumber" required>
            <% for (Integer seat : availableSeats) { %>
                <option value="<%= seat %>"><%= seat %></option>
            <% } %>
        </select>
        <input type="hidden" name="scheduleId" value="<%= scheduleId %>">
        <input type="submit" value="Book Seat">
    </form>
</body>
</html>
