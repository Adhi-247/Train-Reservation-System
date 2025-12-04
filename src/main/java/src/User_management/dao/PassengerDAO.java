package src.User_management.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import src.User_management.model.Passenger;
import src.utils.DBConnection;

public class PassengerDAO {
    public boolean register(Passenger passenger) {
        try (Connection con = DBConnection.getConnection()) {
            String sql = "INSERT INTO passengers (name, email, password) VALUES (?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, passenger.getName());
            ps.setString(2, passenger.getEmail());
            ps.setString(3, passenger.getPassword());
            int result = ps.executeUpdate();
            return result > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean login(String email, String password) {
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT * FROM passengers WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            return rs.next();
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public Passenger getPassengerByEmail(String email) {
        Passenger passenger = null;
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT * FROM passengers WHERE email=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                passenger = new Passenger();
                passenger.setId(rs.getInt("id"));
                passenger.setName(rs.getString("name"));
                passenger.setEmail(rs.getString("email"));
                passenger.setPassword(rs.getString("password")); // optional
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return passenger;
    }
    
    public List<Passenger> getAllPassengers() {
        List<Passenger> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT * FROM passengers";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Passenger p = new Passenger();
                p.setId(rs.getInt("id"));
                p.setName(rs.getString("name"));
                p.setEmail(rs.getString("email"));
                p.setPassword(rs.getString("password"));
                list.add(p);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean updatePassenger(Passenger p) {
        try (Connection con = DBConnection.getConnection()) {
            String sql = "UPDATE passengers SET name=?, email=?, password=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, p.getName());
            ps.setString(2, p.getEmail());
            ps.setString(3, p.getPassword());
            ps.setInt(4, p.getId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deletePassenger(int id) {
        try (Connection con = DBConnection.getConnection()) {
            String sql = "DELETE FROM passengers WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public Passenger getPassengerById(int id) {
        Passenger passenger = null;
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT * FROM passengers WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                passenger = new Passenger();
                passenger.setId(rs.getInt("id"));
                passenger.setName(rs.getString("name"));
                passenger.setEmail(rs.getString("email"));
                passenger.setPassword(rs.getString("password"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return passenger;
    }
    public boolean updateUserProfile(Passenger p) {
        try (Connection con = DBConnection.getConnection()) {
            String sql = "UPDATE passengers SET name=?, telephone=?, address=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, p.getName());        // Set the new name
            ps.setString(2, p.getTelephone());   // Set the new telephone number
            ps.setString(3, p.getAddress());     // Set the new address
            ps.setInt(4, p.getId());             // Set the ID to identify the user in the WHERE clause

            return ps.executeUpdate() > 0; // Return true if the update was successful
        } catch (Exception e) {
            e.printStackTrace();
            return false; // If something goes wrong, return false
        }
    }



}
