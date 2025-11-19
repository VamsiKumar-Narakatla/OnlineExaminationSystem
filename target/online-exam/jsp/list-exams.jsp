<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Available Exams</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <style>
        body {
            background: linear-gradient(to right, #0ea5e9, #0369a1);
            font-family: Arial, sans-serif;
            padding-top: 60px;
        }

        .container {
            width: 75%;
            margin: auto;
            background: #ffffff;
            padding: 40px 40px;
            border-radius: 15px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.25);
        }

        h2 {
            text-align: center;
            color: #0f172a;
            font-size: 32px;
            margin-bottom: 20px;
        }

        .home-btn {
            background: #334155;
            padding: 10px 16px;
            border-radius: 6px;
            text-decoration: none;
            color: white;
            font-size: 15px;
        }

        .home-btn:hover {
            opacity: 0.85;
        }

        .info-text {
            font-size: 17px;
            color: #334155;
            text-align: center;
            margin-bottom: 25px;
        }

        ul {
            list-style: none;
            padding: 0;
        }

        li {
            background: #f1f5f9;
            padding: 18px;
            margin-bottom: 14px;
            border-radius: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 17px;
        }

        .exam-title {
            font-weight: bold;
            color: #1e293b;
        }

        .start-btn {
            background: #2563eb;
            color: white;
            padding: 8px 14px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 15px;
        }

        .start-btn:hover {
            background: #1d4ed8;
            transform: scale(1.05);
        }

        .completed-tag {
            background: #16a34a;
            padding: 6px 12px;
            border-radius: 6px;
            color: white;
            font-weight: bold;
            font-size: 14px;
        }
    </style>
</head>

<body>

<div class="container">

    <a class="home-btn" href="${pageContext.request.contextPath}/jsp/index.jsp">← Home</a>

    <h2>Available Exams</h2>

    <p class="info-text">
        Select a subject to begin the test. Each exam contains 15 questions and lasts 15 minutes.
    </p>

    <ul>
        <c:forEach var="e" items="${exams}">
            <li>
                <span class="exam-title">${e.title}</span>

                <c:choose>
                    <c:when test="${completedExams.contains(e.id)}">
                        <span class="completed-tag">✔ Completed</span>
                    </c:when>

                    <c:otherwise>
                        <a class="start-btn"
                           href="${pageContext.request.contextPath}/servlet/StartExamServlet?examId=${e.id}">
                            Start Test
                        </a>
                    </c:otherwise>
                </c:choose>
            </li>
        </c:forEach>
    </ul>

</div>

</body>
</html>
