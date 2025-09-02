<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Review Ride - Ride Booking Service</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="header">
        <div class="container">
            <h1>🚗 Ride Booking Service</h1>
            <p>Share your experience with us</p>
        </div>
    </div>

    <nav class="nav">
        <div class="container">
            <ul>
                <li><a href="dashboard.jsp">Dashboard</a></li>
                <li><a href="bookRide.jsp">Book a Ride</a></li>
                <li><a href="history">Ride History</a></li>
                <li><a href="logout">Logout</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <div class="form-container">
            <h2 class="text-center mb-3">Review Your Ride</h2>
            
            <!-- Ride Details -->
            <c:if test="${not empty ride}">
                <div class="alert alert-info">
                    <h4>Ride Details</h4>
                    <p><strong>Booking ID:</strong> #${ride.id}</p>
                    <p><strong>From:</strong> ${ride.pickup}</p>
                    <p><strong>To:</strong> ${ride.drop}</p>
                    <p><strong>Ride Type:</strong> ${ride.rideType}</p>
                    <p><strong>Date:</strong> <fmt:formatDate value="${ride.rideDate}" pattern="MMM dd, yyyy 'at' HH:mm"/></p>
                </div>
            </c:if>

            <!-- Error Message -->
            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    ${error}
                </div>
            </c:if>

            <form action="review" method="post" id="reviewForm">
                <input type="hidden" name="rideId" value="${ride.id}">
                
                <div class="form-group">
                    <label>Rating</label>
                    <div class="rating">
                        <input type="radio" id="star5" name="rating" value="5" required>
                        <label for="star5">★</label>
                        <input type="radio" id="star4" name="rating" value="4">
                        <label for="star4">★</label>
                        <input type="radio" id="star3" name="rating" value="3">
                        <label for="star3">★</label>
                        <input type="radio" id="star2" name="rating" value="2">
                        <label for="star2">★</label>
                        <input type="radio" id="star1" name="rating" value="1">
                        <label for="star1">★</label>
                    </div>
                    <small style="color: #666; font-size: 0.875rem;">
                        Click on a star to rate your experience (1 = Poor, 5 = Excellent)
                    </small>
                </div>

                <div class="form-group">
                    <label for="comment">Comment (Optional)</label>
                    <textarea id="comment" name="comment" class="form-control" rows="4" 
                              placeholder="Share your experience, feedback, or suggestions...">${comment}</textarea>
                </div>

                <div class="form-group">
                    <button type="submit" class="btn" style="width: 100%;">
                        Submit Review
                    </button>
                </div>
            </form>

            <div class="text-center mt-3">
                <a href="history" class="btn btn-secondary">Back to History</a>
            </div>
        </div>
    </div>

    <script>
        // Form validation
        document.getElementById('reviewForm').addEventListener('submit', function(e) {
            const rating = document.querySelector('input[name="rating"]:checked');
            
            if (!rating) {
                e.preventDefault();
                alert('Please select a rating before submitting your review.');
                return false;
            }
        });
        
        // Auto-focus on first star
        document.getElementById('star5').focus();
        
        // Show selected rating value
        const ratingInputs = document.querySelectorAll('input[name="rating"]');
        ratingInputs.forEach(input => {
            input.addEventListener('change', function() {
                const selectedRating = this.value;
                console.log('Selected rating:', selectedRating);
            });
        });
    </script>
</body>
</html>
