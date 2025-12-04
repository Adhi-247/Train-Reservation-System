package src.Booking.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import src.Booking.dao.BookingDAO;

import java.io.IOException;

public class CancelBookingServlet extends HttpServlet {

    // This method will cancel a booking
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int bookingId = Integer.parseInt(request.getParameter("bookingId"));

        BookingDAO bookingDAO = new BookingDAO();
        boolean isCancelled = bookingDAO.cancelBooking(bookingId);

        if (isCancelled) {
            // Redirect to booking page after cancellation
            response.sendRedirect("view-bookings.jsp");
        } else {
            // Redirect to error page if cancellation fails
            response.sendRedirect("errorPage.jsp");
        }
    }
}
