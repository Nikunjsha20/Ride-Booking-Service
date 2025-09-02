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
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

public class BookingServlet extends HttpServlet {
    private RideDAO rideDAO;

    @Override
    public void init() throws ServletException {
        rideDAO = new RideDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Check if user is logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        // Forward to booking page
        request.getRequestDispatcher("bookRide.jsp").forward(request, response);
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
        String pickup = request.getParameter("pickup");
        String drop = request.getParameter("drop");
        String rideType = request.getParameter("rideType");
        String rideDateStr = request.getParameter("rideDate");
        
        // Validate input
        if (pickup == null || pickup.trim().isEmpty()) {
            request.setAttribute("error", "Pickup location is required");
            request.setAttribute("drop", drop);
            request.setAttribute("rideType", rideType);
            request.setAttribute("rideDate", rideDateStr);
            request.getRequestDispatcher("bookRide.jsp").forward(request, response);
            return;
        }
        
        if (drop == null || drop.trim().isEmpty()) {
            request.setAttribute("error", "Drop location is required");
            request.setAttribute("pickup", pickup);
            request.setAttribute("rideType", rideType);
            request.setAttribute("rideDate", rideDateStr);
            request.getRequestDispatcher("bookRide.jsp").forward(request, response);
            return;
        }
        
        if (rideType == null || rideType.trim().isEmpty()) {
            request.setAttribute("error", "Ride type is required");
            request.setAttribute("pickup", pickup);
            request.setAttribute("drop", drop);
            request.setAttribute("rideDate", rideDateStr);
            request.getRequestDispatcher("bookRide.jsp").forward(request, response);
            return;
        }
        
        if (rideDateStr == null || rideDateStr.trim().isEmpty()) {
            request.setAttribute("error", "Ride date is required");
            request.setAttribute("pickup", pickup);
            request.setAttribute("drop", drop);
            request.setAttribute("rideType", rideType);
            request.getRequestDispatcher("bookRide.jsp").forward(request, response);
            return;
        }
        
        try {
            // Parse ride date
            SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
            Date rideDate = dateFormat.parse(rideDateStr);
            
            // Check if ride date is in the future
            if (rideDate.before(new Date(System.currentTimeMillis()))) {
                request.setAttribute("error", "Ride date must be in the future");
                request.setAttribute("pickup", pickup);
                request.setAttribute("drop", drop);
                request.setAttribute("rideType", rideType);
                request.setAttribute("rideDate", rideDateStr);
                request.getRequestDispatcher("bookRide.jsp").forward(request, response);
                return;
            }
            
            // Create ride object
            Ride ride = new Ride(userId, pickup.trim(), drop.trim(), rideType.trim(), rideDate);
            
            if (rideDAO.createRide(ride)) {
                // Booking successful
                request.setAttribute("success", "Ride booked successfully! Your booking ID is: " + ride.getId());
                request.getRequestDispatcher("dashboard.jsp").forward(request, response);
            } else {
                // Booking failed
                request.setAttribute("error", "Booking failed. Please try again.");
                request.setAttribute("pickup", pickup);
                request.setAttribute("drop", drop);
                request.setAttribute("rideType", rideType);
                request.setAttribute("rideDate", rideDateStr);
                request.getRequestDispatcher("bookRide.jsp").forward(request, response);
            }
            
        } catch (ParseException e) {
            request.setAttribute("error", "Invalid date format. Please use the date picker.");
            request.setAttribute("pickup", pickup);
            request.setAttribute("drop", drop);
            request.setAttribute("rideType", rideType);
            request.setAttribute("rideDate", rideDateStr);
            request.getRequestDispatcher("bookRide.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred during booking. Please try again.");
            request.setAttribute("pickup", pickup);
            request.setAttribute("drop", drop);
            request.setAttribute("rideType", rideType);
            request.setAttribute("rideDate", rideDateStr);
            request.getRequestDispatcher("bookRide.jsp").forward(request, response);
        }
    }
}
