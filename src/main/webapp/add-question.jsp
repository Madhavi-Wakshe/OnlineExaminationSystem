<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    if (session.getAttribute("adminUsername") == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add New Question</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: #eef3fc;
            color: #142957;
        }

        .container {
            max-width: 800px;
            margin: 35px auto;
            padding: 20px;
        }

        .back {
            color: #174a9a;
            text-decoration: none;
            font-weight: bold;
        }

        .card {
            background: white;
            padding: 35px;
            border-radius: 18px;
            margin-top: 20px;
            box-shadow: 0 10px 30px rgba(20,41,87,0.1);
        }

        h1 {
            margin-top: 0;
        }

        .subtitle {
            color: #64748b;
            margin-bottom: 25px;
        }

        label {
            display: block;
            font-weight: 600;
            margin: 16px 0 8px;
        }

        input, textarea, select {
            width: 100%;
            padding: 13px;
            border: 1px solid #ccd6e5;
            border-radius: 8px;
            font-size: 15px;
        }

        textarea {
            resize: vertical;
        }

        input:focus, textarea:focus, select:focus {
            outline: 2px solid #42a5e8;
            border-color: transparent;
        }

        .options {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }

        button {
            width: 100%;
            padding: 15px;
            margin-top: 25px;
            border: none;
            border-radius: 8px;
            background: linear-gradient(120deg,#174a9a,#42a5e8);
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover {
            opacity: 0.9;
        }

        @media(max-width:600px) {
            .options {
                grid-template-columns: 1fr;
            }

            .card {
                padding: 20px;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <a href="admin-dashboard.jsp" class="back">
        &larr; Back to Dashboard
    </a>

    <div class="card">

        <h1>Add New Question</h1>

        <p class="subtitle">
            Create a multiple-choice examination question.
        </p>

        <form action="add-question" method="post">

            <label>Question</label>
            <textarea name="question"
                      rows="4"
                      placeholder="Enter your question"
                      required></textarea>

            <div class="options">

                <div>
                    <label>Option A</label>
                    <input type="text" name="optionA" required>
                </div>

                <div>
                    <label>Option B</label>
                    <input type="text" name="optionB" required>
                </div>

                <div>
                    <label>Option C</label>
                    <input type="text" name="optionC" required>
                </div>

                <div>
                    <label>Option D</label>
                    <input type="text" name="optionD" required>
                </div>

            </div>

            <label>Correct Answer</label>

            <select name="correctAnswer" required>
                <option value="">Select correct answer</option>
                <option value="A">Option A</option>
                <option value="B">Option B</option>
                <option value="C">Option C</option>
                <option value="D">Option D</option>
            </select>

            <button type="submit">
                Save Question
            </button>

        </form>

    </div>

</div>

</body>
</html>