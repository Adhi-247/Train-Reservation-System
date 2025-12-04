package src.User_management.servlet;


import src.User_management.dao.PassengerDAO;
import src.User_management.model.Passenger;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/EditPassengerServlet")
public class EditPassengerServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        PassengerDAO dao = new PassengerDAO();
        Passenger p = dao.getPassengerById(id);
        request.setAttribute("passenger", p);
        request.getRequestDispatcher("edit-passenger.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Passenger p = new Passenger();
        p.setId(Integer.parseInt(request.getParameter("id")));
        p.setName(request.getParameter("name"));
        p.setEmail(request.getParameter("email"));
        p.setPassword(request.getParameter("password"));

        PassengerDAO dao = new PassengerDAO();
        dao.updatePassenger(p);
        response.sendRedirect("AdminPassengerListServlet");
    }
}

