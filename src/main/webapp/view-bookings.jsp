<%@ page import="java.util.List" %>
<%@ page import="src.Booking.dao.BookingDAO" %>
<%
    // Check if the email session attribute is available
    String email = (String) session.getAttribute("email");
    if (email == null) {
        // Redirect to login page if email is not found in the session
        response.sendRedirect("login.jsp");
        return;  // Prevent further execution of the JSP
    }
    
    // If email exists, proceed to fetch the bookings
    BookingDAO dao = new BookingDAO();
    List<String[]> bookings = dao.getUserBookings(email);  // Get the user's bookings
%>
<!DOCTYPE html>
<html>
<head>
    <title>My Bookings</title>

    <style>
        body {
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f5f5;
        }

        /* Header styling */
        header {
            background-color: #003366;
            padding: 15px 30px;
            color: white;
            text-align: center;
        }

        header h1 {
            margin: 0;
        }

        /* Table styling */
        table {
            width: 100%;
            margin-top: 20px;
            border-collapse: collapse;
        }

        th, td {
            padding: 12px;
            text-align: center;
            border: 1px solid #ddd;
        }

        th {
            background-color: #4CAF50;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        tr:hover {
            background-color: #ddd;
        }

        /* Action buttons styling */
        .action-buttons {
            display: flex;
            justify-content: center;
            gap: 10px;
        }

        .action-buttons input {
            padding: 6px 12px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .cancel-button {
            background-color: #d9534f; /* Red color for cancel */
            color: white;
        }

        .update-button {
            background-color: #5bc0de; /* Blue color for update */
            color: white;
        }

        /* Footer styling */
        footer {
            background-color: #003366;
            padding: 15px;
            text-align: center;
            color: white;
            position: fixed;
            width: 100%;
            bottom: 0;
        }

        /* Back Button Styling */
        .back-button {
            background-color: #28a745; /* Green color for back */
            color: white;
            padding: 8px 16px;
            border-radius: 5px;
            text-decoration: none;
            margin-left:20px;
            margin: 20px 0;
            align: left;
            display: inline-block;
            cursor: pointer;
            font-size: 1.1em;
        }

        .back-button:hover {
            background-color: #218838; /* Darker green on hover */
        }

        /* Form styling for cancel action */
        form {
            display: inline-block;
        }
    </style>
</head>

<body>

    
   

    <div style="padding: 20px; text-align: center;">
        <h2>My Train Bookings</h2>
        <table>
            <tr>
                <th>Booking ID</th>
                <th>Train ID</th>
                <th>Seat No</th>
                <th>From</th>
                <th>To</th>
                <th>Departure</th>
                <th>Actions</th>
            </tr>
            <% for (String[] b : bookings) { %>
                <tr>
                    <td><%= b[0] %></td>
                    <td><%= b[1] %></td>
                    <td><%= b[2] %></td>
                    <td><%= b[3] %></td>
                    <td><%= b[4] %></td>
                    <td><%= b[5] %></td>
                    <td class="action-buttons">
                        <!-- Cancel Booking Button -->
                        <form action="CancelBookingServlet" method="post">
                            <input type="hidden" name="bookingId" value="<%= b[0] %>" />
                            <input type="submit" value="Cancel" class="cancel-button" />
                        </form>
                       
                    </td>
                </tr>
            <% } %>
        </table>
    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; 2025 Train Reservation System</p>
    </footer>

</body>
</html>
