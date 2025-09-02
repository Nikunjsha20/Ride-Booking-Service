<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.ridebooking.dao.RiderDAO" %>
<%@ page import="com.ridebooking.dao.ReviewDAO" %>
<%@ page import="com.ridebooking.dao.RideDAO" %>
<%@ page import="com.ridebooking.model.Rider" %>
<%@ page import="com.ridebooking.model.Ride" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rider Rating System Test</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .test-section { margin: 20px 0; padding: 20px; border: 1px solid #ddd; border-radius: 5px; }
        .success { background-color: #d4edda; border-color: #c3e6cb; }
        .error { background-color: #f8d7da; border-color: #f5c6cb; }
        .info { background-color: #d1ecf1; border-color: #bee5eb; }
        .warning { background-color: #fff3cd; border-color: #ffeaa7; }
        pre { background-color: #f8f9fa; padding: 15px; border-radius: 5px; overflow-x: auto; }
        .rider-card { background: white; padding: 20px; margin: 15px 0; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .rating { font-size: 24px; font-weight: bold; color: #ffc107; }
        .stats { display: flex; gap: 20px; margin: 15px 0; }
        .stat { text-align: center; }
        .stat-value { font-size: 20px; font-weight: bold; color: #667eea; }
        .stat-label { color: #666; font-size: 14px; }
    </style>
</head>
<body>
    <h1>⭐ Rider Rating System Test</h1>
    
    <div class="test-section info">
        <h2>📋 How the Rating System Works</h2>
        <p>This page demonstrates how rider ratings are automatically calculated and updated:</p>
        <ol>
            <li><strong>Rider completes a ride</strong> → Status changes to COMPLETED</li>
            <li><strong>Passenger gives review</strong> → Rating (1-5 stars) + comment</li>
            <li><strong>System automatically calculates</strong> → New average rating for rider</li>
            <li><strong>Rider statistics update</strong> → Rating, total rides, etc.</li>
        </ol>
    </div>

    <%
    try {
        RiderDAO riderDAO = new RiderDAO();
        ReviewDAO reviewDAO = new ReviewDAO();
        RideDAO rideDAO = new RideDAO();
        
        // Get all riders
        List<Rider> allRiders = riderDAO.getAllRiders();
        
        if (allRiders != null && !allRiders.isEmpty()) {
            out.println("<div class='test-section success'>");
            out.println("<h3>✅ Current Rider Statistics</h3>");
            out.println("<p>Showing real-time data from the database:</p>");
            out.println("</div>");
            
            for (Rider rider : allRiders) {
                // Get current statistics
                double currentRating = reviewDAO.getAverageRatingForRider(rider.getId());
                int totalReviews = reviewDAO.getTotalReviewsForRider(rider.getId());
                int totalCompletedRides = riderDAO.getTotalCompletedRides(rider.getId());
                
                out.println("<div class='rider-card'>");
                out.println("<h3>" + rider.getName() + " (" + rider.getEmail() + ")</h3>");
                out.println("<div class='stats'>");
                out.println("<div class='stat'>");
                out.println("<div class='stat-value'>" + String.format("%.2f", currentRating) + "</div>");
                out.println("<div class='stat-label'>Average Rating</div>");
                out.println("</div>");
                out.println("<div class='stat'>");
                out.println("<div class='stat-value'>" + totalReviews + "</div>");
                out.println("<div class='stat-label'>Total Reviews</div>");
                out.println("</div>");
                out.println("<div class='stat'>");
                out.println("<div class='stat-value'>" + totalCompletedRides + "</div>");
                out.println("<div class='stat-label'>Completed Rides</div>");
                out.println("</div>");
                out.println("<div class='stat'>");
                out.println("<div class='stat-value'>" + rider.getTotalRides() + "</div>");
                out.println("<div class='stat-label'>Stored Total Rides</div>");
                out.println("</div>");
                out.println("</div>");
                
                // Show vehicle info
                out.println("<p><strong>Vehicle:</strong> " + rider.getVehicleType() + " - " + rider.getVehicleNumber() + "</p>");
                out.println("<p><strong>Status:</strong> " + rider.getStatus() + " | <strong>Available:</strong> " + (rider.isAvailable() ? "Yes" : "No") + "</p>");
                
                // Show recent reviews if any
                if (totalReviews > 0) {
                    out.println("<details style='margin-top: 15px;'>");
                    out.println("<summary><strong>📝 Recent Reviews (" + totalReviews + " total)</strong></summary>");
                    out.println("<div style='margin-top: 10px; padding: 10px; background: #f8f9fa; border-radius: 5px;'>");
                    out.println("<p><em>Reviews are automatically calculated from passenger feedback.</em></p>");
                    out.println("<p><strong>Current Average:</strong> " + String.format("%.2f", currentRating) + " / 5.00</p>");
                    out.println("</div>");
                    out.println("</details>");
                } else {
                    out.println("<p style='color: #666; margin-top: 15px;'><em>No reviews yet. Rating will appear after passengers give feedback.</em></p>");
                }
                
                out.println("</div>");
            }
            
        } else {
            out.println("<div class='test-section error'>");
            out.println("<h3>❌ No Riders Found</h3>");
            out.println("<p>No riders found in the database. Please check your database setup.</p>");
            out.println("</div>");
        }
        
    } catch (Exception e) {
        out.println("<div class='test-section error'>");
        out.println("<h3>❌ Error During Testing</h3>");
        out.println("<p><strong>Error:</strong> " + e.getMessage() + "</p>");
        out.println("<pre>" + e.toString() + "</pre>");
        out.println("</div>");
    }
    %>

    <div class="test-section warning">
        <h2>🧪 Test the Rating System</h2>
        <p><strong>To test the automatic rating update:</strong></p>
        <ol>
            <li><strong>Complete a ride</strong> as a rider (change status to COMPLETED)</li>
            <li><strong>Give a review</strong> as a passenger (1-5 stars)</li>
            <li><strong>Check this page again</strong> to see updated ratings</li>
            <li><strong>Verify the rider's average rating</strong> has changed</li>
        </ol>
    </div>

    <div class="test-section info">
        <h2>📊 Rating Calculation Formula</h2>
        <p><strong>Average Rating = Sum of all ratings ÷ Total number of reviews</strong></p>
        <p><strong>Example:</strong></p>
        <ul>
            <li>Ride 1: 5 stars</li>
            <li>Ride 2: 4 stars</li>
            <li>Ride 3: 5 stars</li>
            <li><strong>Average:</strong> (5 + 4 + 5) ÷ 3 = 4.67</li>
        </ul>
    </div>

    <div class="test-section success">
        <h2>🎯 What Happens Automatically</h2>
        <ul>
            <li>✅ <strong>Review submitted</strong> → Rating stored in reviews table</li>
            <li>✅ <strong>Rider rating recalculated</strong> → New average computed</li>
            <li>✅ <strong>Rider table updated</strong> → Rating and total_rides fields updated</li>
            <li>✅ <strong>Real-time statistics</strong> → Dashboard shows current values</li>
        </ul>
    </div>

    <div class="test-section">
        <h2>🔍 Database Tables Involved</h2>
        <ul>
            <li><strong>reviews</strong> - Stores passenger ratings and comments</li>
            <li><strong>rides</strong> - Links reviews to riders via rider_id</li>
            <li><strong>riders</strong> - Stores calculated average rating and total rides</li>
        </ul>
    </div>

    <script>
        console.log('Rider Rating System Test Page Loaded');
        
        // Auto-refresh every 30 seconds to show real-time updates
        setTimeout(function() {
            location.reload();
        }, 30000);
        
        console.log('Page will auto-refresh in 30 seconds to show rating updates');
    </script>
</body>
</html>
