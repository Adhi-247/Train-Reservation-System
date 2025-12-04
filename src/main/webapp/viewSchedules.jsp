<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Available Schedules</title>
</head>
<body>
    <h2>Available Train Schedules</h2>
    <table border="1">
        <thead>
            <tr>
                <th>Train ID</th>
                <th>Route</th>
                <th>Departure Time</th>
                <th>Arrival Time</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="schedule" items="${schedules}">
                <tr>
                    <td>${schedule.trainId}</td>
                    <td>${schedule.routeFrom} to ${schedule.routeTo}</td>
                    <td>${schedule.departureTime}</td>
                    <td>${schedule.arrivalTime}</td>
                    <td>
                        <form action="ViewAvailableSeatsServlet" method="post">
                            <input type="hidden" name="scheduleId" value="${schedule.scheduleId}" />
                            <input type="submit" value="View Available Seats" />
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>
