package src.Booking.servlet;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import src.Booking.dao.BookingDAO;
import src.Schedule_management.dao.ScheduleDAO;
import src.Schedule_management.model.Schedule;
import src.Booking.model.Booking;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/ShowAvailableSeatsServlet")
public class ShowAvailableSeatsServlet extends HttpServlet {

    // This will show available seats for a given schedule
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get the scheduleId from the request
        int scheduleId = Integer.parseInt(request.getParameter("scheduleId"));

        // Fetch the schedule details using the ScheduleDAO
        ScheduleDAO scheduleDAO = new ScheduleDAO();
        Schedule schedule = scheduleDAO.getScheduleById(scheduleId);

        // Fetch available seats for the schedule
        BookingDAO bookingDAO = new BookingDAO();
        List<Integer> availableSeats = bookingDAO.getAvailableSeats(scheduleId);

        // Set the available seats and schedule details as request attributes
        request.setAttribute("schedule", schedule);
        request.setAttribute("availableSeats", availableSeats);

        // Forward to the JSP page to display available seats
        RequestDispatcher dispatcher = request.getRequestDispatcher("/showAvailableSeats.jsp");
        dispatcher.forward(request, response);
    }

    // This method will handle the seat booking process
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Log to confirm the method is triggered
        System.out.println("doGet method triggered");

        int scheduleId = Integer.parseInt(request.getParameter("scheduleId"));
        int seatNumber = Integer.parseInt(request.getParameter("seatNumber"));
        String passengerEmail = (String) request.getSession().getAttribute("email");  // Get email from session

        // Check if the parameters are received correctly
        System.out.println("scheduleId: " + scheduleId);
        System.out.println("seatNumber: " + seatNumber);

        // Create a booking object
        Booking booking = new Booking();
        booking.setPassengerEmail(passengerEmail);
        booking.setScheduleId(scheduleId);
        booking.setSeatNumber(seatNumber);
        booking.setBookingDate(new Date(System.currentTimeMillis()));

        // Book the seat using BookingDAO
        BookingDAO bookingDAO = new BookingDAO();
        boolean isBooked = bookingDAO.bookSeat(passengerEmail, scheduleId, seatNumber);

        if (isBooked) {
            // Redirect to booking confirmation page if booking is successful
            response.sendRedirect("bookingConfirmation.jsp");
        } else {
            // Log failure and redirect to error page
            System.out.println("Booking failed");
            response.sendRedirect("errorPage.jsp");
        }
    }

}
