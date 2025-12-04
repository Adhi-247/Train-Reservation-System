package src.Train_management.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import src.Train_management.model.TrainInfo;
import src.Train_management.dao.TrainInfoDAO;

public class EditTrainInfoServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String trainId = request.getParameter("trainId");
        TrainInfoDAO dao = new TrainInfoDAO();
        TrainInfo train = dao.getTrainById(trainId);
        request.setAttribute("train", train);
        RequestDispatcher rd = request.getRequestDispatcher("edit-train-info.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        TrainInfo train = new TrainInfo();
        train.setTrainId(request.getParameter("trainId"));
        train.setName(request.getParameter("name"));
        train.setType(request.getParameter("type"));
        train.setCapacity(Integer.parseInt(request.getParameter("capacity")));
        train.setAmenities(request.getParameter("amenities"));
        train.setMaintenanceStatus(request.getParameter("maintenanceStatus"));

        TrainInfoDAO dao = new TrainInfoDAO();
        boolean success = dao.updateTrain(train);
        if (success) {
            response.sendRedirect("train-info-management.jsp");
        } else {
            response.getWriter().println("Failed to update train info.");
        }
    }
}
