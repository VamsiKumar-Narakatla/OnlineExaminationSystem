<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Exam</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <!-- Disable Back Button -->
    <script>
        history.pushState(null, null, location.href);
        window.onpopstate = function() {
            history.go(1);
            alert('Back button is disabled during the exam.');
        };
    </script>

    <style>
        body {
            background: linear-gradient(to right, #4f46e5, #3b82f6);
            font-family: Arial, sans-serif;
            padding-top: 40px;
        }

        .container {
            width: 80%;
            margin: auto;
            background: #ffffff;
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0px 4px 25px rgba(0,0,0,0.3);
        }

        h2 {
            color: #1e293b;
            text-align: center;
            margin-bottom: 10px;
            font-size: 30px;
        }

        #timer {
            font-size: 26px;
            background: #1e40af;
            color: white;
            padding: 10px 20px;
            border-radius: 10px;
            width: fit-content;
            margin: 15px auto;
            text-align: center;
            font-weight: bold;
        }

        .question-block {
            background: #f1f5f9;
            padding: 18px;
            margin-top: 20px;
            border-radius: 12px;
            box-shadow: 0 0px 3px rgba(0,0,0,0.2);
        }

        .question-block strong {
            font-size: 18px;
            color: #1e293b;
        }

        /* 🔵 SMALL RADIO + BLUE HOVER STYLE */
        .option-box {
            background: #ffffff;
            padding: 6px 8px;
            margin-top: 6px;
            border-radius: 6px;
            border: 1px solid #cbd5e1;
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 15px;
            transition: 0.18s;
        }

        .option-box:hover {
            background: #dbeafe;        /* soft blue hover */
            border-color: #3b82f6;
            cursor: pointer;
        }

        /* smaller clean radio button */
        .option-box input[type="radio"] {
            width: 14px;
            height: 14px;
            accent-color: #2563eb;     /* blue selection */
            cursor: pointer;
        }

        button {
            background: #2563eb;
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 8px;
            font-size: 17px;
            margin-top: 25px;
            display: block;
            width: 200px;
            margin-left: auto;
            margin-right: auto;
            cursor: pointer;
        }

        button:hover {
            background: #1e40af;
            transform: scale(1.05);
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Exam: ${exam.title}</h2>

    <p style="text-align:center; font-size:17px; color:#334155;">
        Total Time: ${exam.durationMinutes} minutes &nbsp; | &nbsp;
        Total Questions: ${questions.size()}
    </p>

    <div id="timer">Timer</div>

    <form id="examForm"
          method="post"
          action="${pageContext.request.contextPath}/servlet/SubmitExamServlet">

        <input type="hidden" name="examId" value="${exam.id}" />

        <c:forEach var="q" items="${questions}" varStatus="st">
            <div class="question-block">

                <strong>Q${st.index + 1}.</strong> ${q.text}

                <div style="margin-top:10px;">

                    <label class="option-box">
                        <input type="radio" name="q${q.id}" value="A">
                        A) ${q.a}
                    </label>

                    <label class="option-box">
                        <input type="radio" name="q${q.id}" value="B">
                        B) ${q.b}
                    </label>

                    <label class="option-box">
                        <input type="radio" name="q${q.id}" value="C">
                        C) ${q.c}
                    </label>

                    <label class="option-box">
                        <input type="radio" name="q${q.id}" value="D">
                        D) ${q.d}
                    </label>

                </div>

            </div>
        </c:forEach>

        <button type="submit">Submit Exam</button>

    </form>
</div>

<script>
    function startTimer(seconds) {
        var timerEl = document.getElementById("timer");

        function tick() {
            var m = Math.floor(seconds / 60);
            var s = seconds % 60;

            timerEl.innerText = m + ":" + (s < 10 ? "0" : "") + s;

            if (seconds <= 0) {
                document.getElementById("examForm").submit();
            }
            seconds--;
        }

        tick();
        setInterval(tick, 1000);
    }

    startTimer(parseInt("${exam.durationMinutes}") * 60);
</script>

</body>
</html>
