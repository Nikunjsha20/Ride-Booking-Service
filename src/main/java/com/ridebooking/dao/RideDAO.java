package com.ridebooking.dao;

import com.ridebooking.model.Ride;
import com.ridebooking.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RideDAO {
    
    // Create a new ride booking
    public boolean createRide(Ride ride) {
        String sql = "INSERT INTO rides (user_id, rider_id, pickup, `drop`, ride_type, status, ride_date, created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            pstmt.setInt(1, ride.getUserId());
            pstmt.setObject(2, ride.getRiderId()); // Can be null
            pstmt.setString(3, ride.getPickup());
            pstmt.setString(4, ride.getDrop());
            pstmt.setString(5, ride.getRideType());
            pstmt.setString(6, ride.getStatus());
            pstmt.setTimestamp(7, new Timestamp(ride.getRideDate().getTime()));
            pstmt.setTimestamp(8, new Timestamp(ride.getCreatedAt().getTime()));
            pstmt.setTimestamp(9, new Timestamp(ride.getUpdatedAt().getTime()));
            
            int affectedRows = pstmt.executeUpdate();
            
            if (affectedRows > 0) {
                ResultSet rs = pstmt.getGeneratedKeys();
                if (rs.next()) {
                    ride.setId(rs.getInt(1));
                }
                return true;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    // Get ride by ID
    public Ride getRideById(int id) {
        String sql = "SELECT * FROM rides WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToRide(rs);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    // Get all rides for a specific user
    public List<Ride> getRidesByUserId(int userId) {
        List<Ride> rides = new ArrayList<>();
        String sql = "SELECT * FROM rides WHERE user_id = ? ORDER BY ride_date DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                rides.add(mapResultSetToRide(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return rides;
    }
    
    // Get ride history (completed rides)
    public List<Ride> getRideHistory(int userId) {
        List<Ride> rides = new ArrayList<>();
        String sql = "SELECT * FROM rides WHERE user_id = ? AND status IN ('COMPLETED', 'CANCELLED') ORDER BY ride_date DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                rides.add(mapResultSetToRide(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return rides;
    }
    
    // Get active rides (pending, confirmed, in progress)
    public List<Ride> getActiveRides(int userId) {
        List<Ride> rides = new ArrayList<>();
        String sql = "SELECT * FROM rides WHERE user_id = ? AND status IN ('PENDING', 'CONFIRMED', 'IN_PROGRESS') ORDER BY ride_date ASC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                rides.add(mapResultSetToRide(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return rides;
    }
    
    // Update ride status
    public boolean updateRideStatus(int rideId, String status) {
        String sql = "UPDATE rides SET status = ?, updated_at = ? WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, status);
            pstmt.setTimestamp(2, new Timestamp(System.currentTimeMillis()));
            pstmt.setInt(3, rideId);
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Cancel ride
    public boolean cancelRide(int rideId) {
        return updateRideStatus(rideId, "CANCELLED");
    }
    
    // Update ride with driver details
    public boolean updateRideWithDriver(int rideId, String driverName, String vehicleNumber, double fare) {
        String sql = "UPDATE rides SET driver_name = ?, vehicle_number = ?, fare = ?, status = 'CONFIRMED', updated_at = ? WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, driverName);
            pstmt.setString(2, vehicleNumber);
            pstmt.setDouble(3, fare);
            pstmt.setTimestamp(4, new Timestamp(System.currentTimeMillis()));
            pstmt.setInt(5, rideId);
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Update entire ride object
    public boolean updateRide(Ride ride) {
        String sql = "UPDATE rides SET user_id=?, rider_id=?, pickup=?, `drop`=?, ride_type=?, status=?, ride_date=?, fare=?, driver_name=?, vehicle_number=?, updated_at=? WHERE id=?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, ride.getUserId());
            pstmt.setObject(2, ride.getRiderId()); // Can be null
            pstmt.setString(3, ride.getPickup());
            pstmt.setString(4, ride.getDrop());
            pstmt.setString(5, ride.getRideType());
            pstmt.setString(6, ride.getStatus());
            pstmt.setTimestamp(7, new Timestamp(ride.getRideDate().getTime()));
            pstmt.setDouble(8, ride.getFare());
            pstmt.setString(9, ride.getDriverName());
            pstmt.setString(10, ride.getVehicleNumber());
            pstmt.setTimestamp(11, new Timestamp(ride.getUpdatedAt().getTime()));
            pstmt.setInt(12, ride.getId());
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get available rides (pending rides without riders)
    public List<Ride> getAvailableRides() {
        List<Ride> rides = new ArrayList<>();
        String sql = "SELECT * FROM rides WHERE status = 'PENDING' AND rider_id IS NULL ORDER BY ride_date ASC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                rides.add(mapResultSetToRide(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return rides;
    }
    
    // Get rides by rider ID
    public List<Ride> getRidesByRiderId(int riderId) {
        List<Ride> rides = new ArrayList<>();
        String sql = "SELECT * FROM rides WHERE rider_id = ? ORDER BY ride_date DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, riderId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                rides.add(mapResultSetToRide(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return rides;
    }
    
    // Helper method to map ResultSet to Ride object
    private Ride mapResultSetToRide(ResultSet rs) throws SQLException {
        Ride ride = new Ride();
        ride.setId(rs.getInt("id"));
        ride.setUserId(rs.getInt("user_id"));
        
        // Handle rider_id which can be null
        if (rs.getObject("rider_id") != null) {
            ride.setRiderId(rs.getInt("rider_id"));
        }
        
        ride.setPickup(rs.getString("pickup"));
        ride.setDrop(rs.getString("drop"));
        ride.setRideType(rs.getString("ride_type"));
        ride.setStatus(rs.getString("status"));
        ride.setRideDate(rs.getTimestamp("ride_date"));
        ride.setCreatedAt(rs.getTimestamp("created_at"));
        ride.setUpdatedAt(rs.getTimestamp("updated_at"));
        
        // Optional fields
        if (rs.getObject("driver_name") != null) {
            ride.setDriverName(rs.getString("driver_name"));
        }
        if (rs.getObject("vehicle_number") != null) {
            ride.setVehicleNumber(rs.getString("vehicle_number"));
        }
        if (rs.getObject("fare") != null) {
            ride.setFare(rs.getDouble("fare"));
        }
        
        return ride;
    }
}
