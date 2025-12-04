package src.User_management.servlet;

import src.User_management.dao.PassengerDAO;
import src.User_management.model.Passenger;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/UpdateUserProfileServlet")
public class UpdateUserProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Retrieve form data
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String telephone = request.getParameter("telephone");
        String address = request.getParameter("address");

        // Create a new Passenger object with updated data
        Passenger updatedPassenger = new Passenger();
        updatedPassenger.setId(id);
        updatedPassenger.setName(name);
        updatedPassenger.setTelephone(telephone);
        updatedPassenger.setAddress(address);

        // Create PassengerDAO object to interact with the database
        PassengerDAO passengerDAO = new PassengerDAO();

        // Update the passenger data in the database
        boolean isUpdated = passengerDAO.updateUserProfile(updatedPassenger); // Use the renamed method

        if (isUpdated) {
            // Redirect to the view profile page after successful update
            response.sendRedirect("view-user-profile.jsp?id=" + id);
        } else {
            // If update fails, show error
            response.sendRedirect("edit-user-profile.jsp?id=" + id + "&error=true");
        }
    }
}
