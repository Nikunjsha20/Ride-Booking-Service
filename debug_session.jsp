<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Session Debug - Ride Booking Service</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .debug-section { margin: 20px 0; padding: 20px; border: 1px solid #ddd; border-radius: 5px; }
        .info { background-color: #d1ecf1; border-color: #bee5eb; }
        .success { background-color: #d4edda; border-color: #c3e6cb; }
        .warning { background-color: #fff3cd; border-color: #ffeaa7; }
        .error { background-color: #f8d7da; border-color: #f5c6cb; }
        pre { background-color: #f8f9fa; padding: 15px; border-radius: 5px; overflow-x: auto; }
        .attribute { margin: 10px 0; padding: 10px; background-color: #f8f9fa; border-radius: 5px; }
    </style>
</head>
<body>
    <h1>🔍 Session Debug Information</h1>
    
    <div class="debug-section info">
        <h2>📋 Current Session Status</h2>
        <p>This page shows all session attributes and helps debug login issues.</p>
    </div>

    <div class="debug-section">
        <h2>🔑 Session Information</h2>
        <%
        HttpSession session = request.getSession(false);
        if (session != null) {
            out.println("<div class='success'>");
            out.println("<p><strong>✅ Session exists</strong></p>");
            out.println("<p><strong>Session ID:</strong> " + session.getId() + "</p>");
            out.println("<p><strong>Creation Time:</strong> " + new java.util.Date(session.getCreationTime()) + "</p>");
            out.println("<p><strong>Last Accessed:</strong> " + new java.util.Date(session.getLastAccessedTime()) + "</p>");
            out.println("</div>");
        } else {
            out.println("<div class='error'>");
            out.println("<p><strong>❌ No session found</strong></p>");
            out.println("</div>");
        }
        %>
    </div>

    <div class="debug-section">
        <h2>👤 Session Attributes</h2>
        <%
        if (session != null) {
            java.util.Enumeration<String> attributeNames = session.getAttributeNames();
            boolean hasAttributes = false;
            
            while (attributeNames.hasMoreElements()) {
                String attributeName = attributeNames.nextElement();
                Object attributeValue = session.getAttribute(attributeName);
                hasAttributes = true;
                
                out.println("<div class='attribute'>");
                out.println("<strong>" + attributeName + ":</strong> ");
                if (attributeValue != null) {
                    out.println(attributeValue.toString());
                    out.println(" <em>(Type: " + attributeValue.getClass().getSimpleName() + ")</em>");
                } else {
                    out.println("<em>null</em>");
                }
                out.println("</div>");
            }
            
            if (!hasAttributes) {
                out.println("<div class='warning'>");
                out.println("<p><strong>⚠️ No session attributes found</strong></p>");
                out.println("</div>");
            }
        }
        %>
    </div>

    <div class="debug-section">
        <h2>🎯 Expected Session Attributes for Rider</h2>
        <p>After successful rider login, you should see:</p>
        <ul>
            <li><strong>rider</strong> - Rider object</li>
            <li><strong>riderId</strong> - Integer rider ID</li>
            <li><strong>riderName</strong> - String rider name</li>
            <li><strong>userType</strong> - String "rider"</li>
        </ul>
    </div>

    <div class="debug-section">
        <h2>🎯 Expected Session Attributes for User</h2>
        <p>After successful user login, you should see:</p>
        <ul>
            <li><strong>user</strong> - User object</li>
            <li><strong>userId</strong> - Integer user ID</li>
            <li><strong>userName</strong> - String user name</li>
            <li><strong>userType</strong> - String "user"</li>
        </ul>
    </div>

    <div class="debug-section warning">
        <h2>🔍 Common Issues</h2>
        <p><strong>If you see "Something went wrong":</strong></p>
        <ol>
            <li><strong>Missing riderId:</strong> The session doesn't have riderId attribute</li>
            <li><strong>Database Error:</strong> Can't retrieve rider from database</li>
            <li><strong>JSP Error:</strong> Error in dashboard.jsp file</li>
            <li><strong>Path Issue:</strong> Wrong redirect path in LoginServlet</li>
        </ol>
    </div>

    <div class="debug-section">
        <h2>🧪 Test Actions</h2>
        <p><strong>To test:</strong></p>
        <ol>
            <li>Go to <a href="login.jsp">login page</a></li>
            <li>Login as rider: mike@rider.com / password123</li>
            <li>Come back to this page to see session attributes</li>
            <li>Then try accessing <a href="rider/dashboard">rider dashboard</a></li>
        </ol>
    </div>

    <div class="debug-section info">
        <h2>📊 Current Status</h2>
        <%
        if (session != null) {
            if (session.getAttribute("riderId") != null) {
                out.println("<p><strong>✅ Rider session detected</strong></p>");
                out.println("<p>You should be able to access the rider dashboard.</p>");
            } else if (session.getAttribute("userId") != null) {
                out.println("<p><strong>✅ User session detected</strong></p>");
                out.println("<p>You are logged in as a user, not a rider.</p>");
            } else {
                out.println("<p><strong>⚠️ Session exists but no user/rider ID found</strong></p>");
                out.println("<p>This might cause login issues.</p>");
            }
        } else {
            out.println("<p><strong>❌ No session found</strong></p>");
            out.println("<p>Please login first.</p>");
        }
        %>
    </div>

    <script>
        console.log('Session Debug Page Loaded');
        console.log('Session ID:', '<%= session != null ? session.getId() : "No session" %>');
    </script>
</body>
</html>
