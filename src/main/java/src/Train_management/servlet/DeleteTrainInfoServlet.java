package src.Train_management.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import src.Train_management.dao.TrainInfoDAO;

public class DeleteTrainInfoServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String trainId = request.getParameter("trainId");
        TrainInfoDAO dao = new TrainInfoDAO();

        boolean success = dao.deleteTrain(trainId);
        if (success) {
            response.sendRedirect("train-info-management.jsp");
        } else {
            response.getWriter().println("Failed to delete train.");
        }
    }
}