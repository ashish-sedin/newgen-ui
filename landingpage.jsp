<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Landing Page</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.0/css/all.min.css">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f0f2f5;
            max-height: 70px;
            overflow-y: auto;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 10px 20px 0 20px;
        }
        .grid-container {
            display: flex;
            flex-wrap: nowrap;
            overflow-x: auto;
            padding-bottom: 20px;
        }
        .tile {
            background-color: #ffffff;
            border-radius: 10px;
            padding: 25px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease-in-out;
            text-decoration: none;
            color: #333;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            width: 220px;
            margin-right: 30px;
        }
        .tile:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 15px rgba(0,0,0,0.1);
            background-color: #0f4017;
            color: #ffffff;
        }
        .tile i {
            font-size: 40px;
            margin-bottom: 15px;
            transition: color 0.3s ease;
        }
        .tile:hover i {
            color: #ffffff;
        }
        .tile h3 {
            margin: 0;
            font-size: 1.1em;
            font-weight: 600;
        }
    </style>
</head>
<body>
    

    <div class="container">
        <div class="grid-container">
            <a href="eoffice.jsp" class="tile">
                <i class="fas fa-building"></i>
                <h3>Eoffice</h3>
            </a>
            <a href="rti.jsp" class="tile">
                <i class="fas fa-info-circle"></i>
                <h3>RTI</h3>
            </a>
            <a href="legal_case_management_system.jsp" class="tile">
                <i class="fas fa-gavel"></i>
                <h3>Legal Case Management System</h3>
            </a>
            <a href="posh.jsp" class="tile">
                <i class="fas fa-female"></i>
                <h3>POSH</h3>
            </a>
            <a href="external_training_approval.jsp" class="tile">
                <i class="fas fa-graduation-cap"></i>
                <h3>External Training Approval</h3>
            </a>
            <a href="grievance.jsp" class="tile">
                <i class="fas fa-comments"></i>
                <h3>Grievance</h3>
            </a>
            <a href="ministry_query.jsp" class="tile">
                <i class="fas fa-university"></i>
                <h3>Ministry Query</h3>
            </a>
        </div>
    </div>
</body>
</html>
