<%@ page import="src.Train_management.model.TrainInfo" %>
<%
    TrainInfo train = (TrainInfo) request.getAttribute("train");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Train Info</title>
    <style>
        body { font-family: sans-serif; background: #f0f4f8; padding: 30px; }
        form { background: white; padding: 20px; border-radius: 8px; width: 500px; margin: 0 auto; box-shadow: 0 2px 6px rgba(0,0,0,0.1); }
        h2 { text-align: center; color: #003366; }
        input, select, textarea, button {
            padding: 10px;
            margin: 5px 0;
            width: 100%;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        button { background: #007bff; color: white; border: none; }
    </style>
</head>
<body>
    <h2>Edit Train Info</h2>
    <form action="EditTrainInfoServlet" method="post">
        <input type="hidden" name="trainId" value="<%= train.getTrainId() %>" />

        <label>Train Name</label>
        <input type="text" name="name" value="<%= train.getName() %>" required>

        <label>Train Type</label>
        <select name="type" required>
            <option value="Express" <%= train.getType().equals("Express") ? "selected" : "" %>>Express</option>
            <option value="Sleeper" <%= train.getType().equals("Sleeper") ? "selected" : "" %>>Sleeper</option>
            <option value="High-Speed" <%= train.getType().equals("High-Speed") ? "selected" : "" %>>High-Speed</option>
            <option value="Local" <%= train.getType().equals("Local") ? "selected" : "" %>>Local</option>
        </select>

        <label>Capacity</label>
        <input type="number" name="capacity" value="<%= train.getCapacity() %>" required>

        <label>Amenities</label>
        <textarea name="amenities" rows="3" required><%= train.getAmenities() %></textarea>

        <label>Maintenance Status</label>
        <select name="maintenanceStatus">
            <option value="Available" <%= train.getMaintenanceStatus().equals("Available") ? "selected" : "" %>>Available</option>
            <option value="Under Maintenance" <%= train.getMaintenanceStatus().equals("Under Maintenance") ? "selected" : "" %>>Under Maintenance</option>
        </select>

        <button type="submit">Update Train</button>
    </form>
</body>
</html>
