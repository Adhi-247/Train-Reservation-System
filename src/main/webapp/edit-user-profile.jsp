<%@ page import="src.User_management.model.Passenger" %>
<%
    Passenger p = (Passenger) request.getAttribute("passenger");
    if (p == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Profile - Train Reservation System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <%@ include file="header.jsp" %>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #e3f2fd, #ffffff);
        }

        .edit-profile-wrapper {
            display: flex;
            justify-content: center;
            align-items: stretch;
            gap: 40px;
            padding: 60px 20px;
            max-width: 1100px;
            margin: auto;
        }

        .edit-profile-card {
            flex: 0 0 60%;
            background-color: #ffffff;
            padding: 50px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .edit-profile-card h2 {
            color: #003366;
            margin-bottom: 30px;
            text-align: center;
        }

        .edit-profile-card input {
            margin: 10px 0;
            padding: 12px;
            width: 100%;
            font-size: 1em;
            border-radius: 8px;
            border: 1px solid #ccc;
        }

        .edit-profile-actions {
            margin-top: 30px;
            text-align: center;
        }

        .edit-profile-actions a {
            display: inline-block;
            margin: 0 10px;
            padding: 12px 20px;
            background-color: #003366;
            color: #ffffff;
            text-decoration: none;
            border-radius: 8px;
            transition: background-color 0.3s ease;
        }

        .edit-profile-actions a:hover {
            background-color: #0056b3;
        }

        footer {
            background-color: #003366;
            color: white;
            text-align: center;
            padding: 10px 0;
            margin-top: 60px;
        }
    </style>
</head>

<body>

    <div class="edit-profile-wrapper">
        <h2>Edit Profile</h2>
        <form action="UpdateUserProfileServlet" method="post">
            <!-- Hidden input to pass the user ID -->
            <input type="hidden" name="id" value="<%= p.getId() %>">

            <!-- Form fields pre-filled with current data -->
            Name: <input type="text" name="name" value="<%= p.getName() %>" required><br>
            Telephone: <input type="text" name="telephone" value="<%= p.getTelephone() %>" required><br>
            Address: <input type="text" name="address" value="<%= p.getAddress() %>" required><br>

            <input type="submit" value="Update Profile">
        </form>

        <div class="edit-profile-actions">
            <a href="view-user-profile.jsp?id=<%= p.getId() %>">Back to Profile</a>
            <a href="LogoutServlet">Logout</a>
        </div>
    </div>

</body>
</html>
