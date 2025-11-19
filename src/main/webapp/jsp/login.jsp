<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!doctype html>
<html>
<head>
    <meta charset="utf-8">
    <title>Login</title>

    <!-- Main CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <style>
        body {
            background: linear-gradient(to right, #4a90e2, #005c97);
            font-family: Arial, sans-serif;
            color: #333;
        }

        .container {
            width: 70%;
            margin: 50px auto;
            background: #ffffff;
            padding: 40px 50px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            color: #005c97;
            margin-bottom: 20px;
        }

        p {
            font-size: 15px;
            margin-bottom: 25px;
            text-align: center;
            color: #444;
        }

        label {
            font-weight: bold;
            display: block;
            margin-top: 15px;
        }

        input {
            width: 100%;
            padding: 12px;
            margin-top: 5px;
            border-radius: 6px;
            border: 1px solid #aaa;
            font-size: 15px;
        }

        button {
            margin-top: 25px;
            width: 100%;
            padding: 12px;
            background: #005c97;
            color: white;
            font-size: 17px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: #003a63;
        }

        .back {
            display: inline-block;
            margin-top: 20px;
            color: #005c97;
            text-decoration: none;
            font-weight: bold;
        }

        .back:hover {
            text-decoration: underline;
        }
    </style>

</head>

<body>

<div class="container">

    <h2>User Login</h2>

    <p>Welcome back! Enter your registered email and password to continue.<br>
       Make sure your email ends with <b>@gmail.com</b> as per the login rules.</p>

    <form method="post" action="${pageContext.request.contextPath}/servlet/LoginServlet">

        <label>Email</label>
        <input name="email" placeholder="Enter your email" />

        <label>Password</label>
        <input type="password" name="password" placeholder="Enter your password" />

        <button type="submit">Login</button>
    </form>

    <a class="back" href="${pageContext.request.contextPath}/jsp/index.jsp">← Back to Home</a>

</div>

</body>
</html>
