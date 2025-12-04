<%@ page import="src.Booking.model.Booking" %>
<%
    Booking booking = (Booking) request.getAttribute("booking");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Booking</title>
    <meta charset="UTF-8">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #eef2f3, #8e9eab);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .form-container {
            background-color: #fff;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            width: 400px;
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
            color: #555;
        }

        input[type="text"],
        input[type="number"],
        input[type="date"] {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border-radius: 6px;
            border: 1px solid #ccc;
            box-sizing: border-box;
        }

        input[type="submit"] {
            margin-top: 25px;
            width: 100%;
            background-color: #28a745;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        input[type="submit"]:hover {
            background-color: #218838;
        }

        .readonly-value {
            background-color: #f3f3f3;
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
            color: #666;
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Edit Booking</h2>
    <form action="AdminUpdateBookingServlet" method="post">
        <input type="hidden" name="bookingId" value="<%= booking.getBookingId() %>">

        <p>Passenger Email: <strong><%= booking.getPassengerEmail() %></strong></p>


<input type="number" name="scheduleId" value="<%= booking.getScheduleId() %>"
       style="color: white; background-color: #ffffff; border: 1px solid #ffffff; padding: 8px; border-radius: 5px;" readonly><br><br>
        Schedule ID: <input type="number" name="scheduleId" value="<%= booking.getScheduleId() %>" disabled><br><br>
        
        Seat Number: <input type="number" name="seatNumber" value="<%= booking.getSeatNumber() %>" required><br><br>
        
        Booking Date: <input type="date" name="bookingDate" value="<%= booking.getBookingDate() %>" required><br><br>

        <input type="submit" value="Update Booking">
    </form>
    </div>
</body>
</html>
