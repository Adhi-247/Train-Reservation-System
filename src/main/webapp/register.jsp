<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Passenger Registration</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- MATERIAL DESIGN ICONIC FONT -->
    <link rel="stylesheet" href="fonts/material-design-iconic-font/css/material-design-iconic-font.min.css">

    <!-- External CSS for Header and Footer -->
    <link rel="stylesheet" href="css/header.css">
    <link rel="stylesheet" href="css/footer.css">

    <!-- Internal CSS -->
    <style>
        /* General body styling */
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url('images/t3.jpg') no-repeat center center fixed; /* Background image */
            background-size: cover; /* Ensure the background covers the entire page */
            color: #ffffff;
            scroll-behavior: smooth;
            animation: fadeInBackground 2s ease-out; /* Fade-in animation for background */
        }

        /* Animation for the background */
        @keyframes fadeInBackground {
            0% { opacity: 0; }
            100% { opacity: 1; }
        }

        /* Registration Form */
        .section {
            padding: 60px 20px;
            text-align: center;
            background-color: rgba(255, 255, 255, 0.2); /* White with 20% opacity */
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            max-width: 500px;
            margin: 100px auto; /* Center the form on the page */
            animation: fadeInForm 2s ease-out; /* Fade-in animation for form */
        }

        /* Form fade-in effect */
        @keyframes fadeInForm {
            0% { opacity: 0; transform: translateY(30px); }
            100% { opacity: 1; transform: translateY(0); }
        }

        .section h2 {
            color: #003366;
            margin-bottom: 20px;
        }

        /* Styling for registration form */
        .register-form {
            background-color: rgba(255, 255, 255, 0.5); /* Semi-transparent background */
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            max-width: 500px;
            margin: 0 auto;
            animation: fadeIn 1.5s ease-out;
        }

        /* Fade-in for the form */
        @keyframes fadeIn {
            0% { opacity: 0; }
            100% { opacity: 1; }
        }

        .register-form h2 {
            color: #003366;
            margin-bottom: 20px;
        }

        /* Input field styling */
        .form-wrapper {
            position: relative;
            margin-bottom: 20px;
            animation: slideIn 1s ease-out;
        }

        /* Input field slide-in animation */
        @keyframes slideIn {
            0% { transform: translateX(-30px); opacity: 0; }
            100% { transform: translateX(0); opacity: 1; }
        }

        .form-control {
            width: 100%;
            padding: 12px;
            border-radius: 8px;
            border: 1px solid #003366;
            background-color: #f0f4f8;
            font-size: 1em;
            color: #333;
        }

        .input i {
            position: absolute;
            top: 50%;
            left: 10px;
            transform: translateY(-50%);
            color: #003366;
        }

        .input input:focus {
            border-color: #0056b3;
        }

        /* Checkboxes */
        .checkbox {
            text-align: left;
            margin-bottom: 20px;
            color: #000000;
        }

        /* Submit Button */
        .btn {
            padding: 12px 25px;
            background-color: #007bff;
            color: white;
            border-radius: 8px;
            border: none;
            font-weight: bold;
            transition: background-color 0.3s ease, transform 0.3s ease;
            animation: fadeInButton 1.5s ease-out;
        }

        /* Fade-in effect for the submit button */
        @keyframes fadeInButton {
            0% { opacity: 0; transform: translateY(30px); }
            100% { opacity: 1; transform: translateY(0); }
        }

        .btn:hover {
            background-color: #0056b3;
            transform: scale(1.05);
        }

        /* Sign Up Link */
        .signup-image-link {
            color: #003366;
            font-weight: bold;
            text-decoration: none;
        }

        /* Footer */
        footer {
            background-color: #003366;
            color: white;
            text-align: center;
            padding: 10px 0;
            margin-top: 30px;
        }
    </style>
</head>

<body>

    <%@ include file="header.jsp" %>
    

    <!-- Registration Form -->
    <div class="section" id="register-form">
        <form method="post" action="RegisterPassengerServlet" class="register-form">
            <h2>Passenger Registration</h2>

            <!-- Full Name -->
            <div class="form-wrapper">
                <label for="name">Full Name</label>
                <input type="text" name="name" class="form-control" required>
            </div>

            <!-- Email -->
            <div class="form-wrapper">
                <label for="email">Email</label>
                <input type="email" name="email" class="form-control" required>
            </div>

            <!-- Password -->
            <div class="form-wrapper">
                <label for="password">Password</label>
                <input type="password" name="password" class="form-control" required>
            </div>

            <!-- Confirm Password -->
            <div class="form-wrapper">
                <label for="re_pass">Confirm Password</label>
                <input type="password" name="re_pass" class="form-control" required>
            </div>

            <!-- Terms and Conditions -->
            <div class="checkbox">
                <label>
                    <input type="checkbox" required> I accept the Terms of Use & Privacy Policy.
                </label>
            </div>

            <!-- Submit Button -->
            <button type="submit" class="btn">Register Now</button>
            <br>

            <!-- Already registered link -->
            <center>
                <a href="login.jsp" class="signup-image-link">Already registered? Login here</a>
            </center>
        </form>
    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; 2025 Train Reservation System</p>
    </footer>
</body>
</html>
