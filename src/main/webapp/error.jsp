<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error - Ride Booking Service</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>Ride Booking Service</h1>
        </div>
        
        <div class="error-container">
            <div class="alert alert-danger">
                <h2>Oops! Something went wrong</h2>
                
                <c:choose>
                    <c:when test="${not empty errorMessage}">
                        <p><strong>Error:</strong> ${errorMessage}</p>
                    </c:when>
                    <c:when test="${pageContext.exception != null}">
                        <p><strong>Exception:</strong> ${pageContext.exception.message}</p>
                    </c:when>
                    <c:otherwise>
                        <p>An unexpected error occurred. Please try again later.</p>
                    </c:otherwise>
                </c:choose>
                
                <c:if test="${pageContext.errorData.statusCode == 404}">
                    <p>The page you're looking for doesn't exist.</p>
                </c:if>
                
                <c:if test="${pageContext.errorData.statusCode == 500}">
                    <p>Internal server error. Please contact support if the problem persists.</p>
                </c:if>
            </div>
            
            <div class="error-actions">
                <a href="javascript:history.back()" class="btn btn-secondary">Go Back</a>
                <a href="login" class="btn btn-primary">Go to Login</a>
                <a href="dashboard" class="btn btn-success">Go to Dashboard</a>
            </div>
            
            <div class="error-help">
                <h3>Need Help?</h3>
                <p>If you continue to experience issues, please:</p>
                <ul>
                    <li>Check your internet connection</li>
                    <li>Try refreshing the page</li>
                    <li>Clear your browser cache</li>
                    <li>Contact our support team</li>
                </ul>
            </div>
        </div>
    </div>
    
    <script>
        // Auto-hide alerts after 5 seconds
        setTimeout(function() {
            const alerts = document.querySelectorAll('.alert');
            alerts.forEach(function(alert) {
                alert.style.display = 'none';
            });
        }, 5000);
    </script>
</body>
</html>
