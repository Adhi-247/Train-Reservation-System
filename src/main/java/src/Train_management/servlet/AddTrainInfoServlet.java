package src.Train_management.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import src.Train_management.model.TrainInfo;
import src.Train_management.dao.TrainInfoDAO;

public class AddTrainInfoServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        TrainInfo train = new TrainInfo();
        train.setName(request.getParameter("name"));
        train.setType(request.getParameter("type"));
        train.setCapacity(Integer.parseInt(request.getParameter("capacity")));
        train.setAmenities(request.getParameter("amenities"));
        train.setMaintenanceStatus(request.getParameter("maintenanceStatus"));

        TrainInfoDAO dao = new TrainInfoDAO();
        boolean success = dao.addTrain(train);

        if (success) {
            response.sendRedirect("train-info-management.jsp");
        } else {
            response.getWriter().println("Failed to add train.");
        }
    }
}
