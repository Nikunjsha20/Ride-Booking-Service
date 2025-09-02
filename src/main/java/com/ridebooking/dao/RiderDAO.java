package com.ridebooking.dao;

import com.ridebooking.model.Rider;
import com.ridebooking.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RiderDAO {
    
    // Create a new rider
    public boolean createRider(Rider rider) {
        String sql = "INSERT INTO riders (name, email, password, phone_number, vehicle_number, vehicle_type, license_number, status, rating, total_rides, is_available, created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, rider.getName());
            pstmt.setString(2, rider.getEmail());
            pstmt.setString(3, rider.getPassword());
            pstmt.setString(4, rider.getPhoneNumber());
            pstmt.setString(5, rider.getVehicleNumber());
            pstmt.setString(6, rider.getVehicleType());
            pstmt.setString(7, rider.getLicenseNumber());
            pstmt.setString(8, rider.getStatus());
            pstmt.setDouble(9, rider.getRating());
            pstmt.setInt(10, rider.getTotalRides());
            pstmt.setBoolean(11, rider.isAvailable());
            pstmt.setTimestamp(12, new Timestamp(rider.getCreatedAt().getTime()));
            pstmt.setTimestamp(13, new Timestamp(rider.getUpdatedAt().getTime()));
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get rider by ID
    public Rider getRiderById(int id) {
        String sql = "SELECT * FROM riders WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToRider(rs);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    // Get rider by email
    public Rider getRiderByEmail(String email) {
        String sql = "SELECT * FROM riders WHERE email = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, email);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToRider(rs);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    // Update rider
    public boolean updateRider(Rider rider) {
        String sql = "UPDATE riders SET name=?, email=?, phone_number=?, vehicle_number=?, vehicle_type=?, license_number=?, status=?, rating=?, total_rides=?, is_available=?, updated_at=? WHERE id=?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, rider.getName());
            pstmt.setString(2, rider.getEmail());
            pstmt.setString(3, rider.getPhoneNumber());
            pstmt.setString(4, rider.getVehicleNumber());
            pstmt.setString(5, rider.getVehicleType());
            pstmt.setString(6, rider.getLicenseNumber());
            pstmt.setString(7, rider.getStatus());
            pstmt.setDouble(8, rider.getRating());
            pstmt.setInt(9, rider.getTotalRides());
            pstmt.setBoolean(10, rider.isAvailable());
            pstmt.setTimestamp(11, new Timestamp(System.currentTimeMillis()));
            pstmt.setInt(12, rider.getId());
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Update rider password
    public boolean updateRiderPassword(int riderId, String newPassword) {
        String sql = "UPDATE riders SET password=?, updated_at=? WHERE id=?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, newPassword);
            pstmt.setTimestamp(2, new Timestamp(System.currentTimeMillis()));
            pstmt.setInt(3, riderId);
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get all available riders
    public List<Rider> getAvailableRiders() {
        String sql = "SELECT * FROM riders WHERE is_available = true AND status = 'ACTIVE' ORDER BY rating DESC, total_rides DESC";
        List<Rider> riders = new ArrayList<>();
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                riders.add(mapResultSetToRider(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return riders;
    }
    
    // Update rider availability
    public boolean updateRiderAvailability(int riderId, boolean isAvailable) {
        String sql = "UPDATE riders SET is_available=?, updated_at=? WHERE id=?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setBoolean(1, isAvailable);
            pstmt.setTimestamp(2, new Timestamp(System.currentTimeMillis()));
            pstmt.setInt(3, riderId);
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Update rider rating
    public boolean updateRiderRating(int riderId, double newRating) {
        String sql = "UPDATE riders SET rating=?, updated_at=? WHERE id=?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setDouble(1, newRating);
            pstmt.setTimestamp(2, new Timestamp(System.currentTimeMillis()));
            pstmt.setInt(3, riderId);
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Increment total rides
    public boolean incrementTotalRides(int riderId) {
        String sql = "UPDATE riders SET total_rides=total_rides+1, updated_at=? WHERE id=?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setTimestamp(1, new Timestamp(System.currentTimeMillis()));
            pstmt.setInt(2, riderId);
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Update total rides to a specific value
    public boolean updateTotalRides(int riderId, int totalRides) {
        String sql = "UPDATE riders SET total_rides=?, updated_at=? WHERE id=?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, totalRides);
            pstmt.setTimestamp(2, new Timestamp(System.currentTimeMillis()));
            pstmt.setInt(3, riderId);
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get total completed rides for a rider
    public int getTotalCompletedRides(int riderId) {
        String sql = "SELECT COUNT(*) FROM rides WHERE rider_id = ? AND status = 'COMPLETED'";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, riderId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return 0;
    }
    
    // Get all riders
    public List<Rider> getAllRiders() {
        String sql = "SELECT * FROM riders ORDER BY created_at DESC";
        List<Rider> riders = new ArrayList<>();
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                riders.add(mapResultSetToRider(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return riders;
    }
    
    // Delete rider
    public boolean deleteRider(int id) {
        String sql = "DELETE FROM riders WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Helper method to map ResultSet to Rider object
    private Rider mapResultSetToRider(ResultSet rs) throws SQLException {
        Rider rider = new Rider();
        rider.setId(rs.getInt("id"));
        rider.setName(rs.getString("name"));
        rider.setEmail(rs.getString("email"));
        rider.setPassword(rs.getString("password"));
        rider.setPhoneNumber(rs.getString("phone_number"));
        rider.setVehicleNumber(rs.getString("vehicle_number"));
        rider.setVehicleType(rs.getString("vehicle_type"));
        rider.setLicenseNumber(rs.getString("license_number"));
        rider.setStatus(rs.getString("status"));
        rider.setRating(rs.getDouble("rating"));
        rider.setTotalRides(rs.getInt("total_rides"));
        rider.setAvailable(rs.getBoolean("is_available"));
        rider.setCreatedAt(rs.getTimestamp("created_at"));
        rider.setUpdatedAt(rs.getTimestamp("updated_at"));
        
        return rider;
    }
}
