<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta http-equiv="refresh" content="5">
    <title>Posted Message</title>
    <style>
        body, html {
            margin: 0;
            padding: 0;
            width: 300px;
            height: 225px;
            font-family: sans-serif;
            background-color: #fff;
            color: #333;
        }
        .display-container {
            padding: 15px;
            word-wrap: break-word;
        }
    </style>
</head>
<body>
    <div class="display-container">
        <%
            String message = (String) application.getAttribute("postedMessage");
            if (message != null && !message.trim().isEmpty()) {
                out.println(message);
            } else {
                out.println("No message posted yet.");
            }
        %>
    </div>
</body>
</html>