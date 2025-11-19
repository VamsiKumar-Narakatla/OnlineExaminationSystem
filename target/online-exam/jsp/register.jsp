<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <style>
        body {
            background: linear-gradient(to right, #059669, #10b981);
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
            color: #065f46;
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
            border: 1px solid #888;
        }

        button {
            margin-top: 25px;
            width: 100%;
            padding: 12px;
            font-size: 17px;
            background: #047857;
            color: white;
            font-weight: bold;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: #065f46;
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
    </style>
</head>

<body>

<div class="container">

    <h2>Create Your Account</h2>

    <p style="font-size:16px; color:#444; width:80%; margin:auto; margin-bottom:20px;">
        Register yourself to start taking online exams.  
        Please enter valid details. Password must include <b>@gmail.com</b> as per rules.
    </p>

    <form method="post"
          action="${pageContext.request.contextPath}/servlet/RegisterServlet">

        <label>Username</label>
        <input name="username" placeholder="Enter your name" required />

        <label>Email</label>
        <input name="email" placeholder="example@gmail.com" required />

        <label>Password</label>
        <input type="password" name="password" placeholder="Enter password" required />

        <button type="submit">Register</button>
    </form>

    <a class="back-link" href="${pageContext.request.contextPath}/jsp/index.jsp">← Back</a>

</div>

</body>
</html>
