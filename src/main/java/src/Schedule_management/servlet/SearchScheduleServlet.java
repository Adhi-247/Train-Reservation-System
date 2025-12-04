package src.Schedule_management.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import src.utils.DBConnection;

public class SearchScheduleServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String from = request.getParameter("from");
        String to = request.getParameter("to");
        List<String[]> result = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT s.schedule_id, s.train_id, s.route_from, s.route_to, s.departure_time, s.arrival_time " +
                         "FROM train_schedule s WHERE s.route_from=? AND s.route_to=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, from);
            ps.setString(2, to);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                result.add(new String[] {
                    rs.getString("schedule_id"),
                    rs.getString("train_id"),
                    rs.getString("route_from"),
                    rs.getString("route_to"),
                    rs.getString("departure_time"),
                    rs.getString("arrival_time")
                });
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("schedules", result);
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}
