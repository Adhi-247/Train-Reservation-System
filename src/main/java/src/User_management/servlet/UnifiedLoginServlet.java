package src.User_management.servlet;

import src.User_management.dao.PassengerDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/UnifiedLoginServlet")
public class UnifiedLoginServlet extends HttpServlet {
    private static final String ADMIN_EMAIL = "admin@gmail.com";
    private static final String ADMIN_PASSWORD = "admin";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Admin login
        if (ADMIN_EMAIL.equals(email) && ADMIN_PASSWORD.equals(password)) {
            HttpSession session = request.getSession();
            session.setAttribute("admin", email);
            response.sendRedirect("admin-dashboard.jsp");
            return;
        }

        // Passenger login
        PassengerDAO dao = new PassengerDAO();
        if (dao.login(email, password)) {
            HttpSession session = request.getSession();
            session.setAttribute("email", email);
            response.sendRedirect("welcome.jsp");
        } else {
            response.getWriter().println("Login failed. Invalid credentials.");
        }
    }
}
