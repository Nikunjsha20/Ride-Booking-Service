package com.ridebooking.model;

import java.util.Date;

public class Review {
    private int id;
    private int rideId;
    private int userId;
    private int rating; // 1-5 stars
    private String comment;
    private Date createdAt;
    private Date updatedAt;

    // Default constructor
    public Review() {}

    // Constructor with parameters
    public Review(int rideId, int userId, int rating, String comment) {
        this.rideId = rideId;
        this.userId = userId;
        this.rating = rating;
        this.comment = comment;
        this.createdAt = new Date(System.currentTimeMillis());
        this.updatedAt = new Date(System.currentTimeMillis());
    }

    // Constructor with all fields
    public Review(int id, int rideId, int userId, int rating, String comment, 
                  Date createdAt, Date updatedAt) {
        this.id = id;
        this.rideId = rideId;
        this.userId = userId;
        this.rating = rating;
        this.comment = comment;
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

    public int getRideId() {
        return rideId;
    }

    public void setRideId(int rideId) {
        this.rideId = rideId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public int getRating() {
        return rating;
    }

    public void setRating(int rating) {
        this.rating = rating;
    }

    public String getComment() {
        return comment;
    }

    public void setComment(String comment) {
        this.comment = comment;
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

    @Override
    public String toString() {
        return "Review{" +
                "id=" + id +
                ", rideId=" + rideId +
                ", userId=" + userId +
                ", rating=" + rating +
                ", comment='" + comment + '\'' +
                ", createdAt=" + createdAt +
                ", updatedAt=" + updatedAt +
                '}';
    }
}
