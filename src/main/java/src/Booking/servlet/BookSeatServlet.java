package src.Booking.servlet;

import src.Booking.dao.BookingDAO;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class BookSeatServlet extends HttpServlet {

    // Process the booking when the user confirms their seat
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String passengerEmail = "user@example.com";  // Get from session or form
        int scheduleId = Integer.parseInt(request.getParameter("scheduleId"));
        int seatNumber = Integer.parseInt(request.getParameter("seatNumber"));

        BookingDAO bookingDAO = new BookingDAO();
        boolean bookingSuccess = bookingDAO.bookSeat(passengerEmail, scheduleId, seatNumber);

        if (bookingSuccess) {
            response.sendRedirect("bookingConfirmation.jsp");
        } else {
            response.sendRedirect("errorPage.jsp");  // Redirect to an error page if booking fails
        }
    }
}
