<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!doctype html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Exam Result</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>
<div class="container">

    <h2>Your Exam Result</h2>

    <p><strong>Score:</strong> ${score} / ${total}</p>

    <c:choose>
        <c:when test="${score > 7}">
            <h3 style="color: green;">Excellent! You passed the exam.</h3>
        </c:when>

        <c:otherwise>
            <h3 style="color: red;">You did not pass. Try again later.</h3>
        </c:otherwise>
    </c:choose>

    <br>
    <a class="btn" href="${pageContext.request.contextPath}/servlet/ListExamsServlet">
        Back to Exams
    </a>

</div>
</body>
</html>
