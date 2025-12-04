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
    <title>Passenger Profile - Train Reservation System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <%@ include file="header.jsp" %>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #e3f2fd, #ffffff);
        }

        .profile-wrapper {
    display: flex;
    justify-content: center;
    align-items: stretch; /* Make both columns equal height */
    gap: 40px;
    padding: 60px 20px;
    max-width: 1100px;
    margin: auto;
}

.profile-image {
    flex: 0 0 40%;
    display: flex;
    align-items: center;
    justify-content: center;
    background-color: #fff;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
    overflow: hidden;
}

.profile-image img {
    width: 100%;
    height: 100%;
    object-fit: cover; /* Make the image fill the container */
    border-radius: 12px;
}

.profile-card {
    flex: 0 0 60%;
    background-color: #ffffff;
    padding: 50px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
    display: flex;
    flex-direction: column;
    justify-content: center;
}


        .profile-card h2 {
            color: #003366;
            margin-bottom: 30px;
            text-align: center;
        }

        .profile-card p {
            font-size: 1.1em;
            margin: 15px 0;
            padding: 10px;
            background: #f1f1f1;
            border-radius: 8px;
        }

        .profile-card strong {
            color: #007bff;
        }

        .profile-actions {
            margin-top: 30px;
            text-align: center;
        }

        .profile-actions a {
            display: inline-block;
            margin: 0 10px;
            padding: 12px 20px;
            background-color: #003366;
            color: #ffffff;
            text-decoration: none;
            border-radius: 8px;
            transition: background-color 0.3s ease;
        }

        .profile-actions a:hover {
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

    <div class="profile-wrapper">
        <!-- Left side image -->
        <div class="profile-image">
            <img src="images/profile-illustration.jpg" alt="Profile Illustration">
        </div>

        <!-- Right side profile card -->
        <div class="profile-card">
            <h2>Passenger Profile</h2>
            <p><strong>Name:</strong> <%= p.getName() %></p>
            <p><strong>Email:</strong> <%= p.getEmail() %></p>

        </div>
    </div>

    <footer>
        <p>&copy; 2025 Train Reservation System</p>
    </footer>

</body>
</html>
