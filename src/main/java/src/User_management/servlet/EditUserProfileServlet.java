package src.User_management.servlet;

import src.User_management.dao.PassengerDAO;
import src.User_management.model.Passenger;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/EditUserProfileServlet")
public class EditUserProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get the user id from the request (passed as a query parameter)
        String idStr = request.getParameter("id");
        
        if (idStr != null) {
            // Convert the id from String to int
            int id = Integer.parseInt(idStr);

            // Get the passenger details from the database using the id
            PassengerDAO passengerDAO = new PassengerDAO();
            Passenger passenger = passengerDAO.getPassengerById(id);

            if (passenger != null) {
                // Pass the passenger object to the edit page
                request.setAttribute("passenger", passenger);
                request.getRequestDispatcher("edit-user-profile.jsp").forward(request, response);
            } else {
                // If no passenger found, redirect to login page
                response.sendRedirect("login.jsp");
            }
        } else {
            // If no id parameter is found in the request, redirect to login page
            response.sendRedirect("login.jsp");
        }
    }
}
