<%@ page import="src.Booking.model.Booking" %>
<%
    Booking booking = (Booking) request.getAttribute("booking");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Booking</title>
</head>
<body>
    <h2>Edit Booking</h2>
    <form action="UpdateBookingServlet" method="post">
        <input type="hidden" name="bookingId" value="<%= booking.getBookingId() %>">

        Passenger Email: <strong><%= booking.getPassengerEmail() %></strong><br><br>

        Schedule ID: <input type="number" name="scheduleId" value="<%= booking.getScheduleId() %>" required><br><br>
        Seat Number: <input type="number" name="seatNumber" value="<%= booking.getSeatNumber() %>" required><br><br>
        Booking Date: <input type="date" name="bookingDate" value="<%= booking.getBookingDate() %>" required><br><br>

        <input type="submit" value="Update Booking">
    </form>
</body>
</html>
