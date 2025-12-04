package src.User_management.servlet;

import src.User_management.model.Passenger;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import src.User_management.dao.PassengerDAO;

import java.io.IOException;
import java.util.List;

@WebServlet("/AdminPassengerListServlet")
public class AdminPassengerListServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        PassengerDAO dao = new PassengerDAO();
        List<Passenger> passengers = dao.getAllPassengers();
        request.setAttribute("passengers", passengers);
        request.getRequestDispatcher("admin-passenger-list.jsp").forward(request, response);
    }
}

