<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Feedback Submission</title>
    <style>
        .container {
            width: 80%;
            margin: 20px auto;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        .header {
            background-color: #0066cc;
            color: white;
            padding: 10px;
            margin: -20px -20px 20px -20px;
            border-radius: 5px 5px 0 0;
        }
        .feedback-summary {
            margin: 20px 0;
            padding: 15px;
            background-color: #f9f9f9;
            border-radius: 4px;
        }
        .section {
            margin: 15px 0;
            padding: 10px;
            border-left: 4px solid #0066cc;
            background-color: #f5f5f5;
        }
        .detail-row {
            margin: 10px 0;
        }
        .label {
            font-weight: bold;
            color: #333;
        }
        .value {
            color: #666;
            margin-left: 10px;
        }
        .back-button {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            margin-top: 20px;
        }
        .back-button:hover {
            background-color: #45a049;
        }
        .error-message {
            background-color: #ffebee;
            color: #c62828;
            padding: 15px;
            margin: 10px 0;
            border-left: 4px solid #c62828;
            border-radius: 4px;
        }
        .success-message {
            background-color: #e8f5e9;
            color: #2e7d32;
            padding: 15px;
            margin: 10px 0;
            border-left: 4px solid #2e7d32;
            border-radius: 4px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h2>Feedback Submission Summary</h2>
        </div>

        <%
            String errorMessage = (String)request.getAttribute("errorMessage");
            String sessionId = (String)request.getAttribute("sessionId");
            if (errorMessage != null && !errorMessage.isEmpty()) {
        %>
            <div class="error-message">
                <strong>Error:</strong> <%= errorMessage %>
            </div>
        <%
            } else if (sessionId != null && !sessionId.isEmpty()) {
        %>
            <div class="success-message">
                <strong>Success!</strong> Your feedback has been processed successfully.
            </div>
        <%
            }
        %>

        <div class="feedback-summary">
            <div class="section">
                <h3>Training Details</h3>
                <div class="detail-row">
                    <span class="label">Session ID:</span>
                    <span class="value"><%= request.getAttribute("sessionId") %></span>
                </div>
                <div class="detail-row">
                    <span class="label">Training Name:</span>
                    <span class="value"><%= request.getAttribute("trainingName") %></span>
                </div>
                <div class="detail-row">
                    <span class="label">Training Date:</span>
                    <span class="value"><%= request.getAttribute("trainingDate") %></span>
                </div>
                <div class="detail-row">
                    <span class="label">Employee Code:</span>
                    <span class="value"><%= request.getAttribute("employeeCode") %></span>
                </div>
                <div class="detail-row">
                    <span class="label">Participant Name:</span>
                    <span class="value"><%= request.getAttribute("participantName") %></span>
                </div>
            </div>

            <div class="section">
                <h3>Before Training Ratings</h3>
                <div class="detail-row">
                    <span class="label">Awareness Level:</span>
                    <span class="value"><%= request.getParameter("preAwareness") %></span>
                </div>
                <div class="detail-row">
                    <span class="label">Understanding Level:</span>
                    <span class="value"><%= request.getParameter("preUnderstanding") %></span>
                </div>
                <div class="detail-row">
                    <span class="label">Confidence Level:</span>
                    <span class="value"><%= request.getParameter("preConfidence") %></span>
                </div>
            </div>

            <div class="section">
                <h3>After Training Ratings</h3>
                <div class="detail-row">
                    <span class="label">Awareness Level:</span>
                    <span class="value"><%= request.getParameter("postAwareness") %></span>
                </div>
                <div class="detail-row">
                    <span class="label">Understanding Level:</span>
                    <span class="value"><%= request.getParameter("postUnderstanding") %></span>
                </div>
                <div class="detail-row">
                    <span class="label">Confidence Level:</span>
                    <span class="value"><%= request.getParameter("postConfidence") %></span>
                </div>
            </div>
        </div>

        <div style="text-align: center;">
            <a href="trainingFeedback.jsp" class="back-button">Submit Another Feedback</a>
        </div>
    </div>
</body>
</html>
