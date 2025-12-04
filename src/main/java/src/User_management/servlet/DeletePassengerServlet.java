package src.User_management.servlet;


import src.User_management.*;
import src.User_management.dao.PassengerDAO;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/DeletePassengerServlet")
public class DeletePassengerServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        PassengerDAO dao = new PassengerDAO();
        dao.deletePassenger(id);
        response.sendRedirect("AdminPassengerListServlet");
    }
}
