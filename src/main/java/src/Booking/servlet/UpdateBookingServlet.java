package src.Booking.servlet;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import src.Booking.dao.BookingDAO;
import java.io.IOException;
import java.util.logging.*;

public class UpdateBookingServlet extends HttpServlet {
    
    // Logger for debugging
    private static final Logger logger = Logger.getLogger(UpdateBookingServlet.class.getName());

    // Show the update form with current booking details
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String bookingId = request.getParameter("bookingId");

        // Log the booking ID to see if it's being passed correctly
        logger.info("Received bookingId: " + bookingId);

        if (bookingId == null) {
            response.sendRedirect("errorPage.jsp");
            return;
        }

        // Get the current booking details from the database
        BookingDAO dao = new BookingDAO();
        String[] bookingDetails = dao.getBookingDetails(bookingId);

        // If booking details are found
        if (bookingDetails != null) {
            request.setAttribute("bookingDetails", bookingDetails);
            RequestDispatcher dispatcher = request.getRequestDispatcher("updateBookingForm.jsp");
            dispatcher.forward(request, response);
        } else {
            // Log if no booking was found
            logger.severe("No booking found with ID: " + bookingId);
            response.sendRedirect("errorPage.jsp");
        }
    }

    // Handle the form submission to update booking
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String bookingId = request.getParameter("bookingId");
        String newSeatNumber = request.getParameter("newSeatNumber");

        // Log the parameters received
        logger.info("Booking ID: " + bookingId + " New Seat: " + newSeatNumber);

        // Validate parameters
        if (bookingId == null || newSeatNumber == null) {
            logger.severe("Invalid parameters: bookingId or newSeatNumber is null");
            response.sendRedirect("errorPage.jsp");
            return;
        }

        // Update the booking in the database
        BookingDAO dao = new BookingDAO();
        boolean isUpdated = dao.updateSeatNumber(bookingId, newSeatNumber);

        if (isUpdated) {
            logger.info("Booking updated successfully");
            response.sendRedirect("view-bookings.jsp");
        } else {
            logger.severe("Failed to update booking");
            response.sendRedirect("errorPage.jsp");
        }
    }
}
