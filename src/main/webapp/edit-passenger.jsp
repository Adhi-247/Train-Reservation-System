<%@ page import="src.User_management.model.Passenger" %>
<%
    Passenger p = (Passenger) request.getAttribute("passenger");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Passenger</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #e0eafc, #cfdef3);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .edit-container {
            background-color: #ffffff;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
            width: 400px;
        }

        h2 {
            text-align: center;
            color: #003366;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            color: #003366;
            font-weight: bold;
        }

        input[type="text"],
        input[type="email"],
        input[type="tel"],
        textarea {
            width: 100%;
            padding: 10px;
            margin-bottom: 18px;
            border-radius: 6px;
            border: 1px solid #ccc;
            box-sizing: border-box;
        }

        input[type="submit"] {
            background-color: #007bff;
            color: white;
            padding: 10px 18px;
            border: none;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
            width: 100%;
            transition: background-color 0.3s ease;
        }

        input[type="submit"]:hover {
            background-color: #0056b3;
        }
    </style>
</head>

<body>
    <div class="edit-container">
        <h2>Edit Passenger</h2>
        <form action="EditPassengerServlet" method="post">
            <input type="hidden" name="id" value="<%= p.getId() %>">

            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<%= p.getName() %>" required>

            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<%= p.getEmail() %>" required>

            <label for="password">Password:</label>
            <input type="text" id="password" name="password" value="<%= p.getPassword() %>" required>

            <label for="address">Address:</label>
            <textarea id="address" name="address" rows="3" required><%= p.getAddress() %></textarea>

            <label for="telephone">Telephone:</label>
            <input type="tel" id="telephone" name="telephone" value="<%= p.getTelephone() %>" required>

            <input type="submit" value="Update">
        </form>
    </div>
</body>
</html>
