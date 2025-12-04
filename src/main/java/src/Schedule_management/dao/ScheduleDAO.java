package src.Schedule_management.dao;

import java.sql.*;
import java.util.*;

import src.Booking.dao.BookingDAO;
import src.Schedule_management.model.Schedule;
import src.utils.DBConnection;

public class ScheduleDAO {

 // Add a new schedule to the database
    public boolean addSchedule(Schedule s) {
        try (Connection con = DBConnection.getConnection()) {
            String sql = "INSERT INTO train_schedule (train_id, route_from, route_to, departure_time, arrival_time, frequency, available_seats) VALUES (?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, s.getTrainId());
            ps.setString(2, s.getRouteFrom());
            ps.setString(3, s.getRouteTo());
            ps.setString(4, s.getDepartureTime());
            ps.setString(5, s.getArrivalTime());
            ps.setString(6, s.getFrequency());
            ps.setInt(7, s.getAvailableSeats());  // Insert available seats directly as an integer

            int affectedRows = ps.executeUpdate();
            
            if (affectedRows > 0) {
                // Get the generated schedule ID
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) {
                    int scheduleId = rs.getInt(1); // Get the auto-generated schedule ID
                    // No need to insert seat classes, just work with available seats.
                }
            }
            return affectedRows > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }



    // Get schedule details by schedule_id
    public Schedule getScheduleById(int id) {
        Schedule schedule = null;
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT * FROM train_schedule WHERE schedule_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                schedule = new Schedule();
                schedule.setScheduleId(rs.getInt("schedule_id"));
                schedule.setTrainId(rs.getString("train_id"));
                schedule.setRouteFrom(rs.getString("route_from"));
                schedule.setRouteTo(rs.getString("route_to"));
                schedule.setDepartureTime(rs.getString("departure_time"));
                schedule.setArrivalTime(rs.getString("arrival_time"));
                schedule.setFrequency(rs.getString("frequency"));
                schedule.setAvailableSeats(rs.getInt("available_seats"));  // Fetch available seats from the train_schedule table
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return schedule;
    }
    
    
 // Get all schedules
 	public List<Schedule> getAllSchedules() {
 	    List<Schedule> schedules = new ArrayList<>();
 	    String query = "SELECT * FROM train_schedule";

 	    try (Connection connection = DBConnection.getConnection();
 	         Statement stmt = connection.createStatement()) {

 	        ResultSet resultSet = stmt.executeQuery(query);
 	        while (resultSet.next()) {
 	            Schedule schedule = new Schedule();
 	            schedule.setScheduleId(resultSet.getInt("schedule_id"));
 	            schedule.setTrainId(resultSet.getString("train_id"));
 	            schedule.setRouteFrom(resultSet.getString("route_from"));
 	            schedule.setRouteTo(resultSet.getString("route_to"));
 	            schedule.setDepartureTime(resultSet.getString("departure_time"));
 	            schedule.setArrivalTime(resultSet.getString("arrival_time"));
 	            schedule.setFrequency(resultSet.getString("frequency")); 
 	            schedule.setAvailableSeats(resultSet.getInt("available_seats")); 

 	            schedules.add(schedule);
 	        }
 	    } catch (SQLException e) {
 	        e.printStackTrace();
 	    }
 	    return schedules;
 	}



    // Update an existing schedule
    public boolean updateSchedule(Schedule s) {
        try (Connection con = DBConnection.getConnection()) {
            String sql = "UPDATE train_schedule SET train_id = ?, route_from = ?, route_to = ?, departure_time = ?, arrival_time = ?, frequency = ?, available_seats = ? WHERE schedule_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, s.getTrainId());
            ps.setString(2, s.getRouteFrom());
            ps.setString(3, s.getRouteTo());
            ps.setString(4, s.getDepartureTime());
            ps.setString(5, s.getArrivalTime());
            ps.setString(6, s.getFrequency());
            ps.setInt(7, s.getAvailableSeats());  // Update available seats
            ps.setInt(8, s.getScheduleId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    
    // Delete a schedule based on schedule_id
    public boolean deleteSchedule(int id) {
        try (Connection con = DBConnection.getConnection()) {
            String sql = "DELETE FROM train_schedule WHERE schedule_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Get available seats for a schedule
    public List<Integer> getAvailableSeats(int scheduleId) {
        // Assume each schedule has 100 seats (you can change this logic if needed)
        List<Integer> availableSeats = new ArrayList<>();
        List<Integer> bookedSeats = new BookingDAO().getBookedSeats(scheduleId);
        
        // Assume total 100 seats, seat numbers 1 to 100
        for (int i = 1; i <= 100; i++) {
            if (!bookedSeats.contains(i)) {
                availableSeats.add(i);
            }
        }
        return availableSeats;
    }
    // Fetch all distinct stations (route_from and route_to) from train_schedule table
    public List<String> getAllStations() {
        List<String> stations = new ArrayList<>();
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT DISTINCT route_from FROM train_schedule";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                stations.add(rs.getString("route_from"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return stations;
    }
 // Method to book a seat
    public boolean bookSeat(int scheduleId, int seatNumber) {
        try (Connection con = DBConnection.getConnection()) {
            // Fetch the current available seats for the schedule
            String query = "SELECT available_seats FROM train_schedule WHERE schedule_id = ?";
            PreparedStatement stmt = con.prepareStatement(query);
            stmt.setInt(1, scheduleId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                String availableSeatsStr = rs.getString("available_seats");
                System.out.println("Available seats: " + availableSeatsStr);

                if (availableSeatsStr != null && !availableSeatsStr.isEmpty()) {
                    String[] seats = availableSeatsStr.split(",");
                    System.out.println("Seats before booking: " + Arrays.toString(seats));

                    StringBuilder updatedSeats = new StringBuilder();
                    boolean seatFound = false;

                    // Remove the booked seat from the available seats list
                    for (String seat : seats) {
                        if (Integer.parseInt(seat.trim()) == seatNumber) {
                            seatFound = true; // Found the seat, do not add it back to the list
                            System.out.println("Booking seat: " + seatNumber);
                        } else {
                            updatedSeats.append(seat.trim()).append(",");
                        }
                    }

                    // If the seat was found, update the available seats
                    if (seatFound) {
                        // Remove the trailing comma
                        if (updatedSeats.length() > 0) {
                            updatedSeats.deleteCharAt(updatedSeats.length() - 1);
                        }

                        // Update the available seats in the database
                        String updateQuery = "UPDATE train_schedule SET available_seats = ? WHERE schedule_id = ?";
                        PreparedStatement updateStmt = con.prepareStatement(updateQuery);
                        updateStmt.setString(1, updatedSeats.toString());
                        updateStmt.setInt(2, scheduleId);

                        int rowsUpdated = updateStmt.executeUpdate();
                        if (rowsUpdated > 0) {
                            System.out.println("Successfully booked the seat.");
                            return true;
                        } else {
                            System.out.println("Failed to update available seats.");
                        }
                    } else {
                        System.out.println("Seat number " + seatNumber + " is not available.");
                    }
                }
            }
        } catch (SQLException e) {
            System.out.println("Error: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }



}
