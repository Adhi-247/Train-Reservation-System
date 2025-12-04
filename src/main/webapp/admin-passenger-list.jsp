<%@ page import="java.util.*, src.User_management.model.Passenger" %>
<%
    List<Passenger> passengers = (List<Passenger>) request.getAttribute("passengers");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Passenger List</title>
    <style>
        /* Base Styles */
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(to right, #f0f4f8, #e6f0ff);
            color: #333;
            line-height: 1.6;
            margin: 0;
            padding: 30px;
        }
        
        .container {
            max-width: 1000px;
            margin: 0 auto;
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        }
        
        h2 {
            color: #1a365d;
            margin-top: 0;
            margin-bottom: 25px;
            font-size: 28px;
            border-bottom: 2px solid #3182ce;
            padding-bottom: 10px;
        }
        
        /* Table Styles */
        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            margin-bottom: 25px;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }
        
        th, td {
            padding: 14px 16px;
            text-align: left;
        }
        
        th {
            background: #2c5282;
            color: white;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 14px;
            letter-spacing: 0.5px;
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
        
        tr:last-child td {
            border-bottom: none;
        }
        
        /* Action Links */
        .actions {
            display: flex;
            gap: 10px;
        }
        
        .action-link {
            display: inline-block;
            padding: 6px 12px;
            background-color: #3182ce;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            font-size: 14px;
            transition: all 0.2s;
        }
        
        .action-link:hover {
            background-color: #2c5282;
            transform: translateY(-2px);
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        
        .delete-link {
            background-color: #e53e3e;
        }
        
        .delete-link:hover {
            background-color: #c53030;
        }
        
        /* Back Button */
        .back-button {
            display: inline-block;
            margin-top: 10px;
            padding: 10px 20px;
            background-color: #4a5568;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-weight: 600;
            transition: all 0.2s;
        }
        
        .back-button:hover {
            background-color: #2d3748;
            transform: translateY(-2px);
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        
        /* Status Badge for potential future use */
        .status-badge {
            display: inline-block;
            padding: 4px 8px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-align: center;
        }
        
        .status-active {
            background-color: #c6f6d5;
            color: #22543d;
        }
        
        .status-inactive {
            background-color: #fed7d7;
            color: #822727;
        }
        
        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 40px 0;
            color: #718096;
        }
        
        /* Responsive Styles */
        @media (max-width: 768px) {
            body {
                padding: 15px;
            }
            
            .container {
                padding: 15px;
            }
            
            table {
                display: block;
                overflow-x: auto;
            }
            
            th, td {
                padding: 10px 12px;
            }
            
            .actions {
                flex-direction: column;
                gap: 5px;
            }
            
            .action-link {
                width: 100%;
                text-align: center;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>All Passengers</h2>
        
        <% if (passengers != null && !passengers.isEmpty()) { %>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Passenger p : passengers) { %>
                    <tr>
                        <td><%= p.getId() %></td>
                        <td><%= p.getName() %></td>
                        <td><%= p.getEmail() %></td>
                        <td>
                            <div class="actions">
                                <a href="EditPassengerServlet?id=<%= p.getId() %>" class="action-link">Edit</a>
                                <a href="DeletePassengerServlet?id=<%= p.getId() %>" class="action-link delete-link" onclick="return confirm('Are you sure you want to delete this passenger?');">Delete</a>
                            </div>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        <% } else { %>
            <div class="empty-state">
                <p>No passengers found in the system.</p>
            </div>
        <% } %>
        
        <a href="admin-dashboard.jsp" class="back-button">Back to Dashboard</a>
    </div>
</body>
</html>