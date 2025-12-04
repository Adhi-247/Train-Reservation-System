package src.User_management.servlet;

import src.User_management.dao.PassengerDAO;
import src.User_management.model.Passenger;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/ViewProfileServlet")
public class ViewProfileServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        String email = (session != null) ? (String) session.getAttribute("email") : null;

        if (email == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        PassengerDAO dao = new PassengerDAO();
        Passenger passenger = dao.getPassengerByEmail(email);

        request.setAttribute("passenger", passenger);
        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }
}
