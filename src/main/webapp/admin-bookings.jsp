<%@ page import="java.util.List" %>
<%@ page import="src.Booking.model.Booking" %>

<%
    List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Booking Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #f8f9fa, #e0eafc);
            margin: 0;
            padding: 40px 20px;
        }

        h2 {
            text-align: center;
            color: #003366;
            font-size: 2em;
            margin-bottom: 30px;
        }

        .top-bar {
            max-width: 1100px;
            margin: auto;
            margin-bottom: 30px;
        }

        .top-bar form {
            display: flex;
            justify-content: flex-start;
        }

        .top-bar input[type="submit"] {
            background-color: #343a40;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .top-bar input[type="submit"]:hover {
            background-color: #23272b;
        }

        table {
            width: 95%;
            margin: auto;
            border-collapse: collapse;
            background-color: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
        }

        th {
            background-color: #003366;
            color: white;
            padding: 16px;
            font-size: 1em;
        }

        td {
            padding: 14px;
            text-align: center;
            font-size: 0.95em;
        }

        tr:nth-child(even) {
            background-color: #f2f8ff;
        }

        tr:hover {
            background-color: #e6f0ff;
        }

        .action-btn {
            padding: 6px 12px;
            font-size: 0.9em;
            font-weight: bold;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            margin: 0 5px;
            transition: transform 0.2s;
        }

        .action-btn:hover {
            transform: scale(1.05);
        }

        .cancel-btn {
            background-color: #dc3545;
        }

        .edit-btn {
            background-color: #fd7e14;
        }

        .action-form {
            display: inline-block;
        }
    </style>
</head>

<body>

<div class="top-bar">
    <form action="admin-dashboard.jsp" method="get">
        <input type="submit" value=" Back to Admin Dashboard">
    </form>
</div>

<h2>Admin - All Bookings</h2>

<table>
    <tr>
        <th>Passenger Email</th>
        <th>Schedule ID</th>
        <th>Seat Number</th>
        <th>Booking Date</th>
        <th>Action</th>
    </tr>

    <%
        if (bookings != null && !bookings.isEmpty()) {
            for (Booking b : bookings) {
    %>
    <tr>
        <td><%= b.getPassengerEmail() %></td>
        <td><%= b.getScheduleId() %></td>
        <td><%= b.getSeatNumber() %></td>
        <td><%= b.getBookingDate() %></td>
        <td>
            <form action="AdminCancelBookingServlet" method="post" class="action-form"
                  onsubmit="return confirm('Are you sure you want to cancel this booking?');">
                <input type="hidden" name="bookingId" value="<%= b.getBookingId() %>">
                <button type="submit" class="action-btn cancel-btn">
                    <i class="fas fa-times-circle"></i> Cancel
                </button>
            </form>
            <form action="AdminEditBookingServlet" method="get" class="action-form">
                <input type="hidden" name="bookingId" value="<%= b.getBookingId() %>">
                <button type="submit" class="action-btn edit-btn">
                    <i class="fas fa-edit"></i> Edit
                </button>
            </form>
        </td>
    </tr>
    <%
            }
        } else {
    %>
    <tr>
        <td colspan="5">No bookings found.</td>
    </tr>
    <% } %>
</table>

</body>
</html>
