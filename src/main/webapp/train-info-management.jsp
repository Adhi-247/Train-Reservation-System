<%@ page import="java.util.List" %>
<%@ page import="src.Train_management.model.TrainInfo" %>
<%@ page import="src.Train_management.dao.TrainInfoDAO" %>
<%
    TrainInfoDAO dao = new TrainInfoDAO();
    List<TrainInfo> trainList = dao.getAllTrains();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Advanced Train Management</title>
    
    <!-- Google Fonts for better typography -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500&display=swap" rel="stylesheet">

    <!-- Custom CSS -->
    <style>
        /* Base styles */
        body { 
            font-family: 'Segoe UI', Arial, sans-serif; 
            background: linear-gradient(to right, #f0f4f8, #e6f0ff);
            padding: 30px;
            color: #333;
            line-height: 1.6;
        }
        
        h2 { 
            color: #1a365d; 
            margin-bottom: 25px;
            font-size: 28px;
            border-bottom: 2px solid #3182ce;
            padding-bottom: 10px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
        }
        
        /* Back Button */
        .back-button {
            background-color: #3182ce;
            color: white;
            padding: 10px 20px;
            border-radius: 5px;
            font-weight: bold;
            font-size: 16px;
            text-decoration: none;
            margin-bottom: 20px;
            display: inline-block;
            transition: background-color 0.3s ease;
        }

        .back-button:hover {
            background-color: #2b6cb0;
        }
        
        /* Form styles */
        form, table { 
            background: white; 
            padding: 25px; 
            border-radius: 12px; 
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            margin-bottom: 30px;
            transition: all 0.3s ease;
        }

        form:hover {
            box-shadow: 0 6px 16px rgba(0,0,0,0.12);
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: 600;
            color: #2c5282;
        }

        input, select, textarea, button {
            padding: 12px;
            margin: 5px 0;
            width: 100%;
            box-sizing: border-box;
            border: 1px solid #cbd5e0;
            border-radius: 6px;
            font-family: inherit;
            font-size: 14px;
            transition: all 0.2s;
        }

        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: #4299e1;
            box-shadow: 0 0 0 3px rgba(66, 153, 225, 0.2);
        }

        button[type="submit"] {
            background: linear-gradient(to right, #3182ce, #2b6cb0);
            color: white;
            font-weight: bold;
            padding: 12px;
            border: none;
            cursor: pointer;
            margin-top: 10px;
            transition: all 0.3s;
        }

        button[type="submit"]:hover {
            background: linear-gradient(to right, #2b6cb0, #1a4971);
            transform: translateY(-2px);
        }

        /* Table styles */
        table { 
            width: 100%; 
            margin-top: 30px; 
            border-collapse: separate;
            border-spacing: 0;
            overflow: hidden;
        }

        th, td { 
            padding: 14px 15px; 
            text-align: left;
            vertical-align: middle;
        }

        th { 
            background: #2c5282;
            color: white;
            font-weight: 600;
            letter-spacing: 0.5px;
            position: sticky;
            top: 0;
        }

        tr:nth-child(even) {
            background-color: #f8fafc;
        }

        tr:hover {
            background-color: #ebf4ff;
        }

        td {
            border-bottom: 1px solid #e2e8f0;
        }

        /* Action buttons */
        .actions {
            display: flex;
            gap: 8px;
        }

        .action {
            display: inline-block;
            background: #3182ce;
            color: white; 
            text-decoration: none;
            padding: 8px 14px; 
            border-radius: 6px; 
            border: none;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s;
            text-align: center;
        }

        .action:hover {
            transform: translateY(-2px);
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }

        .delete {
            background: #e53e3e;
        }

        .delete:hover {
            background: #c53030;
        }

        /* Responsive styles */
        @media (max-width: 768px) {
            body {
                padding: 15px;
            }

            form, table {
                padding: 15px;
            }

            th, td {
                padding: 10px;
            }

            .actions {
                flex-direction: column;
                gap: 5px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Back Button -->
        <a href="admin-dashboard.jsp" class="back-button">Back to Admin Dashboard</a>

        <h2>Train Info Management</h2>
        <!-- Add Train Form -->
        <form action="AddTrainInfoServlet" method="post">
            <div class="form-group">
                <label for="name">Train Name</label>
                <input type="text" id="name" name="name" required placeholder="Enter train name">
            </div>
            
            <div class="form-group">
                <label for="type">Train Type</label>
                <select id="type" name="type" required>
                    <option value="">Select a train type</option>
                    <option value="Express">Express</option>
                    <option value="Sleeper">Sleeper</option>
                    <option value="High-Speed">High-Speed</option>
                    <option value="Local">Local</option>
                </select>
            </div>
            
            <div class="form-group">
                <label for="capacity">Capacity</label>
                <input type="number" id="capacity" name="capacity" required placeholder="Enter passenger capacity">
            </div>
            
            <div class="form-group">
                <label for="amenities">Amenities</label>
                <textarea id="amenities" name="amenities" rows="3" placeholder="e.g., WiFi, AC, Charging Ports" required></textarea>
            </div>
            
            <div class="form-group">
                <label for="maintenanceStatus">Maintenance Status</label>
                <select id="maintenanceStatus" name="maintenanceStatus">
                    <option value="Available">Available</option>
                    <option value="Under Maintenance">Under Maintenance</option>
                </select>
            </div>
            
            <button type="submit">Add Train</button>
        </form>
        
        <!-- Train Table -->
        <table>
            <thead>
                <tr>
                    <th>Train ID</th>
                    <th>Name</th>
                    <th>Type</th>
                    <th>Capacity</th>
                    <th>Amenities</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <%
                    for (TrainInfo t : trainList) {
                %>
                <tr>
                    <td><%= t.getTrainId() %></td>
                    <td><%= t.getName() %></td>
                    <td><%= t.getType() %></td>
                    <td><%= t.getCapacity() %></td>
                    <td><%= t.getAmenities() %></td>
                    <td>
                        <span class="status <%= t.getMaintenanceStatus().equals("Available") ? "available" : "maintenance" %>">
                            <%= t.getMaintenanceStatus() %>
                        </span>
                    </td>
                    <td>
                        <div class="actions">
                            <a href="EditTrainInfoServlet?trainId=<%= t.getTrainId() %>" class="action">Edit</a>
                            <a href="DeleteTrainInfoServlet?trainId=<%= t.getTrainId() %>" class="action delete" onclick="return confirm('Are you sure you want to delete this train?');">Delete</a>
                        </div>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</body>
</html>
