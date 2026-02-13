<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Custom Navigation</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.0/css/all.min.css">
    <style>
        body, html {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f4f4;
            width: 300px;
            height: 600px;
        }
        .nav-panel {
            width: 300px;
            height: 600px;
            background-color: #333;
            color: white;
            padding-top: 20px;
        }
        .nav-panel h2 {
            text-align: center;
            color: #fff;
            margin-bottom: 30px;
        }
        .nav-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        .nav-list li {
            padding: 15px 20px;
            border-bottom: 1px solid #444;
        }
        .nav-list a {
            text-decoration: none;
            color: white;
            display: flex;
            align-items: center;
            transition: background-color 0.3s ease;
            cursor: pointer;
        }
        .nav-list a:hover {
            background-color: #555;
        }
        .nav-list i {
            margin-right: 15px;
            width: 20px;
            text-align: center;
        }
    </style>
    <script>
        function loadWorklist(qid, qname, qtype, allowResign, orderBy, sortOrder, batchSize, batchingFlag) {

            window.parent.iFrameWorkitemListRef.ReloadWorkitemList(qid, qname, qtype, allowResign, orderBy, sortOrder, batchSize, batchingFlag);
        }
    </script>
</head>
<body>
    <div class="nav-panel">
        <h2>Navigation</h2>
        <ul class="nav-list">
            <li><a onclick="loadWorklist('0', 'My Queue', '', '', '', '', '20', '')"><i class="fas fa-inbox"></i> My Inbox</a></li>
            <li><a onclick="loadWorklist('111', 'EOFFICE', 'I', 'N', '31', 'A', '20', '')"><i class="fas fa-building"></i> Eoffice</a></li>
            <li><a onclick="loadWorklist('36', 'RTI_Initiator', 'I', 'N', '31', 'A', '20', '')"><i class="fas fa-info-circle"></i> RTI</a></li>
            <li><a onclick="loadWorklist('206', 'Legal Case Management', 'I', 'N', '31', 'A', '20', '')"><i class="fas fa-gavel"></i> Legal Case Management</a></li>
            <li><a onclick="loadWorklist('138', 'Training_Approval_Training_Approval', 'I', 'N', '31', 'A', '20', '')"><i class="fas fa-graduation-cap"></i> External Training</a></li>
            <li><a onclick="loadWorklist('152', 'Posh process_Initiator', 'I', 'N', '31', 'A', '20', '')"><i class="fas fa-female"></i> Posh</a></li>
            <li><a onclick="loadWorklist('67', '08-Disciplinary Action- Grievance Management', 'I', 'N', '31', 'A', '20', '')"><i class="fas fa-comments"></i> Grievance</a></li>
            <li><a onclick="loadWorklist('201', 'MinistryQuery_Initiator', 'I', 'N', '31', 'A', '20', '')"><i class="fas fa-university"></i> Ministry Query</a></li>
        </ul>
    </div>
</body>
</html>