<%@ page import="java.util.*, src.Schedule_management.dao.ScheduleDAO, src.Schedule_management.model.Schedule" %>
<%
    // Fetching all schedules
    ScheduleDAO dao = new ScheduleDAO();
    List<Schedule> schedules = dao.getAllSchedules();
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Select Train Schedule</title>

    <%@ include file="header.jsp" %> <!-- Including header -->

    <style>
        /* General Styles */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url('images/b2s.jpg') no-repeat center center fixed;
            background-size: cover;
            color: #ffffff;
            margin: 0;
            padding: 0;
        }

        /* Header Styles */
        header {
            background-color: #003366;
            padding: 15px 30px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        header h2 {
            margin: 0;
            font-size: 24px;
        }

        /* Main Content Styles */
        .content-wrapper {
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            margin-top: 100px;
            text-align: center;
        }

        .content-wrapper h2 {
            font-size: 2.5em;
            color: #003366;
            margin-bottom: 20px;
        }

        /* Form Styles */
        form {
            background-color: rgba(0, 0, 0, 0.6); /* Semi-transparent background */
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.3);
            width: 100%;
            max-width: 400px;
            margin-top: 30px;
        }

        select,
        input[type="submit"] {
            width: 100%;
            padding: 15px;
            margin: 10px 0;
            font-size: 1.2em;
            border-radius: 8px;
            border: 1px solid #ddd;
            background-color: #ffffff;
            color: #003366;
            transition: 0.3s ease;
        }

        select:focus,
        input[type="submit"]:hover {
            border-color: #007bff;
            transform: scale(1.05);
        }

        input[type="submit"] {
            background-color: #007bff;
            color: white;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        input[type="submit"]:hover {
            background-color: #0056b3;
        }

        footer {
            background-color: #003366;
            color: white;
            text-align: center;
            padding: 10px 0;
            margin-top: 50px;
        }
    </style>
</head>

<body>

    <!-- Main Content Wrapper -->
    <div class="content-wrapper">
        <h2>Select Your Train Schedule</h2>

        <!-- Form for selecting the schedule -->
        <form action="SelectSeatServlet" method="get">
            <label for="scheduleId" style="font-size: 1.2em; color: #ffffff; margin-bottom: 10px;">Choose a Schedule</label>
            <select name="scheduleId" required>
                <option value="">-- Select Schedule --</option>
                <% for(Schedule s : schedules) { %>
                <option value="<%= s.getScheduleId() %>">
                    <%= s.getTrainId() %> | <%= s.getRouteFrom() %> to <%= s.getRouteTo() %> | <%= s.getDepartureTime() %>
                </option>
                <% } %>
            </select>

            <input type="submit" value="Next">
        </form>
    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; 2025 Train Reservation System</p>
    </footer>

</body>

</html>
