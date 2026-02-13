<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Details Summary</title>
    <style>
        .container {
            width: 50%;
            margin: 20px auto;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        .detail-row {
            margin-bottom: 10px;
            padding: 5px 0;
            border-bottom: 1px solid #eee;
        }
        .label {
            font-weight: bold;
            color: #333;
        }
        .value {
            color: #666;
        }
        .back-button {
            background-color: #4CAF50;
            color: white;
            padding: 10px 15px;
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
    </style>
</head>
<body>
    <div class="container">
        <h2>Submitted Employee Details</h2>
        
        <div class="detail-row">
            <span class="label">Employee ID:</span>
            <span class="value"><%= request.getParameter("empId") %></span>
        </div>
        
        <div class="detail-row">
            <span class="label">First Name:</span>
            <span class="value"><%= request.getParameter("firstName") %></span>
        </div>
        
        <div class="detail-row">
            <span class="label">Last Name:</span>
            <span class="value"><%= request.getParameter("lastName") %></span>
        </div>
        
        <div class="detail-row">
            <span class="label">Email:</span>
            <span class="value"><%= request.getParameter("email") %></span>
        </div>
        
        <div class="detail-row">
            <span class="label">Phone Number:</span>
            <span class="value"><%= request.getParameter("phone") %></span>
        </div>
        
        <div class="detail-row">
            <span class="label">Salary:</span>
            <span class="value">$<%= request.getParameter("salary") %></span>
        </div>
        
        <a href="employeeForm.jsp" class="back-button">Add Another Employee</a>
    </div>
</body>
</html>
