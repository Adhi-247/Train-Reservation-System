package src.Train_management.dao;

import src.Train_management.model.TrainInfo;
import src.utils.DBConnection;

import java.sql.*;
import java.util.*;

public class TrainInfoDAO {

    public String generateTrainId() {
        String prefix = "TRN";
        int nextId = 1;
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT train_id FROM train_info ORDER BY train_id DESC LIMIT 1";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                String lastId = rs.getString("train_id").substring(3); // Remove "TRN"
                nextId = Integer.parseInt(lastId) + 1;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return String.format("%s%03d", prefix, nextId); // TRN001, TRN002...
    }

    public boolean addTrain(TrainInfo train) {
        train.setTrainId(generateTrainId());
        try (Connection con = DBConnection.getConnection()) {
            String sql = "INSERT INTO train_info (train_id, name, type, capacity, amenities, maintenance_status) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, train.getTrainId());
            ps.setString(2, train.getName());
            ps.setString(3, train.getType());
            ps.setInt(4, train.getCapacity());
            ps.setString(5, train.getAmenities());
            ps.setString(6, train.getMaintenanceStatus());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<TrainInfo> getAllTrains() {
        List<TrainInfo> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT * FROM train_info";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                TrainInfo t = new TrainInfo();
                t.setTrainId(rs.getString("train_id"));
                t.setName(rs.getString("name"));
                t.setType(rs.getString("type"));
                t.setCapacity(rs.getInt("capacity"));
                t.setAmenities(rs.getString("amenities"));
                t.setMaintenanceStatus(rs.getString("maintenance_status"));
                list.add(t);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean deleteTrain(String trainId) {
        try (Connection con = DBConnection.getConnection()) {
            String sql = "DELETE FROM train_info WHERE train_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, trainId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public TrainInfo getTrainById(String trainId) {
        TrainInfo train = null;
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT * FROM train_info WHERE train_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, trainId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                train = new TrainInfo();
                train.setTrainId(rs.getString("train_id"));
                train.setName(rs.getString("name"));
                train.setType(rs.getString("type"));
                train.setCapacity(rs.getInt("capacity"));
                train.setAmenities(rs.getString("amenities"));
                train.setMaintenanceStatus(rs.getString("maintenance_status"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return train;
    }
    public boolean updateTrain(TrainInfo train) {
        try (Connection con = DBConnection.getConnection()) {
            String sql = "UPDATE train_info SET name = ?, type = ?, capacity = ?, amenities = ?, maintenance_status = ? WHERE train_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, train.getName());
            ps.setString(2, train.getType());
            ps.setInt(3, train.getCapacity());
            ps.setString(4, train.getAmenities());
            ps.setString(5, train.getMaintenanceStatus());
            ps.setString(6, train.getTrainId());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public int getSeatCountByScheduleId(int scheduleId) {
        int seatCount = 50; // default
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT t.total_seats FROM train_info t JOIN train_schedule s ON t.train_id = s.train_id WHERE s.schedule_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, scheduleId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) seatCount = rs.getInt("total_seats");
        } catch (Exception e) { e.printStackTrace(); }
        return seatCount;
    }
}
