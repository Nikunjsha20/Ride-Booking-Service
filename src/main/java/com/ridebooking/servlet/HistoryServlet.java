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
import java.util.List;

public class HistoryServlet extends HttpServlet {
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
        
        int userId = (Integer) session.getAttribute("userId");
        
        try {
            // Get ride history
            List<Ride> rideHistory = rideDAO.getRideHistory(userId);
            request.setAttribute("rideHistory", rideHistory);
            
            // Get active rides
            List<Ride> activeRides = rideDAO.getActiveRides(userId);
            request.setAttribute("activeRides", activeRides);
            
            // Forward to history page
            request.getRequestDispatcher("history.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred while fetching ride history.");
            request.getRequestDispatcher("history.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Redirect to GET method
        doGet(request, response);
    }
}
