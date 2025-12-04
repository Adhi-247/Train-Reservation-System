package src.User_management.servlet;

import src.User_management.dao.PassengerDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import src.User_management.model.Passenger;

import java.io.IOException;

@WebServlet("/RegisterPassengerServlet")
public class RegisterPassengerServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Passenger p = new Passenger();
        p.setName(request.getParameter("name"));
        p.setEmail(request.getParameter("email"));
        p.setPassword(request.getParameter("password"));

        PassengerDAO dao = new PassengerDAO();
        if (dao.register(p)) {
            response.sendRedirect("login.jsp");
        } else {
            response.getWriter().println("Registration failed. Try again.");
        }
    }
}
