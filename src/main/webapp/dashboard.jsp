<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Ride Booking Service</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="header">
        <div class="container">
            <h1>🚗 Ride Booking Service</h1>
            <p>Welcome back, ${sessionScope.userName}!</p>
        </div>
    </div>

    <nav class="nav">
        <div class="container">
            <ul>
                <li><a href="dashboard.jsp" class="active">Dashboard</a></li>
                <li><a href="bookRide.jsp">Book a Ride</a></li>
                <li><a href="history">Ride History</a></li>
                <li><a href="logout">Logout</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <div class="dashboard">
            <h2>Welcome to Your Dashboard</h2>
            <p class="text-center mb-3">What would you like to do today?</p>

            <!-- Success Message -->
            <c:if test="${not empty success}">
                <div class="alert alert-success">
                    ${success}
                </div>
            </c:if>

            <!-- Error Message -->
            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    ${error}
                </div>
            </c:if>

            <div class="dashboard-options">
                <div class="dashboard-option">
                    <h3>🚕 Book a Ride</h3>
                    <p>Schedule a new ride with pickup and drop-off locations</p>
                    <a href="bookRide.jsp" class="btn">Book Now</a>
                </div>

                <div class="dashboard-option">
                    <h3>📋 Ride History</h3>
                    <p>View your past rides and current bookings</p>
                    <a href="history" class="btn">View History</a>
                </div>

                <div class="dashboard-option">
                    <h3>⭐ Give Reviews</h3>
                    <p>Rate and review your completed rides</p>
                    <a href="history" class="btn">Review Rides</a>
                </div>

                <div class="dashboard-option">
                    <h3>👤 Profile</h3>
                    <p>Manage your account information and preferences</p>
                    <a href="#" class="btn btn-secondary">Coming Soon</a>
                </div>
            </div>

            <div class="text-center mt-3">
                <p>Need help? Contact our support team at support@ridebooking.com</p>
            </div>
        </div>
    </div>

    <script>
        // Auto-hide success/error messages after 5 seconds
        setTimeout(function() {
            const alerts = document.querySelectorAll('.alert');
            alerts.forEach(alert => {
                alert.style.opacity = '0';
                alert.style.transition = 'opacity 0.5s ease';
                setTimeout(() => alert.remove(), 500);
            });
        }, 5000);
    </script>
</body>
</html>
