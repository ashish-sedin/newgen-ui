<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.feedback.config.ConfigLoader" %>
<%!
    private static final ConfigLoader configLoader = ConfigLoader.getInstance();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Welcome</title>
    <style>
        body, html {
            margin: 0;
            padding: 0;
            width: 300px;
            height: 200px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #ece9e6, #ffffff);
            color: #333;
            overflow: hidden;
        }
        .welcome-container {
            text-align: center;
            padding: 20px;
            border-radius: 10px;
            background-color: rgba(255, 255, 255, 0.7);
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }
        .welcome-message {
            font-size: 1.2em;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <div class="welcome-container">
        <%
            String userName = request.getParameter("userName");
            String fullName = "";

            if (userName != null && !userName.trim().isEmpty()) {
                Connection conn = null;
                PreparedStatement pstmt = null;
                ResultSet rs = null;

                try {
                    Class.forName(configLoader.getProperty("spring.datasource.driver-class-name"));
                    conn = DriverManager.getConnection(
                        configLoader.getProperty("spring.datasource.url"),
                        configLoader.getProperty("spring.datasource.username"),
                        configLoader.getProperty("spring.datasource.password")
                    );

                    String sql = "SELECT PersonalName, FamilyName FROM PDBUSER WHERE UserName = ?";
                    pstmt = conn.prepareStatement(sql);
                    pstmt.setString(1, userName);
                    rs = pstmt.executeQuery();

                    if (rs.next()) {
                        String personalName = rs.getString("PersonalName");
                        String familyName = rs.getString("FamilyName");
                        if (personalName != null && familyName != null) {
                            fullName = "(" + personalName + " " + familyName + ")";
                        }
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                } finally {
                    if (rs != null) try { rs.close(); } catch (SQLException e) { e.printStackTrace(); }
                    if (pstmt != null) try { pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
                    if (conn != null) try { conn.close(); } catch (SQLException e) { e.printStackTrace(); }
                }
            }
        %>
        <div class="welcome-message" id="welcomeMessage">
            <% if (userName != null && !userName.trim().isEmpty()) { %>
                Welcome, <%= userName %> <%= fullName %>
            <% } %>
        </div>
    </div>

    <script>
        (function () {
            // Only run this script if the userName parameter is not already in the URL
            if (!window.location.search.includes("userName=")) {
                let userName = "Guest";
                try {
                    if (window.parent && window.parent.userName) {
                        userName = window.parent.userName;
                    }
                } catch (e) {
                    console.warn("Could not access parent userName:", e);
                }

                // Reload the page with the userName as a query parameter
                window.location.search = "?userName=" + encodeURIComponent(userName);
            }
        })();
    </script>
</body>
</html>
