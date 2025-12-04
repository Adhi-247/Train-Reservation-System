<%@ page import="java.util.List" %>
<%@ page import="src.Schedule_management.model.Schedule" %>
<%@ page import="src.Schedule_management.dao.ScheduleDAO" %>
<%@ page import="src.Train_management.dao.TrainInfoDAO" %>
<%@ page import="src.Train_management.model.TrainInfo" %>
<%
    ScheduleDAO dao = new ScheduleDAO();
    List<Schedule> scheduleList = dao.getAllSchedules();
    List<TrainInfo> trainList = new TrainInfoDAO().getAllTrains();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Schedule Management</title>

    <!-- Google Fonts for better typography -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&family=Poppins:wght@500;600&display=swap" rel="stylesheet">
    
    <!-- Custom CSS -->
    <style>
        /* Base styles */
        body {
            font-family: 'Roboto', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #e4ecfb 100%);
            padding: 40px;
            margin: 0;
            color: #333;
            min-height: 100vh;
        }

        h2 {
            font-family: 'Poppins', sans-serif;
            color: #1a365d;
            margin-bottom: 30px;
            text-align: center;
            font-size: 32px;
            font-weight: 600;
            position: relative;
            padding-bottom: 15px;
        }
        
        h2:after {
            content: '';
            position: absolute;
            width: 80px;
            height: 4px;
            background: linear-gradient(90deg, #3182ce, #63b3ed);
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            border-radius: 2px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }

        /* Back Button */
        .back-button {
            background: linear-gradient(to right, #3182ce, #4299e1);
            color: white;
            padding: 12px 24px;
            border-radius: 8px;
            font-weight: bold;
            font-size: 16px;
            text-decoration: none;
            margin-bottom: 30px;
            display: inline-block;
            transition: all 0.3s ease;
            box-shadow: 0 4px 6px rgba(49, 130, 206, 0.1);
            border: none;
        }

        .back-button:hover {
            background: linear-gradient(to right, #2b6cb0, #3182ce);
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(49, 130, 206, 0.2);
        }
        
        /* Form styles */
        form {
            background-color: #ffffff;
            padding: 35px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            margin-bottom: 50px;
            display: flex;
            flex-wrap: wrap;
            gap: 25px;
            justify-content: space-between;
            position: relative;
            overflow: hidden;
        }
        
        form:before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 6px;
            background: linear-gradient(90deg, #3182ce, #63b3ed);
        }

        .form-group {
            width: calc(50% - 15px);
            position: relative;
        }
        
        @media (max-width: 768px) {
            .form-group {
                width: 100%;
            }
        }

        form label {
            font-size: 1rem;
            margin-bottom: 10px;
            display: block;
            color: #2d3748;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        form input, form select {
            width: 100%;
            padding: 14px 16px;
            font-size: 1rem;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            box-sizing: border-box;
            background-color: #f8fafc;
            transition: all 0.3s ease;
            box-shadow: inset 0 1px 2px rgba(0,0,0,0.05);
        }
        
        form input:focus, form select:focus {
            outline: none;
            border-color: #3182ce;
            box-shadow: 0 0 0 3px rgba(49, 130, 206, 0.2);
            background-color: #fff;
        }
        
        form input::placeholder {
            color: #a0aec0;
        }

        .submit-container {
            width: 100%;
            margin-top: 20px;
        }

        form input[type="submit"] {
            background: linear-gradient(to right, #3182ce, #4299e1);
            color: white;
            border: none;
            cursor: pointer;
            font-size: 1.1rem;
            font-weight: 600;
            padding: 16px 24px;
            border-radius: 8px;
            width: 100%;
            transition: all 0.3s ease;
            box-shadow: 0 4px 6px rgba(49, 130, 206, 0.1);
            letter-spacing: 0.5px;
        }

        form input[type="submit"]:hover {
            background: linear-gradient(to right, #2b6cb0, #3182ce);
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(49, 130, 206, 0.2);
        }

        /* Table styles */
        .table-container {
            overflow-x: auto;
            margin-top: 40px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
        }

        table {
            width: 100%;
            background-color: #fff;
            border-collapse: separate;
            border-spacing: 0;
            overflow: hidden;
        }
        
        thead {
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
        }

        th, td {
            padding: 18px 15px;
            text-align: center;
        }

        th {
            background: linear-gradient(to right, #2c5282, #3182ce);
            color: white;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.85rem;
            letter-spacing: 1px;
            position: sticky;
            top: 0;
        }
        
        th:first-child {
            border-top-left-radius: 10px;
        }
        
        th:last-child {
            border-top-right-radius: 10px;
        }

        tbody tr {
            transition: all 0.3s ease;
            border-bottom: 1px solid #edf2f7;
        }
        
        tbody tr:last-child {
            border-bottom: none;
        }
        
        tbody tr:hover {
            background-color: #ebf8ff;
            transform: scale(1.01);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            z-index: 1;
            position: relative;
        }

        td {
            background-color: transparent;
            color: #4a5568;
        }
        
        .action-buttons {
            display: flex;
            justify-content: center;
            gap: 10px;
        }

        td a {
            text-decoration: none;
            color: white;
            font-weight: 500;
            padding: 8px 16px;
            border-radius: 6px;
            transition: all 0.3s ease;
            display: inline-block;
            font-size: 0.9rem;
            min-width: 80px;
            text-align: center;
        }
        
        td a.edit {
            background-color: #3182ce;
            box-shadow: 0 2px 4px rgba(49, 130, 206, 0.2);
        }

        td a.edit:hover {
            background-color: #2b6cb0;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(49, 130, 206, 0.3);
        }

        td a.delete {
            background-color: #e53e3e;
            box-shadow: 0 2px 4px rgba(229, 62, 62, 0.2);
        }

        td a.delete:hover {
            background-color: #c53030;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(229, 62, 62, 0.3);
        }
        
        /* Status indicators that could be added in the future */
        .status {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 500;
        }
        
        .status-active {
            background-color: #c6f6d5;
            color: #276749;
        }
        
        .status-inactive {
            background-color: #fed7d7;
            color: #9b2c2c;
        }

        /* Footer Styling */
        footer {
            text-align: center;
            margin-top: 60px;
            background: linear-gradient(to right, #2c5282, #3182ce);
            color: white;
            padding: 30px 0;
            border-radius: 12px;
            box-shadow: 0 -4px 10px rgba(0, 0, 0, 0.05);
        }
        
        footer p {
            margin: 0;
            font-size: 1rem;
            font-weight: 500;
        }

        /* Responsive Design */
        @media (max-width: 992px) {
            body {
                padding: 20px;
            }
            
            form {
                padding: 25px;
                gap: 15px;
            }
            
            th, td {
                padding: 15px 10px;
                font-size: 0.9rem;
            }
            
            .action-buttons {
                flex-direction: column;
                gap: 5px;
            }
            
            td a {
                width: 100%;
                box-sizing: border-box;
                min-width: auto;
            }
        }
        
        @media (max-width: 576px) {
            body {
                padding: 10px;
            }
            
            h2 {
                font-size: 24px;
            }
            
            .back-button {
                padding: 10px 16px;
                font-size: 14px;
            }
            
            form {
                padding: 20px;
            }
            
            td a {
                padding: 6px 10px;
                font-size: 0.8rem;
            }
        }
    </style>
</head>

<body>

    <div class="container">
        <!-- Back Button -->
        <a href="admin-dashboard.jsp" class="back-button">Back to Admin Dashboard</a>

        <h2>Train Schedule Management</h2>

        <!-- Add Schedule Form -->
        <form action="AddScheduleServlet" method="post">
            <div class="form-group">
                <label for="trainId">Train ID</label>
                <select name="trainId" id="trainId" required>
                    <option value="">-- Select Train ID --</option>
                    <% for (TrainInfo train : trainList) { %>
                        <option value="<%= train.getTrainId() %>"><%= train.getTrainId() %></option>
                    <% } %>
                </select>
            </div>

            <div class="form-group">
                <label for="routeFrom">From</label>
                <input type="text" name="routeFrom" id="routeFrom" placeholder="Enter departure station" required>
            </div>

            <div class="form-group">
                <label for="routeTo">To</label>
                <input type="text" name="routeTo" id="routeTo" placeholder="Enter arrival station" required>
            </div>

            <div class="form-group">
                <label for="departureTime">Departure Time</label>
                <input type="time" name="departureTime" id="departureTime" required>
            </div>

            <div class="form-group">
                <label for="arrivalTime">Arrival Time</label>
                <input type="time" name="arrivalTime" id="arrivalTime" required>
            </div>

            <!-- Frequency -->
            <div class="form-group">
                <label for="frequency">Frequency</label>
                <input type="text" name="frequency" id="frequency" placeholder="e.g., Mon,Tue,Wed,..." required>
            </div>

            <!-- Available Seats -->
            <div class="form-group">
                <label for="availableSeats">Available Seats</label>
                <input type="number" name="availableSeats" id="availableSeats" placeholder="Enter total available seats" required>
            </div>

            <div class="submit-container">
                <input type="submit" value="Add Schedule">
            </div>
        </form>

        <!-- Schedule Table -->
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Train ID</th>
                        <th>From</th>
                        <th>To</th>
                        <th>Departure</th>
                        <th>Arrival</th>
                        <th>Frequency</th>
                        <th>Available Seats</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for (Schedule s : scheduleList) {
                    %>
                    <tr>
                        <td><%= s.getScheduleId() %></td>
                        <td><%= s.getTrainId() %></td>
                        <td><%= s.getRouteFrom() %></td>
                        <td><%= s.getRouteTo() %></td>
                        <td><%= s.getDepartureTime() %></td>
                        <td><%= s.getArrivalTime() %></td>
                        <td><%= s.getFrequency() %></td>
                        <td><%= s.getAvailableSeats() %></td>
                        <td class="action-buttons">
                            <a href="EditScheduleServlet?scheduleId=<%= s.getScheduleId() %>" class="edit">Edit</a>
                            <a href="DeleteScheduleServlet?scheduleId=<%= s.getScheduleId() %>" class="delete" onclick="return confirm('Are you sure you want to delete this schedule?');">Delete</a>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; 2025 Train Reservation System – Admin Panel</p>
    </footer>

</body>
</html>