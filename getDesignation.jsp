<%@ page language="java" contentType="application/json; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.feedback.config.ConfigLoader" %>
<%!
    private static final ConfigLoader CONFIG = ConfigLoader.getInstance();

    private static String escapeJson(String value) {
        if (value == null) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < value.length(); i++) {
            char c = value.charAt(i);
            switch (c) {
                case '"':
                    sb.append("\\\"");
                    break;
                case '\\':
                    sb.append("\\\\");
                    break;
                case '\b':
                    sb.append("\\b");
                    break;
                case '\f':
                    sb.append("\\f");
                    break;
                case '\n':
                    sb.append("\\n");
                    break;
                case '\r':
                    sb.append("\\r");
                    break;
                case '\t':
                    sb.append("\\t");
                    break;
                default:
                    if (c < 0x20 || c > 0x7E) {
                        sb.append(String.format("\\u%04x", (int) c));
                    } else {
                        sb.append(c);
                    }
            }
        }
        return sb.toString();
    }
%>
<%
    response.setContentType("application/json; charset=UTF-8");
    response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate, max-age=0");

    String userName = request.getParameter("userName");
    boolean success = false;
    boolean connectionEstablished = false;
    String errorMessage = null;
    boolean found = false;
    String designation = null;
    String personalName = null;
    String familyName = null;

    if (userName != null && !userName.trim().isEmpty()) {
        String sql = "SELECT Designation FROM ng_mast_aduserdetails WHERE User_Name = ?";

        try {
            Class.forName(CONFIG.getProperty("spring.datasource.driver-class-name"));
            try (Connection conn = DriverManager.getConnection(
                    CONFIG.getProperty("spring.datasource.url"),
                    CONFIG.getProperty("spring.datasource.username"),
                    CONFIG.getProperty("spring.datasource.password"));
                 PreparedStatement stmt = conn.prepareStatement(sql)) {

                connectionEstablished = true;
                stmt.setString(1, userName.trim());

                try (ResultSet rs = stmt.executeQuery()) {
                    if (rs.next()) {
                        found = true;
                        designation = rs.getString("Designation");
                    }
                }

                success = true;
            }
        } catch (Exception e) {
            errorMessage = e.getMessage();
            e.printStackTrace();
        }
    }

    StringBuilder json = new StringBuilder();
    json.append("{");
    json.append("\"success\":").append(success ? "true" : "false");
    json.append(",\"found\":").append(found ? "true" : "false");
    json.append(",\"connection\":").append(connectionEstablished ? "true" : "false");
    json.append(",\"designation\":");
    json.append(designation != null ? "\"" + escapeJson(designation) + "\"" : "null");
    json.append(",\"personalName\":");
    json.append(personalName != null ? "\"" + escapeJson(personalName) + "\"" : "null");
    json.append(",\"familyName\":");
    json.append(familyName != null ? "\"" + escapeJson(familyName) + "\"" : "null");
    json.append(",\"error\":");
    json.append(errorMessage != null ? "\"" + escapeJson(errorMessage) + "\"" : "null");
    json.append("}");

    out.write(json.toString());
%>
