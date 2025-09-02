<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.ridebooking.dao.RiderDAO" %>
<%@ page import="com.ridebooking.model.Rider" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rider Database Test</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .test-section { margin: 20px 0; padding: 20px; border: 1px solid #ddd; border-radius: 5px; }
        .success { background-color: #d4edda; border-color: #c3e6cb; }
        .error { background-color: #f8d7da; border-color: #f5c6cb; }
        .info { background-color: #d1ecf1; border-color: #bee5eb; }
        pre { background-color: #f8f9fa; padding: 15px; border-radius: 5px; overflow-x: auto; }
    </style>
</head>
<body>
    <h1>🧪 Rider Database Connection Test</h1>
    
    <div class="test-section info">
        <h2>📋 Testing Rider Database Connection</h2>
        <p>This page tests the rider database connection and data retrieval.</p>
    </div>

    <%
    try {
        RiderDAO riderDAO = new RiderDAO();
        
        // Test 1: Get all riders
        out.println("<div class='test-section'>");
        out.println("<h3>Test 1: Get All Riders</h3>");
        List<Rider> allRiders = riderDAO.getAllRiders();
        if (allRiders != null && !allRiders.isEmpty()) {
            out.println("<div class='success'>");
            out.println("<p>✅ Successfully retrieved " + allRiders.size() + " riders:</p>");
            out.println("<ul>");
            for (Rider rider : allRiders) {
                out.println("<li><strong>" + rider.getName() + "</strong> (" + rider.getEmail() + ") - " + rider.getStatus() + "</li>");
            }
            out.println("</ul>");
            out.println("</div>");
        } else {
            out.println("<div class='error'>");
            out.println("<p>❌ No riders found in database</p>");
            out.println("</div>");
        }
        out.println("</div>");
        
        // Test 2: Get specific rider by email
        out.println("<div class='test-section'>");
        out.println("<h3>Test 2: Get Rider by Email (mike@rider.com)</h3>");
        Rider mike = riderDAO.getRiderByEmail("mike@rider.com");
        if (mike != null) {
            out.println("<div class='success'>");
            out.println("<p>✅ Successfully retrieved Mike Johnson:</p>");
            out.println("<pre>ID: " + mike.getId() + "\nName: " + mike.getName() + "\nEmail: " + mike.getEmail() + "\nStatus: " + mike.getStatus() + "\nVehicle: " + mike.getVehicleType() + " - " + mike.getVehicleNumber() + "</pre>");
            out.println("</div>");
        } else {
            out.println("<div class='error'>");
            out.println("<p>❌ Could not retrieve rider with email: mike@rider.com</p>");
            out.println("</div>");
        }
        out.println("</div>");
        
        // Test 3: Get rider by ID
        if (mike != null) {
            out.println("<div class='test-section'>");
            out.println("<h3>Test 3: Get Rider by ID (" + mike.getId() + ")</h3>");
            Rider riderById = riderDAO.getRiderById(mike.getId());
            if (riderById != null) {
                out.println("<div class='success'>");
                out.println("<p>✅ Successfully retrieved rider by ID:</p>");
                out.println("<pre>Name: " + riderById.getName() + "\nEmail: " + riderById.getEmail() + "</pre>");
                out.println("</div>");
            } else {
                out.println("<div class='error'>");
                out.println("<p>❌ Could not retrieve rider by ID: " + mike.getId() + "</p>");
                out.println("</div>");
            }
            out.println("</div>");
        }
        
    } catch (Exception e) {
        out.println("<div class='test-section error'>");
        out.println("<h3>❌ Error During Testing</h3>");
        out.println("<p><strong>Error:</strong> " + e.getMessage() + "</p>");
        out.println("<pre>" + e.toString() + "</pre>");
        out.println("<p><strong>Stack Trace:</strong></p>");
        out.println("<pre>");
        e.printStackTrace(new java.io.PrintWriter(out));
        out.println("</pre>");
        out.println("</div>");
    }
    %>
    
    <div class="test-section info">
        <h2>🔍 Troubleshooting</h2>
        <p>If you see errors above:</p>
        <ol>
            <li><strong>Database Connection:</strong> Check if MySQL is running and accessible</li>
            <li><strong>Table Structure:</strong> Verify the riders table exists with correct columns</li>
            <li><strong>Sample Data:</strong> Make sure sample riders were inserted</li>
            <li><strong>Database URL:</strong> Check database connection settings</li>
        </ol>
    </div>
    
    <div class="test-section">
        <h2>📊 Expected Results</h2>
        <p>You should see:</p>
        <ul>
            <li>✅ At least 2-3 riders in the database</li>
            <li>✅ Mike Johnson (mike@rider.com) retrievable by email</li>
            <li>✅ Rider retrievable by ID</li>
            <li>✅ No SQL exceptions or connection errors</li>
        </ul>
    </div>
    
    <script>
        console.log('Rider Database Test Page Loaded');
    </script>
</body>
</html>
