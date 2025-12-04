package src.Booking.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import src.Booking.dao.BookingDAO;

import java.io.IOException;

public class AdminCancelBookingServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int bookingId = Integer.parseInt(request.getParameter("bookingId"));
            BookingDAO dao = new BookingDAO();

            boolean success = dao.cancelBookingAdmin(bookingId);

            if (success) {
                // Optionally store success message in session if needed
                request.getSession().setAttribute("message", "Booking cancelled successfully.");
            } else {
                request.getSession().setAttribute("message", "Failed to cancel booking.");
            }

            // Redirect to AdminBookingServlet (which loads the bookings)
            response.sendRedirect("AdminBookingServlet");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error cancelling booking.");
        }
    }
}
