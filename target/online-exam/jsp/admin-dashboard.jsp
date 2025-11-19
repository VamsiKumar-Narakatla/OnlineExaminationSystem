<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!doctype html>
<html>
<head>
    <meta charset="utf-8">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <style>
        .admin-box {
            background: #fef3c7;
            padding: 30px;
            border-radius: 12px;
            width: 70%;
            margin: auto;
            box-shadow: 0 0 10px rgba(0,0,0,0.2);
            text-align: center;
        }
        .admin-title {
            color: #b45309;
            font-size: 26px;
            margin-bottom: 10px;
        }
        .admin-subtitle {
            color: #78350f;
            font-size: 16px;
            margin-bottom: 25px;
        }
        .btn-admin {
            display: inline-block;
            padding: 12px 20px;
            margin: 10px;
            background: #2563eb;
            color: white;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
        }
        .btn-home {
            background: #16a34a;
        }
    </style>
</head>

<body style="background:#fff7ed;">

<div class="container">
    
    <div class="admin-box">
        <h2 class="admin-title">Admin Dashboard</h2>
        <p class="admin-subtitle">Manage questions, exams and monitor the system easily.</p>

        <a class="btn-admin" 
           href="${pageContext.request.contextPath}/servlet/AddQuestionServlet">
            ➕ Add New Question
        </a>

        <a class="btn-admin btn-home" 
           href="${pageContext.request.contextPath}/jsp/index.jsp">
            🏠 Home
        </a>
    </div>

</div>

</body>
</html>
