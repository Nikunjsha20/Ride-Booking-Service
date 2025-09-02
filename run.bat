@echo off
echo Starting Ride Booking Service...
echo.
echo Cleaning and compiling...
call .\mvnw.cmd clean compile
echo.
echo Starting Tomcat server...
echo Application will be available at: http://localhost:8081/ride-booking-service/
echo.
call .\mvnw.cmd tomcat7:run
pause
