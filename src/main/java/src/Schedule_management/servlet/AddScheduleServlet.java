package src.Schedule_management.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import java.util.List;
import java.util.ArrayList;
import src.Schedule_management.model.Schedule;
import src.Schedule_management.dao.ScheduleDAO;

public class AddScheduleServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Create a new Schedule object
        Schedule s = new Schedule();
        
        // Set basic schedule details from the form
        s.setTrainId(request.getParameter("trainId"));
        s.setRouteFrom(request.getParameter("routeFrom"));
        s.setRouteTo(request.getParameter("routeTo"));
        s.setDepartureTime(request.getParameter("departureTime"));
        s.setArrivalTime(request.getParameter("arrivalTime"));
        
        // Use the correct 'setFrequency' method instead of 'setDays'
        s.setFrequency(request.getParameter("frequency"));  // Updated 'days' to 'frequency'

        // Parse available seats as an integer (e.g., "100")
        String availableSeatsStr = request.getParameter("availableSeats"); // e.g., "100"
        int availableSeats = Integer.parseInt(availableSeatsStr);  // Convert to integer
        s.setAvailableSeats(availableSeats); // Set the number of available seats to the schedule

        // Call the DAO to add the schedule to the database
        boolean isAdded = new ScheduleDAO().addSchedule(s);
        
        // Redirect the user to the schedule management page after successful addition
        if (isAdded) {
            response.sendRedirect("schedule-management.jsp");
        } else {
            request.setAttribute("errorMessage", "Failed to add schedule");
            request.getRequestDispatcher("schedule-management.jsp").forward(request, response);
        }
    }


    // Helper method to parse seat class data from a string (e.g., "3rd Class: 100, 2nd Class: 50")
    private Map<String, Integer> parseSeatClasses(String seatClassesStr) {
        Map<String, Integer> seatClasses = new HashMap<>();
        
        if (seatClassesStr != null && !seatClassesStr.isEmpty()) {
            String[] classEntries = seatClassesStr.split(",");  // Split by commas to separate classes
            for (String entry : classEntries) {
                String[] classParts = entry.split(":");  // Split by colon to separate class name and seat count
                if (classParts.length == 2) {
                    String className = classParts[0].trim();
                    int seatCount = Integer.parseInt(classParts[1].trim());
                    seatClasses.put(className, seatCount);
                }
            }
        }
        
        return seatClasses;
    }

    // Helper method to parse available seats (e.g., "1,2,3,4")
    private List<Integer> parseAvailableSeats(String availableSeatsStr) {
        List<Integer> availableSeats = new ArrayList<>();
        
        if (availableSeatsStr != null && !availableSeatsStr.isEmpty()) {
            String[] seatNumbers = availableSeatsStr.split(",");  // Split by commas to get individual seat numbers
            for (String seat : seatNumbers) {
                availableSeats.add(Integer.parseInt(seat.trim()));  // Parse each seat and add to the list
            }
        }
        
        return availableSeats;
    }
}
