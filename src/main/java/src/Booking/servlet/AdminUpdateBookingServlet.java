package src.Booking.servlet;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;
import java.sql.Date;
import src.Booking.dao.BookingDAO;
import src.Booking.model.Booking;

public class AdminUpdateBookingServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int bookingId = Integer.parseInt(request.getParameter("bookingId"));
            int scheduleId = Integer.parseInt(request.getParameter("scheduleId"));
            int seatNumber = Integer.parseInt(request.getParameter("seatNumber"));
            Date bookingDate = Date.valueOf(request.getParameter("bookingDate"));

            Booking booking = new Booking();
            booking.setBookingId(bookingId);
            booking.setScheduleId(scheduleId);
            booking.setSeatNumber(seatNumber);
            booking.setBookingDate(bookingDate);

            BookingDAO dao = new BookingDAO();
            boolean success = dao.updateBooking(booking);

            if (success) {
                response.sendRedirect("AdminBookingServlet");
            } else {
                request.setAttribute("message", "Update failed.");
                request.getRequestDispatcher("/AdminBookingServlet").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "Error occurred.");
            request.getRequestDispatcher("/AdminBookingServlet").forward(request, response);
        }
    }
}
