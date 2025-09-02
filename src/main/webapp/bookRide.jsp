<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book a Ride - Ride Booking Service</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="header">
        <div class="container">
            <h1>🚗 Ride Booking Service</h1>
            <p>Book your ride with ease and comfort</p>
        </div>
    </div>

    <nav class="nav">
        <div class="container">
            <ul>
                <li><a href="dashboard.jsp">Dashboard</a></li>
                <li><a href="bookRide.jsp" class="active">Book a Ride</a></li>
                <li><a href="history">Ride History</a></li>
                <li><a href="logout">Logout</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <div class="form-container">
            <h2 class="text-center mb-3">Book Your Ride</h2>
            <p class="text-center mb-3">Fill in the details below to schedule your ride</p>

            <!-- Error Message -->
            <c:if test="${not empty error}">
                <div class="alert alert-error">
                    ${error}
                </div>
            </c:if>

            <form action="book-ride" method="post" id="bookingForm">
                <div class="form-group">
                    <label for="pickup">Pickup Location</label>
                    <input type="text" id="pickup" name="pickup" class="form-control" 
                           value="${pickup}" required placeholder="Enter pickup address">
                </div>

                <div class="form-group">
                    <label for="drop">Drop-off Location</label>
                    <input type="text" id="drop" name="drop" class="form-control" 
                           value="${drop}" required placeholder="Enter drop-off address">
                </div>

                <div class="form-group">
                    <label for="rideType">Ride Type</label>
                    <select id="rideType" name="rideType" class="form-control" required>
                        <option value="">Select ride type</option>
                        <option value="STANDARD" ${rideType == 'STANDARD' ? 'selected' : ''}>Standard</option>
                        <option value="PREMIUM" ${rideType == 'PREMIUM' ? 'selected' : ''}>Premium</option>
                        <option value="POOL" ${rideType == 'POOL' ? 'selected' : ''}>Pool</option>
                        <option value="BIKE" ${rideType == 'BIKE' ? 'selected' : ''}>Bike</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="rideDate">Ride Date & Time</label>
                    <input type="datetime-local" id="rideDate" name="rideDate" class="form-control" 
                           value="${rideDate}" required>
                    <small style="color: #666; font-size: 0.875rem;">
                        Select a future date and time for your ride
                    </small>
                </div>

                <div class="form-group">
                    <button type="submit" class="btn" style="width: 100%;">
                        Book Ride
                    </button>
                </div>
            </form>

            <div class="text-center mt-3">
                <a href="dashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
            </div>
        </div>
    </div>

    <script>
        // Set minimum datetime to current time
        const now = new Date();
        const year = now.getFullYear();
        const month = String(now.getMonth() + 1).padStart(2, '0');
        const day = String(now.getDate()).padStart(2, '0');
        const hours = String(now.getHours()).padStart(2, '0');
        const minutes = String(now.getMinutes()).padStart(2, '0');
        
        const minDateTime = `${year}-${month}-${day}T${hours}:${minutes}`;
        document.getElementById('rideDate').min = minDateTime;
        
        // Set default datetime to 1 hour from now
        const defaultTime = new Date(now.getTime() + 60 * 60 * 1000);
        const defaultYear = defaultTime.getFullYear();
        const defaultMonth = String(defaultTime.getMonth() + 1).padStart(2, '0');
        const defaultDay = String(defaultTime.getDate()).padStart(2, '0');
        const defaultHours = String(defaultTime.getHours()).padStart(2, '0');
        const defaultMinutes = String(defaultTime.getMinutes()).padStart(2, '0');
        
        const defaultDateTime = `${defaultYear}-${defaultMonth}-${defaultDay}T${defaultHours}:${defaultMinutes}`;
        
        if (!document.getElementById('rideDate').value) {
            document.getElementById('rideDate').value = defaultDateTime;
        }
        
        // Form validation
        document.getElementById('bookingForm').addEventListener('submit', function(e) {
            const pickup = document.getElementById('pickup').value.trim();
            const drop = document.getElementById('drop').value.trim();
            const rideType = document.getElementById('rideType').value;
            const rideDate = document.getElementById('rideDate').value;
            
            // Clear previous error messages
            clearErrors();
            
            let hasErrors = false;
            
            // Validate pickup
            if (!pickup) {
                showError('pickup', 'Pickup location is required');
                hasErrors = true;
            }
            
            // Validate drop
            if (!drop) {
                showError('drop', 'Drop-off location is required');
                hasErrors = true;
            }
            
            // Validate ride type
            if (!rideType) {
                showError('rideType', 'Please select a ride type');
                hasErrors = true;
            }
            
            // Validate ride date
            if (!rideDate) {
                showError('rideDate', 'Please select ride date and time');
                hasErrors = true;
            } else {
                const selectedDate = new Date(rideDate);
                if (selectedDate <= now) {
                    showError('rideDate', 'Ride date must be in the future');
                    hasErrors = true;
                }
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
    </script>
</body>
</html>
