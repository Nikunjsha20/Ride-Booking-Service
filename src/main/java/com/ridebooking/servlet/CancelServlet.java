package com.ridebooking.servlet;

import com.ridebooking.dao.RideDAO;
import com.ridebooking.model.Ride;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class CancelServlet extends HttpServlet {
    private RideDAO rideDAO;

    @Override
    public void init() throws ServletException {
        rideDAO = new RideDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Check if user is logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        int userId = (Integer) session.getAttribute("userId");
        String rideIdStr = request.getParameter("rideId");
        
        if (rideIdStr == null || rideIdStr.trim().isEmpty()) {
            response.sendRedirect("history");
            return;
        }
        
        try {
            int rideId = Integer.parseInt(rideIdStr);
            
            // Get ride details
            Ride ride = rideDAO.getRideById(rideId);
            if (ride == null || ride.getUserId() != userId) {
                response.sendRedirect("history");
                return;
            }
            
            // Check if ride can be cancelled
            if ("COMPLETED".equals(ride.getStatus()) || "CANCELLED".equals(ride.getStatus())) {
                response.sendRedirect("history");
                return;
            }
            
            // Cancel the ride
            if (rideDAO.cancelRide(rideId)) {
                // Cancellation successful
                response.sendRedirect("history");
            } else {
                // Cancellation failed
                response.sendRedirect("history");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect("history");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("history");
        }
    }
}
