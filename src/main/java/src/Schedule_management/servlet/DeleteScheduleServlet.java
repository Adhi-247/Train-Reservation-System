package src.Schedule_management.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import src.Schedule_management.dao.ScheduleDAO;

public class DeleteScheduleServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("scheduleId"));
        new ScheduleDAO().deleteSchedule(id);
        response.sendRedirect("schedule-management.jsp");
    }
}
