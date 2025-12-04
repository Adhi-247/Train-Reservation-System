<%@ page import="java.util.List" %>
<%@ page import="src.Schedule_management.dao.ScheduleDAO" %>
<%@ page import="src.Schedule_management.model.Schedule" %>
<%
    String email = null;
    if (session != null) {
        email = (String) session.getAttribute("email");
    }
    ScheduleDAO scheduleDAO = new ScheduleDAO();
    List<Schedule> allSchedules = scheduleDAO.getAllSchedules();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Train Reservation System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <!-- External CSS for header and footer -->
    <link rel="stylesheet" href="css/header.css">
    <link rel="stylesheet" href="css/footer.css">

    <!-- Internal CSS -->
    <style>
        /* General body styling */
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url('images/b4.jpg') no-repeat center center fixed; /* Background image */
            background-size: cover; /* Ensure the background covers the entire page */
            color: #ffffff;
            scroll-behavior: smooth;
        }

        /* Navigation bar */
        .navigation {
            background-color: #003366;
            padding: 10px 0;
            text-align: center;
        }

        .navigation ul {
            list-style-type: none;
            margin: 0;
            padding: 0;
        }

        .navigation ul li {
            display: inline;
            margin-right: 20px;
        }

        .navigation ul li a {
            text-decoration: none;
            color: white;
            font-weight: bold;
            font-size: 1.1em;
        }

        .navigation ul li a.active {
            color: #FFD700;
        }

        /* Header */
        header {
            background-color: #007bff;
            color: white;
            padding: 20px;
            text-align: center;
        }

        /* Hero Section */
        .hero {
            height: 100vh;
            background: url('images/t2.jpg') no-repeat center center/cover;
            color: white;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            padding: 0 20px;
        }

        @keyframes fadeInUp {
            0% { opacity: 0; transform: translateY(40px); }
            100% { opacity: 1; transform: translateY(0); }
        }

        .hero h1, .hero p, .hero a {
            animation: fadeInUp 1s ease-out;
            animation-fill-mode: both;
        }

        .hero h1 {
            animation-delay: 0.3s;
            font-size: 4em;
            font-weight: bold;
            color: orange;
            text-shadow: 2px 2px 10px rgba(0,0,0,0.6);
        }

        .hero p {
            animation-delay: 0.6s;
            font-size: 1.5em;
            text-shadow: 1px 1px 5px rgba(0,0,0,0.5);
        }

        .hero a {
            animation-delay: 0.9s;
            background: #003366;
            padding: 12px 30px;
            border-radius: 8px;
            color: white;
            font-weight: bold;
            text-decoration: none;
            transition: background 0.3s ease, transform 0.3s ease;
            box-shadow: 0 4px 15px rgba(0, 123, 255, 0.4);
        }

        .hero a:hover {
            background: #0056b3;
            transform: scale(1.05);
        }

        /* Search Section */
        .section {
            padding: 60px 20px;
            text-align: center;
            background-color: #f7f7f7;
        }

        .section:nth-child(even) {
            background-color: #ffffff;
        }

        .section h2 {
            color: #003366;
            margin-bottom: 20px;
        }

        .section p {
            font-size: 1.1em;
            color: #333;
        }

        /* Form Styling */
        form {
            max-width: 600px;
            margin: 0 auto;
            padding: 20px;
            background-color: rgba(255, 255, 255, 0.8); /* Semi-transparent white background */
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
        }

        select, input[type="date"], button {
            padding: 10px;
            width: 200px;
            margin-right: 10px;
            border-radius: 5px;
            border: 1px solid #003366;
        }

        button {
            background-color: #007bff;
            color: white;
            cursor: pointer;
            border: none;
            padding: 12px 20px;
            font-size: 1em;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #0056b3;
        }

        /* Table Styling */
        table {
            width: 90%;
            margin: 20px auto;
            border-collapse: collapse;
            background: white;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ccc;
            text-align: center;
        }

        th {
            background-color: #003366;
            color: white;
        }
		/* Card Container */
		.card-container {
		    display: flex;
		    flex-wrap: wrap;
		    justify-content: center;
		    gap: 25px;
		    padding: 20px;
		    margin-top: 30px;
		    background-color: rgba(255, 255, 255, 0.1); /* Light overlay on bg image */
		    border-radius: 16px;
		}
		#all-schedules {
    	background-color: rgba(255, 255, 255, 0.05); /* Optional soft tint */
    	border-radius: 20px;
		}
			#all-schedules h2 {
	    font-size: 2em;
	    color: #ffffff; /* Golden heading */
	    margin-bottom: 30px;
	    text-shadow: 1px 1px 4px rgba(0, 0, 0, 0.4);
	    animation: fadeInTitle 1s ease-out;
	    letter-spacing: 1px;
	    text-align: center;
	}
		
		/* Card Styling */
		.schedule-card {
		    width: 300px;
		    background-color: #ffffff;
		    color: #333;
		    padding: 20px;
		    border-radius: 16px;
		    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
		    text-align: left;
		    transition: transform 0.3s ease, box-shadow 0.3s ease;
		    animation: fadeUpCard 0.6s ease-out forwards;
		    opacity: 0;
		}
		
		/* Animate each card with a delay */
		.schedule-card:nth-child(1) { animation-delay: 0.1s; }
		.schedule-card:nth-child(2) { animation-delay: 0.2s; }
		.schedule-card:nth-child(3) { animation-delay: 0.3s; }
		.schedule-card:nth-child(4) { animation-delay: 0.4s; }
		/* Add more nth-child rules if needed */
		
		.schedule-card:hover {
		    transform: translateY(-8px);
		    box-shadow: 0 12px 24px rgba(0, 0, 0, 0.2);
		}
		
		.schedule-card h3 {
		    margin-top: 0;
		    color: #003366;
		    font-size: 1.4em;
		    margin-bottom: 10px;
		}
		
		.schedule-card p {
		    margin: 6px 0;
		    font-size: 0.95em;
		    color: #444;
		}
		
		.schedule-card a {
		    display: inline-block;
		    margin-top: 12px;
		    padding: 10px 16px;
		    background-color: #003366;
		    color: #fff;
		    text-decoration: none;
		    border-radius: 6px;
		    font-weight: bold;
		    transition: background-color 0.3s ease;
		}
		
		.schedule-card a:hover {
		    background-color: #0056b3;
		}
		
		/* Animation */
		@keyframes fadeUpCard {
		    0% {
		        opacity: 0;
		        transform: translateY(40px);
		    }
		    100% {
		        opacity: 1;
		        transform: translateY(0);
		    }
		}
			
        /* Footer */
        footer {
            margin-top: 50px;
            padding: 15px;
            background: #003366;
            color: white;
            text-align: center;
        }
        /* Contact Section Styling */
		#contact {
		    padding: 60px 30px;
		    background-color: rgba(0, 51, 102, 0.9); /* Dark blue with opacity */
		    color: #ffffff;
		    text-align: center;
		    border-radius: 16px;
		    margin: 50px auto 0;
		    max-width: 1000px;
		    box-shadow: 0 8px 24px rgba(0, 0, 0, 0.2);
		}
		
		/* Contact Heading */
		#contact h2 {
		    font-size: 2em;
		    margin-bottom: 20px;
		    color: #FFD700; /* Gold for elegance */
		    text-shadow: 1px 1px 4px rgba(0,0,0,0.5);
		    animation: fadeInTitle 1s ease-out;
		}
		
		/* Contact Paragraphs */
		#contact p {
		    font-size: 1.1em;
		    margin: 10px 0;
		    color: #f1f1f1;
		}
		
		/* Fade In Animation (reuse) */
		@keyframes fadeInTitle {
		    from {
		        opacity: 0;
		        transform: translateY(-20px);
		    }
		    to {
		        opacity: 1;
		        transform: translateY(0);
		    }
		}
        
    </style>
