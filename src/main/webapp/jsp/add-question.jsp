<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!doctype html>
<html>
<head>
    <meta charset="utf-8">
    <title>Add Question</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <style>
        body {
            background: #eef2ff;
            font-family: Arial;
        }

        .form-box {
            width: 70%;
            margin: auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 0 12px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            color: #4338ca;
            margin-bottom: 20px;
        }

        label {
            font-weight: bold;
            color: #1e1b4b;
            display: block;
            margin-top: 10px;
        }

        input, textarea {
            width: 100%;
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #c7d2fe;
            margin-top: 5px;
            font-size: 14px;
        }

        textarea {
            height: 80px;
        }

        button {
            width: 100%;
            padding: 12px;
            background: #4f46e5;
            color: white;
            border: none;
            font-size: 16px;
            border-radius: 6px;
            margin-top: 20px;
            cursor: pointer;
        }

        button:hover {
            background: #4338ca;
        }

        .back-link {
            display: inline-block;
            margin-top: 20px;
            font-size: 16px;
            text-decoration: none;
            color: #2563eb;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="form-box">

        <h2>Add New Question</h2>

        <form method="post" action="${pageContext.request.contextPath}/servlet/AddQuestionServlet">

            <label>Exam ID</label>
            <input name="examId"/>

            <label>Question</label>
            <textarea name="question_text"></textarea>

            <label>Option A</label>
            <input name="option_a"/>

            <label>Option B</label>
            <input name="option_b"/>

            <label>Option C</label>
            <input name="option_c"/>

            <label>Option D</label>
            <input name="option_d"/>

            <label>Correct Option (A/B/C/D)</label>
            <input name="correct_option"/>

            <button type="submit">Add Question</button>
        </form>

        <a class="back-link" href="${pageContext.request.contextPath}/servlet/AdminDashboardServlet">← Back to Dashboard</a>

    </div>

</div>

</body>
</html>
