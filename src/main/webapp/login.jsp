<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Ride Booking Service</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="header">
        <div class="container">
            <h1>🚗 Ride Booking Service</h1>
            <p>Book your ride with ease and comfort</p>
        </div>
    </div>

    <div class="container">
        <div class="form-container">
            <h2 class="text-center mb-3">Welcome Back!</h2>
            <p class="text-center mb-3">Please login to your account to continue</p>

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

            <!-- User Type Selection -->
            <div class="form-group">
                <label>Login as:</label>
                <div class="radio-group">
                    <label class="radio-label">
                        <input type="radio" name="userType" value="user" checked> 
                        <span>Passenger</span>
                    </label>
                    <label class="radio-label">
                        <input type="radio" name="userType" value="rider"> 
                        <span>Rider</span>
                    </label>
                </div>
            </div>

            <form action="login" method="post" id="loginForm">
                <input type="hidden" name="userType" id="userTypeInput" value="user">
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" class="form-control" 
                           value="${email}" required placeholder="Enter your email">
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" class="form-control" 
                           required placeholder="Enter your password">
                </div>

                <div class="form-group">
                    <button type="submit" class="btn" style="width: 100%;">
                        Login
                    </button>
                </div>
            </form>

            <div class="text-center mt-3">
                <p>Don't have an account? 
                    <a href="signup.jsp" class="btn btn-secondary">Sign Up as Passenger</a> | 
                    <a href="rider/register.jsp" class="btn btn-secondary">Sign Up as Rider</a>
                </p>
            </div>
        </div>
    </div>

    <script>
        // Auto-focus on email field
        document.getElementById('email').focus();
        
        // Handle user type selection
        document.querySelectorAll('input[name="userType"]').forEach(radio => {
            radio.addEventListener('change', function() {
                document.getElementById('userTypeInput').value = this.value;
            });
        });
        
        // Form validation
        document.querySelector('#loginForm').addEventListener('submit', function(e) {
            const email = document.getElementById('email').value.trim();
            const password = document.getElementById('password').value.trim();
            
            if (!email || !password) {
                e.preventDefault();
                alert('Please fill in all fields');
                return false;
            }
            
            if (!email.includes('@')) {
                e.preventDefault();
                alert('Please enter a valid email address');
                return false;
            }
        });
    </script>
</body>
</html>