</head>
<body>

<%@ include file="header.jsp" %>

<!-- Hero Section -->
<div class="hero">
    <h1>Welcome to Train Reservation System</h1>
    <p>Plan and book your railway journey with confidence.</p>
    <a href="#all-schedules">Explore Trains</a>
</div>



<!-- All Train Schedules Section -->
<div class="section" id="all-schedules">
    <h2>All Train Schedules</h2>
    <div class="card-container">
        <% if (allSchedules != null && !allSchedules.isEmpty()) {
            for (Schedule s : allSchedules) {
        %>
            <div class="schedule-card">
                <h3><%= s.getTrainId() %></h3>
                <p><strong>Route:</strong> <%= s.getRouteFrom() %> → <%= s.getRouteTo() %></p>
                <p><strong>Departure:</strong> <%= s.getDepartureTime() %></p>
                <p><strong>Arrival:</strong> <%= s.getArrivalTime() %></p>
                <p><strong>Schedule ID:</strong> <%= s.getScheduleId() %></p>
                <% if (email != null) { %>
                    <a href="booking.jsp?scheduleId=<%= s.getScheduleId() %>">Book Now</a>
                <% } else { %>
                    <a href="login.jsp">Login to Book</a>
                <% } %>
            </div>
        <% }} else { %>
            <p>No train schedules available at the moment.</p>
        <% } %>
    </div>
</div>
<!-- Contact Section -->
<div class="section" id="contact">
    <h2>Contact Us</h2>
    <p>Email: support@trainreserve.com</p>
    <p>Phone: +94 77 123 4567</p>
    <p>Location: Colombo, Sri Lanka</p>
</div>

<%@ include file="footer.jsp" %>

</body>
</html>
