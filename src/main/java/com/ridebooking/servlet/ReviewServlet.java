package com.ridebooking.servlet;

import com.ridebooking.dao.ReviewDAO;
import com.ridebooking.dao.RideDAO;
import com.ridebooking.dao.RiderDAO;
import com.ridebooking.model.Review;
import com.ridebooking.model.Ride;
import com.ridebooking.model.Rider;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class ReviewServlet extends HttpServlet {
    private ReviewDAO reviewDAO;
    private RideDAO rideDAO;
    private RiderDAO riderDAO;

    @Override
    public void init() throws ServletException {
        reviewDAO = new ReviewDAO();
        rideDAO = new RideDAO();
        riderDAO = new RiderDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Check if user is logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String rideIdStr = request.getParameter("rideId");
        if (rideIdStr == null || rideIdStr.trim().isEmpty()) {
            response.sendRedirect("history.jsp");
            return;
        }
        
        try {
            int rideId = Integer.parseInt(rideIdStr);
            int userId = (Integer) session.getAttribute("userId");
            
            // Get ride details
            Ride ride = rideDAO.getRideById(rideId);
            if (ride == null || ride.getUserId() != userId) {
                request.setAttribute("error", "Ride not found or access denied.");
                request.getRequestDispatcher("history.jsp").forward(request, response);
                return;
            }
            
            // Check if ride is completed
            if (!"COMPLETED".equals(ride.getStatus())) {
                request.setAttribute("error", "You can only review completed rides.");
                request.getRequestDispatcher("history.jsp").forward(request, response);
                return;
            }
            
            // Check if user has already reviewed this ride
            if (reviewDAO.hasUserReviewedRide(userId, rideId)) {
                request.setAttribute("error", "You have already reviewed this ride.");
                request.getRequestDispatcher("history.jsp").forward(request, response);
                return;
            }
            
            request.setAttribute("ride", ride);
            request.getRequestDispatcher("review.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid ride ID.");
            request.getRequestDispatcher("history.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred while loading the review page.");
            request.getRequestDispatcher("history.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Check if user is logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        int userId = (Integer) session.getAttribute("userId");
        String rideIdStr = request.getParameter("rideId");
        String ratingStr = request.getParameter("rating");
        String comment = request.getParameter("comment");
        
        // Validate input
        if (rideIdStr == null || rideIdStr.trim().isEmpty()) {
            request.setAttribute("error", "Ride ID is required.");
            request.getRequestDispatcher("review.jsp").forward(request, response);
            return;
        }
        
        if (ratingStr == null || ratingStr.trim().isEmpty()) {
            request.setAttribute("error", "Rating is required.");
            request.setAttribute("rideId", rideIdStr);
            request.setAttribute("comment", comment);
            request.getRequestDispatcher("review.jsp").forward(request, response);
            return;
        }
        
        try {
            int rideId = Integer.parseInt(rideIdStr);
            int rating = Integer.parseInt(ratingStr);
            
            // Validate rating
            if (rating < 1 || rating > 5) {
                request.setAttribute("error", "Rating must be between 1 and 5.");
                request.setAttribute("rideId", rideIdStr);
                request.setAttribute("comment", comment);
                request.getRequestDispatcher("review.jsp").forward(request, response);
                return;
            }
            
            // Validate ride access
            Ride ride = rideDAO.getRideById(rideId);
            if (ride == null || ride.getUserId() != userId) {
                request.setAttribute("error", "Ride not found or access denied.");
                request.getRequestDispatcher("history.jsp").forward(request, response);
                return;
            }
            
            // Check if ride is completed
            if (!"COMPLETED".equals(ride.getStatus())) {
                request.setAttribute("error", "You can only review completed rides.");
                request.getRequestDispatcher("history.jsp").forward(request, response);
                return;
            }
            
            // Check if user has already reviewed this ride
            if (reviewDAO.hasUserReviewedRide(userId, rideId)) {
                request.setAttribute("error", "You have already reviewed this ride.");
                request.getRequestDispatcher("history.jsp").forward(request, response);
                return;
            }
            
            // Create review
            Review review = new Review(rideId, userId, rating, comment != null ? comment.trim() : "");
            
            if (reviewDAO.createReview(review)) {
                // Review submitted successfully - now update rider's rating
                try {
                    updateRiderRating(ride);
                    request.setAttribute("success", "Review submitted successfully! Rider rating updated.");
                } catch (Exception e) {
                    // Log the error but don't fail the review submission
                    System.err.println("Error updating rider rating: " + e.getMessage());
                    request.setAttribute("success", "Review submitted successfully!");
                }
                response.sendRedirect("history");
            } else {
                // Review submission failed
                request.setAttribute("error", "Failed to submit review. Please try again.");
                request.setAttribute("rideId", rideIdStr);
                request.setAttribute("rating", ratingStr);
                request.setAttribute("comment", comment);
                request.getRequestDispatcher("review.jsp").forward(request, response);
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid input format.");
            request.setAttribute("rideId", rideIdStr);
            request.setAttribute("rating", ratingStr);
            request.setAttribute("comment", comment);
            request.getRequestDispatcher("review.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred while submitting the review.");
            request.setAttribute("rideId", rideIdStr);
            request.setAttribute("rating", ratingStr);
            request.setAttribute("comment", comment);
            request.getRequestDispatcher("review.jsp").forward(request, response);
        }
    }
    
    /**
     * Updates the rider's average rating and total rides count after a review is submitted
     */
    private void updateRiderRating(Ride ride) {
        if (ride.getRiderId() == null) {
            return; // No rider assigned to this ride
        }
        
        try {
            // Calculate new average rating for the rider
            double newAverageRating = reviewDAO.getAverageRatingForRider(ride.getRiderId());
            
            // Get total number of completed rides for the rider (more accurate than review count)
            int totalCompletedRides = riderDAO.getTotalCompletedRides(ride.getRiderId());
            
            // Update rider's rating and total rides in the database
            if (riderDAO.updateRiderRating(ride.getRiderId(), newAverageRating)) {
                System.out.println("Updated rider " + ride.getRiderId() + " rating to: " + newAverageRating);
            }
            
            // Update total rides count to the actual completed rides count
            if (riderDAO.updateTotalRides(ride.getRiderId(), totalCompletedRides)) {
                System.out.println("Updated rider " + ride.getRiderId() + " total rides to: " + totalCompletedRides);
            }
            
        } catch (Exception e) {
            System.err.println("Error updating rider rating for rider ID " + ride.getRiderId() + ": " + e.getMessage());
            e.printStackTrace();
        }
    }
}
