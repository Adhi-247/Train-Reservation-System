package src.Booking.dao;

import src.Booking.model.Booking;
import src.utils.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

public class BookingDAO {

	public List<String[]> getUserBookings(String email) {
	    List<String[]> bookings = new ArrayList<>();
	    String query = "SELECT b.booking_id, b.passenger_email, s.train_id, s.route_from, s.route_to, b.seat_number, b.booking_date " +
	                   "FROM train_reservation.bookings b " +
	                   "JOIN train_schedule s ON b.schedule_id = s.schedule_id " +
	                   "WHERE b.passenger_email = ?";

	    try (Connection connection = DBConnection.getConnection();
	         PreparedStatement stmt = connection.prepareStatement(query)) {

	        stmt.setString(1, email);
	        ResultSet resultSet = stmt.executeQuery();

	        while (resultSet.next()) {
	            String[] booking = new String[7];
	            booking[0] = resultSet.getString("booking_id");
	            booking[1] = resultSet.getString("train_id");
	            booking[2] = resultSet.getString("seat_number");
	            booking[3] = resultSet.getString("route_from");
	            booking[4] = resultSet.getString("route_to");
	            booking[5] = resultSet.getString("booking_date");
	            bookings.add(booking);
	        }
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    return bookings;
	}


    // Get booked seats for a particular schedule
    public List<Integer> getBookedSeats(int scheduleId) {
        List<Integer> bookedSeats = new ArrayList<>();
        String query = "SELECT seat_number FROM train_reservation.bookings WHERE schedule_id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement stmt = connection.prepareStatement(query)) {

            stmt.setInt(1, scheduleId);
            ResultSet resultSet = stmt.executeQuery();

            while (resultSet.next()) {
                bookedSeats.add(resultSet.getInt("seat_number"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookedSeats;
    }

    // Method for booking a ticket
    public boolean bookTicket(Booking booking) {
        Connection connection = DBConnection.getConnection();
        String query = "INSERT INTO train_reservation.bookings (passenger_email, schedule_id, seat_number, booking_date) VALUES (?, ?, ?, ?)";

        try (PreparedStatement stmt = connection.prepareStatement(query)) {
            stmt.setString(1, booking.getPassengerEmail());
            stmt.setInt(2, booking.getScheduleId());
            stmt.setInt(3, booking.getSeatNumber());
            stmt.setDate(4, booking.getBookingDate());

            int rowsInserted = stmt.executeUpdate();
            return rowsInserted > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Get available seats for a particular schedule
    public List<Integer> getAvailableSeats(int scheduleId) {
        List<Integer> availableSeats = new ArrayList<>();
        String query = "SELECT seat_number FROM train_reservation.bookings WHERE schedule_id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(query)) {

            statement.setInt(1, scheduleId);
            ResultSet resultSet = statement.executeQuery();

            // Store all booked seats
            List<Integer> bookedSeats = new ArrayList<>();
            while (resultSet.next()) {
                bookedSeats.add(resultSet.getInt("seat_number"));
            }

            // Assuming the seats range from 1 to 50 (for example), adjust as necessary
            for (int i = 1; i <= 30; i++) {
                if (!bookedSeats.contains(i)) {
                    availableSeats.add(i);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return availableSeats;
    }

    // Book a seat
    public boolean bookSeat(String passengerEmail, int scheduleId, int seatNumber) {
        String query = "INSERT INTO train_reservation.bookings (passenger_email, schedule_id, seat_number, booking_date) VALUES (?, ?, ?, ?)";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(query)) {
            statement.setString(1, passengerEmail);
            statement.setInt(2, scheduleId);
            statement.setInt(3, seatNumber);
            statement.setDate(4, new java.sql.Date(System.currentTimeMillis()));

            int result = statement.executeUpdate();

            return result > 0;  // If the row was inserted successfully
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    public boolean cancelBooking(int bookingId) {
        String query = "DELETE FROM train_reservation.bookings WHERE booking_id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement stmt = connection.prepareStatement(query)) {

            stmt.setInt(1, bookingId);
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
 // Method to cancel booking for an admin (without checking passenger email)
    public boolean cancelBookingAdmin(int bookingId) {
        String query = "DELETE FROM bookings WHERE booking_id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement stmt = connection.prepareStatement(query)) {

            stmt.setInt(1, bookingId);  // Set the booking ID

            int rowsDeleted = stmt.executeUpdate();  // Execute the delete query
            return rowsDeleted > 0;  // Return true if the booking was deleted
        } catch (SQLException e) {
            e.printStackTrace();
            return false;  // Return false if an error occurred
        }
    }
    // Fetch booking details for a given booking ID
    public String[] getBookingDetails(String bookingId) {
        String[] bookingDetails = null;
        String query = "SELECT booking_id, train_id, seat_number, route_from, route_to, departure_time FROM bookings WHERE booking_id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement stmt = connection.prepareStatement(query)) {
            
            stmt.setString(1, bookingId);
            ResultSet resultSet = stmt.executeQuery();

            if (resultSet.next()) {
                bookingDetails = new String[6];
                bookingDetails[0] = resultSet.getString("booking_id");
                bookingDetails[1] = resultSet.getString("train_id");
                bookingDetails[2] = resultSet.getString("seat_number");
                bookingDetails[3] = resultSet.getString("route_from");
                bookingDetails[4] = resultSet.getString("route_to");
                bookingDetails[5] = resultSet.getString("departure_time");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return bookingDetails;
    }

    // Update the seat number for a specific booking ID
    public boolean updateSeatNumber(String bookingId, String newSeatNumber) {
        String query = "UPDATE bookings SET seat_number = ? WHERE booking_id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement stmt = connection.prepareStatement(query)) {
            
            stmt.setString(1, newSeatNumber);
            stmt.setString(2, bookingId);
            int rowsAffected = stmt.executeUpdate();

            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

 // Get all bookings
    public List<Booking> getAllBookings() {
        List<Booking> bookings = new ArrayList<>();
        String query = "SELECT booking_id, passenger_email, schedule_id, seat_number, booking_date FROM train_reservation.bookings";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                String email = rs.getString("passenger_email");
                int scheduleId = rs.getInt("schedule_id");
                int seatNumber = rs.getInt("seat_number");
                Date bookingDate = rs.getDate("booking_date");

                // Use your current constructor
                Booking booking = new Booking(email, scheduleId, seatNumber, bookingDate);

                // Now set bookingId separately
                booking.setBookingId(rs.getInt("booking_id"));

                bookings.add(booking);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }

    public Booking getBookingById(int bookingId) {
        Booking booking = null;
        String sql = "SELECT * FROM bookings WHERE booking_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, bookingId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                booking = new Booking();
                booking.setBookingId(rs.getInt("booking_id"));
                booking.setPassengerEmail(rs.getString("passenger_email"));
                booking.setScheduleId(rs.getInt("schedule_id"));
                booking.setSeatNumber(rs.getInt("seat_number"));
                booking.setBookingDate(rs.getDate("booking_date"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return booking;
    }
    public boolean updateBooking(Booking booking) {
        String sql = "UPDATE bookings SET schedule_id = ?, seat_number = ?, booking_date = ? WHERE booking_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, booking.getScheduleId());
            stmt.setInt(2, booking.getSeatNumber());
            stmt.setDate(3, booking.getBookingDate());
            stmt.setInt(4, booking.getBookingId());

            return stmt.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public List<Integer> getAvailableSeatsForSchedule(int scheduleId, int totalSeats) {
        List<Integer> availableSeats = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection()) {
            // First, get booked seat numbers for that schedule
            String sql = "SELECT seat_number FROM bookings WHERE schedule_id = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, scheduleId);
            ResultSet rs = stmt.executeQuery();

            Set<Integer> bookedSeats = new HashSet<>();
            while (rs.next()) {
                bookedSeats.add(rs.getInt("seat_number"));
            }

            // Then, generate available seats from 1 to totalSeats
            for (int i = 1; i <= totalSeats; i++) {
                if (!bookedSeats.contains(i)) {
                    availableSeats.add(i);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return availableSeats;
    }

    }


