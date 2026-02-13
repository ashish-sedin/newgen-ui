<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Post Text</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f2f5;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .post-container {
            background-color: #ffffff;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            width: 400px;
        }
        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
        }
        textarea {
            width: 100%;
            height: 150px;
            padding: 10px;
            border-radius: 5px;
            border: 1px solid #ccc;
            font-family: inherit;
            font-size: 1em;
            resize: vertical;
            margin-bottom: 20px;
        }
        .post-button {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 5px;
            background-color: #007bff;
            color: white;
            font-size: 1.1em;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
        .post-button:hover {
            background-color: #0056b3;
        }
        .confirmation-message {
            text-align: center;
            color: #28a745;
            font-weight: 600;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <div class="post-container">
        <h2>Post a Message</h2>
        <%
            String message = request.getParameter("message");
            boolean posted = false;
            if (message != null && !message.trim().isEmpty()) {
                application.setAttribute("postedMessage", message);
                posted = true;
            }
        %>
        <form action="post.jsp" method="post">
            <textarea name="message" placeholder="Enter your text here..."></textarea>
            <button type="submit" class="post-button">Post</button>
        </form>
        <%
            if (posted) {
        %>
            <div class="confirmation-message">Message posted successfully!</div>
        <%
            }
        %>
    </div>
</body>
</html>