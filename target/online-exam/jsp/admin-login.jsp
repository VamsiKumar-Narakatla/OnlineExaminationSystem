<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Login</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <style>
        body {
            background: linear-gradient(to right, #1e3a8a, #3b82f6);
            font-family: Arial, sans-serif;
            text-align: center;
            padding-top: 60px;
        }

        .container {
            width: 70%;
            margin: auto;
            background: #ffffff;
            padding: 45px 40px;
            border-radius: 15px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.25);
        }

        h2 {
            font-size: 30px;
            color: #1e3a8a;
            margin-bottom: 25px;
        }

        form {
            width: 80%;
            margin: auto;
            text-align: left;
        }

        label {
            display: block;
            margin-top: 18px;
            font-size: 16px;
            font-weight: bold;
            color: #333;
        }

        input {
            width: 100%;
            padding: 12px;
            font-size: 16px;
            margin-top: 6px;
            border-radius: 6px;
            border: 1px solid #777;
        }

        button {
            margin-top: 25px;
            width: 100%;
            padding: 12px;
            font-size: 17px;
            background: #1d4ed8;
            color: white;
            font-weight: bold;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: #1e3a8a;
            transform: scale(1.03);
        }

        .back-link {
            display: inline-block;
            margin-top: 25px;
            font-size: 16px;
            background: #334155;
            color: white;
            padding: 10px 18px;
            border-radius: 6px;
            text-decoration: none;
        }

        .back-link:hover {
            opacity: 0.85;
        }

        .info-text {
            font-size: 16px;
            color: #444;
            width: 80%;
            margin: auto;
            margin-bottom: 20px;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Admin Login Panel</h2>

    <p class="info-text">
        Only authorized administrators can access this dashboard.  
        Please enter correct credentials to continue.
    </p>

    <form method="post" action="${pageContext.request.contextPath}/servlet/AdminLoginServlet">

        <label>Username</label>
        <input name="username" placeholder="Enter admin username" required />

        <label>Password</label>
        <input type="password" name="password" placeholder="Enter admin password" required />

        <button type="submit">Login</button>
    </form>

    <a class="back-link" href="${pageContext.request.contextPath}/jsp/index.jsp">← Back</a>

</div>

</body>
</html>
