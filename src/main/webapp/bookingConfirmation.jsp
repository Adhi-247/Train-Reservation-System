<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Booking Confirmation</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f0f0;
            color: #333;
            text-align: center;
            padding: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .confirmation-box {
            background-color: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 500px;
            text-align: center;
        }

        .confirmation-box h1 {
            font-size: 2em;
            color: #4CAF50; /* Success Green */
            margin-bottom: 20px;
        }

        .confirmation-box img {
            width: 100px;
            margin-bottom: 20px;
        }

        .confirmation-box a {
            padding: 10px 20px;
            font-size: 1.1em;
            color: #fff;
            background-color: #003366; /* Dark Blue */
            border-radius: 5px;
            text-decoration: none;
            transition: background-color 0.3s;
        }

        .confirmation-box a:hover {
            background-color: #0056b3; /* Lighter Blue */
        }
    </style>
</head>
<body>

    <div class="confirmation-box">
        <!-- Add an image for confirmation -->
        
        <h1>Your seat has been successfully booked!</h1>
        
        <a href="welcome.jsp">Go to Home</a>
    </div>

</body>
</html>
