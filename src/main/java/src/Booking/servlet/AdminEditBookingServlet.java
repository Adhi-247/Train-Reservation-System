package src.Booking.servlet;

import src.Booking.dao.BookingDAO;
import src.Booking.model.Booking;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AdminEditBookingServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int bookingId = Integer.parseInt(request.getParameter("bookingId"));
        BookingDAO dao = new BookingDAO();
        Booking booking = dao.getBookingById(bookingId);

        request.setAttribute("booking", booking);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/admin-edit-booking.jsp");
        dispatcher.forward(request, response);
    }
}
