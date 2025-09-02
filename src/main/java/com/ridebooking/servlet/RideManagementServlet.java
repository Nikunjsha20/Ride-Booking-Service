package com.ridebooking.servlet;

import com.ridebooking.dao.RideDAO;
import com.ridebooking.dao.RiderDAO;
import com.ridebooking.dao.UserDAO;
import com.ridebooking.model.Ride;
import com.ridebooking.model.Rider;
import com.ridebooking.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Date;
import java.util.List;

@WebServlet("/rider/rides/*")
public class RideManagementServlet extends HttpServlet {
    private RideDAO rideDAO;
    private RiderDAO riderDAO;
    private UserDAO userDAO;
    
    @Override
    public void init() throws ServletException {
        rideDAO = new RideDAO();
        riderDAO = new RiderDAO();
        userDAO = new UserDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("riderId") == null) {
            response.sendRedirect(request.getContextPath() + "/rider/login");
            return;
        }
        
        String pathInfo = request.getPathInfo();
        
        if (pathInfo == null) {
            pathInfo = "/";
        }
        
        switch (pathInfo) {
            case "/":
            case "/available":
                showAvailableRides(request, response);
                break;
            case "/my-rides":
                showMyRides(request, response);
                break;
            case "/ride-details":
                showRideDetails(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                break;
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("riderId") == null) {
            response.sendRedirect(request.getContextPath() + "/rider/login");
            return;
        }
        
        String pathInfo = request.getPathInfo();
        
        if (pathInfo == null) {
            pathInfo = "/";
        }
        
        switch (pathInfo) {
            case "/accept":
                acceptRide(request, response);
                break;
            case "/reject":
                rejectRide(request, response);
                break;
            case "/start":
                startRide(request, response);
                break;
            case "/complete":
                completeRide(request, response);
                break;
            case "/cancel":
                cancelRide(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                break;
        }
    }
    
    private void showAvailableRides(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int riderId = (Integer) request.getSession().getAttribute("riderId");
        Rider rider = riderDAO.getRiderById(riderId);
        
        if (rider == null || !rider.isAvailable()) {
            request.setAttribute("error", "You are not available to accept rides");
            request.getRequestDispatcher("/WEB-INF/jsp/rider/available-rides.jsp").forward(request, response);
            return;
        }
        
        List<Ride> availableRides = rideDAO.getAvailableRides();
        request.setAttribute("availableRides", availableRides);
        request.setAttribute("rider", rider);
        request.getRequestDispatcher("/WEB-INF/jsp/rider/available-rides.jsp").forward(request, response);
    }
    
    private void showMyRides(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int riderId = (Integer) request.getSession().getAttribute("riderId");
        List<Ride> myRides = rideDAO.getRidesByRiderId(riderId);
        
        request.setAttribute("myRides", myRides);
        request.getRequestDispatcher("/WEB-INF/jsp/rider/my-rides.jsp").forward(request, response);
    }
    
    private void showRideDetails(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String rideIdParam = request.getParameter("rideId");
        if (rideIdParam == null || rideIdParam.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Ride ID is required");
            return;
        }
        
        try {
            int rideId = Integer.parseInt(rideIdParam);
            Ride ride = rideDAO.getRideById(rideId);
            
            if (ride == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Ride not found");
                return;
            }
            
            int riderId = (Integer) request.getSession().getAttribute("riderId");
            if (ride.getRiderId() != null && ride.getRiderId() != riderId) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "You can only view your own rides");
                return;
            }
            
            User user = userDAO.getUserById(ride.getUserId());
            request.setAttribute("ride", ride);
            request.setAttribute("user", user);
            request.getRequestDispatcher("/WEB-INF/jsp/rider/ride-details.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid ride ID");
        }
    }
    
    private void acceptRide(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String rideIdParam = request.getParameter("rideId");
        if (rideIdParam == null || rideIdParam.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Ride ID is required");
            return;
        }
        
        try {
            int rideId = Integer.parseInt(rideIdParam);
            int riderId = (Integer) request.getSession().getAttribute("riderId");
            
            Ride ride = rideDAO.getRideById(rideId);
            if (ride == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Ride not found");
                return;
            }
            
            if (!"PENDING".equals(ride.getStatus())) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Ride is not available for acceptance");
                return;
            }
            
            Rider rider = riderDAO.getRiderById(riderId);
            if (rider == null || !rider.isAvailable()) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "You are not available to accept rides");
                return;
            }
            
            // Update ride with rider information
            ride.setRiderId(riderId);
            ride.setStatus("CONFIRMED");
            ride.setDriverName(rider.getName());
            ride.setVehicleNumber(rider.getVehicleNumber());
            ride.setUpdatedAt(new Date());
            
            if (rideDAO.updateRide(ride)) {
                // Update rider availability
                riderDAO.updateRiderAvailability(riderId, false);
                
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": true, \"message\": \"Ride accepted successfully\"}");
            } else {
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": false, \"message\": \"Failed to accept ride\"}");
            }
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid ride ID");
        }
    }
    
    private void rejectRide(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String rideIdParam = request.getParameter("rideId");
        if (rideIdParam == null || rideIdParam.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Ride ID is required");
            return;
        }
        
        try {
            int rideId = Integer.parseInt(rideIdParam);
            int riderId = (Integer) request.getSession().getAttribute("riderId");
            
            Ride ride = rideDAO.getRideById(rideId);
            if (ride == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Ride not found");
                return;
            }
            
            if (ride.getRiderId() == null || ride.getRiderId() != riderId) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "You can only reject your own rides");
                return;
            }
            
            if (!"CONFIRMED".equals(ride.getStatus())) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Ride cannot be rejected in current status");
                return;
            }
            
            // Reset ride to pending and remove rider
            ride.setRiderId(null);
            ride.setStatus("PENDING");
            ride.setDriverName(null);
            ride.setVehicleNumber(null);
            ride.setUpdatedAt(new Date());
            
            if (rideDAO.updateRide(ride)) {
                // Make rider available again
                riderDAO.updateRiderAvailability(riderId, true);
                
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": true, \"message\": \"Ride rejected successfully\"}");
            } else {
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": false, \"message\": \"Failed to reject ride\"}");
            }
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid ride ID");
        }
    }
    
    private void startRide(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String rideIdParam = request.getParameter("rideId");
        if (rideIdParam == null || rideIdParam.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Ride ID is required");
            return;
        }
        
        try {
            int rideId = Integer.parseInt(rideIdParam);
            int riderId = (Integer) request.getSession().getAttribute("riderId");
            
            Ride ride = rideDAO.getRideById(rideId);
            if (ride == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Ride not found");
                return;
            }
            
            if (ride.getRiderId() == null || ride.getRiderId() != riderId) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "You can only start your own rides");
                return;
            }
            
            if (!"CONFIRMED".equals(ride.getStatus())) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Ride cannot be started in current status");
                return;
            }
            
            ride.setStatus("IN_PROGRESS");
            ride.setUpdatedAt(new Date());
            
            if (rideDAO.updateRide(ride)) {
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": true, \"message\": \"Ride started successfully\"}");
            } else {
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": false, \"message\": \"Failed to start ride\"}");
            }
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid ride ID");
        }
    }
    
    private void completeRide(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String rideIdParam = request.getParameter("rideId");
        if (rideIdParam == null || rideIdParam.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Ride ID is required");
            return;
        }
        
        try {
            int rideId = Integer.parseInt(rideIdParam);
            int riderId = (Integer) request.getSession().getAttribute("riderId");
            
            Ride ride = rideDAO.getRideById(rideId);
            if (ride == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Ride not found");
                return;
            }
            
            if (ride.getRiderId() == null || ride.getRiderId() != riderId) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "You can only complete your own rides");
                return;
            }
            
            if (!"IN_PROGRESS".equals(ride.getStatus())) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Ride cannot be completed in current status");
                return;
            }
            
            ride.setStatus("COMPLETED");
            ride.setUpdatedAt(new Date());
            
            if (rideDAO.updateRide(ride)) {
                // Make rider available again and update total rides count accurately
                riderDAO.updateRiderAvailability(riderId, true);
                
                // Update total rides to the actual count of completed rides
                int totalCompletedRides = riderDAO.getTotalCompletedRides(riderId);
                riderDAO.updateTotalRides(riderId, totalCompletedRides);
                
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": true, \"message\": \"Ride completed successfully\"}");
            } else {
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": false, \"message\": \"Failed to complete ride\"}");
            }
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid ride ID");
        }
    }
    
    private void cancelRide(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String rideIdParam = request.getParameter("rideId");
        if (rideIdParam == null || rideIdParam.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Ride ID is required");
            return;
        }
        
        try {
            int rideId = Integer.parseInt(rideIdParam);
            int riderId = (Integer) request.getSession().getAttribute("riderId");
            
            Ride ride = rideDAO.getRideById(rideId);
            if (ride == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Ride not found");
                return;
            }
            
            if (ride.getRiderId() == null || ride.getRiderId() != riderId) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "You can only cancel your own rides");
                return;
            }
            
            if ("COMPLETED".equals(ride.getStatus()) || "CANCELLED".equals(ride.getStatus())) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Ride cannot be cancelled in current status");
                return;
            }
            
            ride.setStatus("CANCELLED");
            ride.setUpdatedAt(new Date());
            
            if (rideDAO.updateRide(ride)) {
                // Make rider available again
                riderDAO.updateRiderAvailability(riderId, true);
                
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": true, \"message\": \"Ride cancelled successfully\"}");
            } else {
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": false, \"message\": \"Failed to cancel ride\"}");
            }
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid ride ID");
        }
    }
}
