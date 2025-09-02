<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up - Ride Booking Service</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="header">
        <div class="container">
            <h1>🚗 Ride Booking Service</h1>
            <p>Join us and start booking rides today</p>
        </div>
    </div>

    <div class="container">
        <div class="form-container">
            <h2 class="text-center mb-3">Create Account</h2>
            <p class="text-center mb-3">Fill in the details below to create your account</p>

            <!-- Error Message -->
            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    ${error}
                </div>
            </c:if>

            <form action="signup" method="post" id="signupForm">
                <div class="form-group">
                    <label for="name">Full Name</label>
                    <input type="text" id="name" name="name" class="form-control" 
                           value="${name}" required placeholder="Enter your full name">
                </div>

                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" class="form-control" 
                           value="${email}" required placeholder="Enter your email">
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" class="form-control" 
                           required placeholder="Enter your password (min 6 characters)">
                    <small style="color: #666; font-size: 0.875rem;">
                        Password must be at least 6 characters long
                    </small>
                </div>

                <div class="form-group">
                    <label for="confirmPassword">Confirm Password</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" class="form-control" 
                           required placeholder="Confirm your password">
                </div>

                <div class="form-group">
                    <button type="submit" class="btn" style="width: 100%;">
                        Create Account
                    </button>
                </div>
            </form>

            <div class="text-center mt-3">
                <p>Already have an account? <a href="login.jsp" class="btn btn-secondary">Login</a></p>
            </div>
        </div>
    </div>

    <script>
        // Auto-focus on name field
        document.getElementById('name').focus();
        
        // Form validation
        document.getElementById('signupForm').addEventListener('submit', function(e) {
            const name = document.getElementById('name').value.trim();
            const email = document.getElementById('email').value.trim();
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            
            // Clear previous error messages
            clearErrors();
            
            let hasErrors = false;
            
            // Validate name
            if (!name) {
                showError('name', 'Name is required');
                hasErrors = true;
            } else if (name.length < 2) {
                showError('name', 'Name must be at least 2 characters long');
                hasErrors = true;
            }
            
            // Validate email
            if (!email) {
                showError('email', 'Email is required');
                hasErrors = true;
            } else if (!email.includes('@') || !email.includes('.')) {
                showError('email', 'Please enter a valid email address');
                hasErrors = true;
            }
            
            // Validate password
            if (!password) {
                showError('password', 'Password is required');
                hasErrors = true;
            } else if (password.length < 6) {
                showError('password', 'Password must be at least 6 characters long');
                hasErrors = true;
            }
            
            // Validate confirm password
            if (!confirmPassword) {
                showError('confirmPassword', 'Please confirm your password');
                hasErrors = true;
            } else if (password !== confirmPassword) {
                showError('confirmPassword', 'Passwords do not match');
                hasErrors = true;
            }
            
            if (hasErrors) {
                e.preventDefault();
                return false;
            }
        });
        
        function showError(fieldId, message) {
            const field = document.getElementById(fieldId);
            const errorDiv = document.createElement('div');
            errorDiv.className = 'alert alert-error';
            errorDiv.style.fontSize = '0.875rem';
            errorDiv.style.marginTop = '0.5rem';
            errorDiv.textContent = message;
            
            field.parentNode.appendChild(errorDiv);
            field.style.borderColor = '#dc3545';
        }
        
        function clearErrors() {
            const errorDivs = document.querySelectorAll('.alert-error');
            errorDivs.forEach(div => div.remove());
            
            const fields = document.querySelectorAll('.form-control');
            fields.forEach(field => field.style.borderColor = '#e1e5e9');
        }
        
        // Real-time password confirmation validation
        document.getElementById('confirmPassword').addEventListener('input', function() {
            const password = document.getElementById('password').value;
            const confirmPassword = this.value;
            
            if (confirmPassword && password !== confirmPassword) {
                this.style.borderColor = '#dc3545';
            } else {
                this.style.borderColor = '#e1e5e9';
            }
        });
    </script>
</body>
</html>
