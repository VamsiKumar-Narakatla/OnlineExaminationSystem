<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Online Examination System</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <style>
        body {
            background: linear-gradient(to right, #1e3a8a, #3b82f6);
            font-family: Arial, sans-serif;
            text-align: center;
            padding-top: 70px;
            color: white;
        }

        .container {
            width: 70%;
            margin: auto;
            background: #ffffff;
            padding: 50px 40px;
            border-radius: 15px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.25);
        }

        h1 {
            font-size: 32px;
            color: #1e3a8a;
            margin-bottom: 20px;
        }

        p {
            font-size: 18px;
            color: #444;
            margin-bottom: 30px;
        }

        .btn {
            display: block;
            width: 80%;
            padding: 14px;
            margin: 15px auto;
            color: white;
            font-size: 18px;
            font-weight: bold;
            text-decoration: none;
            border-radius: 8px;
            transition: 0.3s;
        }

        .btn:hover {
            opacity: 0.85;
            transform: scale(1.03);
        }

        .login-btn {
            background: #2563eb;
        }

        .register-btn {
            background: #16a34a;
        }

        .admin-btn {
            background: #dc2626;
        }
    </style>

</head>

<body>

<div class="container">
    <h1>Online Examination System</h1>

    <p>
        Start your learning journey with online tests.  
        Login if you already have an account, otherwise register.  
        Admins can manage exams using the Admin Login.
    </p>

    <a class="btn login-btn"
       href="${pageContext.request.contextPath}/jsp/login.jsp">
        User Login
    </a>

    <a class="btn register-btn"
       href="${pageContext.request.contextPath}/jsp/register.jsp">
        Register
    </a>

    <a class="btn admin-btn"
       href="${pageContext.request.contextPath}/jsp/admin-login.jsp">
        Admin Login
    </a>
</div>

</body>
</html>
