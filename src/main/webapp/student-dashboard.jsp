<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%
    if (session.getAttribute("studentId") == null) {
        response.sendRedirect("student-login.jsp");
        return;
    }

    String studentName = String.valueOf(
        session.getAttribute("studentName")
    );
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Student Dashboard</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f1f5f9;
        }

        header {
            background: #1e3a8a;
            color: white;
            padding: 20px 8%;
        }

        .container {
            max-width: 1100px;
            margin: 40px auto;
            padding: 20px;
        }

        .welcome {
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 15px #00000010;
        }

        h1 {
            color: #1e3a8a;
        }

        .cards {
            display: grid;
            grid-template-columns:
                repeat(auto-fit, minmax(230px, 1fr));
            gap: 20px;
            margin-top: 25px;
        }

        .card {
            background: white;
            padding: 25px;
            border-radius: 15px;
            text-decoration: none;
            color: #1e293b;
            box-shadow: 0 5px 15px #00000010;
        }

        .card:hover {
            transform: translateY(-4px);
        }

        .card h2 {
            color: #2563eb;
            margin-top: 0;
        }

        .logout {
            background: #dc2626;
            color: white;
        }

        .logout h2 {
            color: white;
        }
    </style>
</head>

<body>

    <header>
        <h2>Online Examination System</h2>
    </header>

    <main class="container">

        <section class="welcome">
<h1>Welcome, <%= studentName.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&#39;") %>!</h1>
            <p>Manage your exams and track your progress.</p>
        </section>

        <section class="cards">

            <a class="card" href="student-exam.jsp">
                <h2>Start Exam</h2>
                <p>Attempt available examination questions.</p>
            </a>

            <a class="card" href="student-results.jsp">
                <h2>My Results</h2>
                <p>View your previous examination scores.</p>
            </a>

            <a class="card logout" href="student-logout">
                <h2>Logout</h2>
                <p>Sign out of your student account.</p>
            </a>

        </section>

    </main>

</body>
</html>