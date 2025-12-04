package src.Schedule_management.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import src.Schedule_management.dao.ScheduleDAO;
import src.Schedule_management.model.Schedule;

public class EditScheduleServlet extends HttpServlet {

    // Handle GET request for editing a schedule
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("scheduleId"));
        
        // Fetch schedule details
        Schedule schedule = new ScheduleDAO().getScheduleById(id);
        
        // Set schedule as a request attribute for the edit form
        request.setAttribute("schedule", schedule);
        
        // Forward to the JSP page where the user can edit the schedule
        request.getRequestDispatcher("edit-schedule.jsp").forward(request, response);
    }

    // Handle POST request to update an existing schedule
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Schedule s = new Schedule();
        
        // Set the schedule details from the form
        s.setScheduleId(Integer.parseInt(request.getParameter("scheduleId")));
        s.setTrainId(request.getParameter("trainId"));
        s.setRouteFrom(request.getParameter("routeFrom"));
        s.setRouteTo(request.getParameter("routeTo"));
        s.setDepartureTime(request.getParameter("departureTime"));
        s.setArrivalTime(request.getParameter("arrivalTime"));
        
        // Set 'frequency' instead of 'days'
        s.setFrequency(request.getParameter("frequency"));  // Updated 'days' to 'frequency'

        // Parse available seats as an integer (e.g., "100")
        String availableSeatsStr = request.getParameter("availableSeats");  // e.g., "100"
        int availableSeats = Integer.parseInt(availableSeatsStr);  // Convert to integer
        s.setAvailableSeats(availableSeats); // Set the available seats to the schedule
        
        // Update the schedule in the database
        boolean isUpdated = new ScheduleDAO().updateSchedule(s);

        // Redirect to the schedule management page after successful update
        if (isUpdated) {
            response.sendRedirect("schedule-management.jsp");
        } else {
            request.setAttribute("errorMessage", "Failed to update schedule");
            request.getRequestDispatcher("edit-schedule.jsp").forward(request, response);
        }
    }
}
