package com.ridebooking.model;

import java.util.Date;

public class Ride {
    private int id;
    private int userId;
    private Integer riderId; // Null when no rider assigned
    private String pickup;
    private String drop;
    private String rideType;
    private String status; // PENDING, CONFIRMED, IN_PROGRESS, COMPLETED, CANCELLED
    private Date rideDate;
    private Date createdAt;
    private Date updatedAt;
    
    // Additional fields for ride details
    private double fare;
    private String driverName;
    private String vehicleNumber;

    // Default constructor
    public Ride() {}

    // Constructor with parameters
    public Ride(int userId, String pickup, String drop, String rideType, Date rideDate) {
        this.userId = userId;
        this.riderId = null;
        this.pickup = pickup;
        this.drop = drop;
        this.rideType = rideType;
        this.rideDate = rideDate;
        this.status = "PENDING";
        this.createdAt = new Date(System.currentTimeMillis());
        this.updatedAt = new Date(System.currentTimeMillis());
    }

    // Constructor with all fields
    public Ride(int id, int userId, Integer riderId, String pickup, String drop, String rideType, 
                String status, Date rideDate, Date createdAt, Date updatedAt) {
        this.id = id;
        this.userId = userId;
        this.riderId = riderId;
        this.pickup = pickup;
        this.drop = drop;
        this.rideType = rideType;
        this.status = status;
        this.rideDate = rideDate;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public Integer getRiderId() {
        return riderId;
    }

    public void setRiderId(Integer riderId) {
        this.riderId = riderId;
    }

    public String getPickup() {
        return pickup;
    }

    public void setPickup(String pickup) {
        this.pickup = pickup;
    }

    public String getDrop() {
        return drop;
    }

    public void setDrop(String drop) {
        this.drop = drop;
    }

    public String getRideType() {
        return rideType;
    }

    public void setRideType(String rideType) {
        this.rideType = rideType;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Date getRideDate() {
        return rideDate;
    }

    public void setRideDate(Date rideDate) {
        this.rideDate = rideDate;
    }

    public Date getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }

    public Date getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(Date updatedAt) {
        this.updatedAt = updatedAt;
    }

    public double getFare() {
        return fare;
    }

    public void setFare(double fare) {
        this.fare = fare;
    }

    public String getDriverName() {
        return driverName;
    }

    public void setDriverName(String driverName) {
        this.driverName = driverName;
    }

    public String getVehicleNumber() {
        return vehicleNumber;
    }

    public void setVehicleNumber(String vehicleNumber) {
        this.vehicleNumber = vehicleNumber;
    }

    @Override
    public String toString() {
        return "Ride{" +
                "id=" + id +
                ", userId=" + userId +
                ", riderId=" + riderId +
                ", pickup='" + pickup + '\'' +
                ", drop='" + drop + '\'' +
                ", rideType='" + rideType + '\'' +
                ", status='" + status + '\'' +
                ", rideDate=" + rideDate +
                ", fare=" + fare +
                ", driverName='" + driverName + '\'' +
                ", vehicleNumber='" + vehicleNumber + '\'' +
                ", createdAt=" + createdAt +
                ", updatedAt=" + updatedAt +
                '}';
    }
}
