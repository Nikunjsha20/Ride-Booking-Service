<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rider Registration - Ride Booking Service</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px 0;
        }
        .register-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            max-width: 600px;
            width: 100%;
            margin: 0 auto;
        }
        .register-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }
        .register-header h2 {
            margin: 0;
            font-weight: 600;
        }
        .register-header p {
            margin: 10px 0 0 0;
            opacity: 0.9;
        }
        .register-form {
            padding: 40px;
        }
        .form-floating {
            margin-bottom: 20px;
        }
        .btn-register {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            border-radius: 25px;
            padding: 12px;
            font-weight: 600;
            width: 100%;
            margin-top: 10px;
        }
        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }
        .login-link {
            text-align: center;
            margin-top: 20px;
        }
        .login-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
        }
        .alert {
            border-radius: 10px;
            border: none;
        }
        .form-row {
            display: flex;
            gap: 15px;
        }
        .form-row .form-floating {
            flex: 1;
        }
        @media (max-width: 768px) {
            .form-row {
                flex-direction: column;
                gap: 0;
            }
        }
    </style>
</head>
<body>
    <div class="register-container">
        <div class="register-header">
            <h2><i class="fas fa-motorcycle me-2"></i>Rider Registration</h2>
            <p>Join our rider network and start earning</p>
        </div>
        
        <div class="register-form">
            <c:if test="${not empty error}">
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="fas fa-exclamation-circle me-2"></i>${error}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            
            <form action="${pageContext.request.contextPath}/rider/register" method="post" id="registrationForm">
                <div class="form-floating">
                    <input type="text" class="form-control" id="name" name="name" placeholder="Full Name" 
                           value="${name}" required>
                    <label for="name"><i class="fas fa-user me-2"></i>Full Name</label>
                </div>
                
                <div class="form-floating">
                    <input type="email" class="form-control" id="email" name="email" placeholder="Email" 
                           value="${email}" required>
                    <label for="email"><i class="fas fa-envelope me-2"></i>Email</label>
                </div>
                
                <div class="form-row">
                    <div class="form-floating">
                        <input type="password" class="form-control" id="password" name="password" 
                               placeholder="Password" required minlength="6">
                        <label for="password"><i class="fas fa-lock me-2"></i>Password</label>
                    </div>
                    
                    <div class="form-floating">
                        <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" 
                               placeholder="Confirm Password" required minlength="6">
                        <label for="confirmPassword"><i class="fas fa-lock me-2"></i>Confirm Password</label>
                    </div>
                </div>
                
                <div class="form-floating">
                    <input type="tel" class="form-control" id="phoneNumber" name="phoneNumber" 
                           placeholder="Phone Number" value="${phoneNumber}" required>
                    <label for="phoneNumber"><i class="fas fa-phone me-2"></i>Phone Number</label>
                </div>
                
                <div class="form-row">
                    <div class="form-floating">
                        <input type="text" class="form-control" id="vehicleNumber" name="vehicleNumber" 
                               placeholder="Vehicle Number" value="${vehicleNumber}" required>
                        <label for="vehicleNumber"><i class="fas fa-car me-2"></i>Vehicle Number</label>
                    </div>
                    
                    <div class="form-floating">
                        <select class="form-control" id="vehicleType" name="vehicleType" required>
                            <option value="">Select Vehicle Type</option>
                            <option value="MOTORCYCLE" ${vehicleType == 'MOTORCYCLE' ? 'selected' : ''}>Motorcycle</option>
                            <option value="CAR" ${vehicleType == 'CAR' ? 'selected' : ''}>Car</option>
                            <option value="AUTO" ${vehicleType == 'AUTO' ? 'selected' : ''}>Auto Rickshaw</option>
                            <option value="BIKE" ${vehicleType == 'BIKE' ? 'selected' : ''}>Bicycle</option>
                        </select>
                        <label for="vehicleType"><i class="fas fa-vehicle me-2"></i>Vehicle Type</label>
                    </div>
                </div>
                
                <div class="form-floating">
                    <input type="text" class="form-control" id="licenseNumber" name="licenseNumber" 
                           placeholder="License Number" value="${licenseNumber}" required>
                    <label for="licenseNumber"><i class="fas fa-id-card me-2"></i>License Number</label>
                </div>
                
                <button type="submit" class="btn btn-primary btn-register">
                    <i class="fas fa-user-plus me-2"></i>Register as Rider
                </button>
            </form>
            
            <div class="login-link">
                <p>Already have an account? <a href="${pageContext.request.contextPath}/rider/login">Login here</a></p>
            </div>
            
            <div class="text-center mt-3">
                <a href="${pageContext.request.contextPath}/" class="text-muted">
                    <i class="fas fa-arrow-left me-1"></i>Back to Home
                </a>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Password confirmation validation
        document.getElementById('registrationForm').addEventListener('submit', function(e) {
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            
            if (password !== confirmPassword) {
                e.preventDefault();
                alert('Passwords do not match!');
                return false;
            }
            
            if (password.length < 6) {
                e.preventDefault();
                alert('Password must be at least 6 characters long!');
                return false;
            }
        });
    </script>
</body>
</html>
