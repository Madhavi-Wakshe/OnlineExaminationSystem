<%@ page import="java.sql.*" %>
<%@ page import="com.exam.util.DBConnection" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%!
    private String escapeHtml(String value) {
        if (value == null) return "";

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    String adminUsername =
        (String) session.getAttribute("adminUsername");

    if (adminUsername == null) {
        response.sendRedirect(
            request.getContextPath() + "/admin-login.jsp"
        );
        return;
    }

    int totalStudents = 0;
    int totalQuestions = 0;
    int totalResults = 0;

    boolean databaseError = false;

    try (Connection con = DBConnection.getConnection();
         Statement st = con.createStatement()) {

        try (ResultSet rs = st.executeQuery(
                "SELECT COUNT(*) FROM students")) {

            if (rs.next()) {
                totalStudents = rs.getInt(1);
            }
        }

        try (ResultSet rs = st.executeQuery(
                "SELECT COUNT(*) FROM questions")) {

            if (rs.next()) {
                totalQuestions = rs.getInt(1);
            }
        }

        try (ResultSet rs = st.executeQuery(
                "SELECT COUNT(*) FROM exam_results")) {

            if (rs.next()) {
                totalResults = rs.getInt(1);
            }
        }

    } catch (Exception e) {
        databaseError = true;
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Admin Dashboard</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f1f5f9;
            color: #1e293b;
        }

        .sidebar {
            width: 260px;
            height: 100vh;
            position: fixed;
            top: 0;
            left: 0;
            background: #172554;
            color: white;
            padding: 25px 18px;
        }

        .brand {
            font-size: 24px;
            font-weight: bold;
            margin-bottom: 8px;
        }

        .subtitle {
            color: #bfdbfe;
            font-size: 12px;
            margin-bottom: 35px;
        }

        .sidebar a {
            display: block;
            color: #dbeafe;
            text-decoration: none;
            padding: 14px;
            margin-bottom: 8px;
            border-radius: 8px;
            transition: 0.2s;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #2563eb;
            color: white;
        }

        .sidebar a.logout {
            background: #dc2626;
            color: white;
            margin-top: 30px;
        }

        .sidebar a.logout:hover {
            background: #b91c1c;
        }

        .main {
            margin-left: 260px;
            padding: 35px;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: white;
            padding: 28px;
            border-radius: 14px;
            margin-bottom: 28px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }

        .header h1 {
            font-size: 28px;
            margin-bottom: 8px;
        }

        .header p {
            color: #64748b;
        }

        .badge {
            background: #dbeafe;
            color: #1d4ed8;
            padding: 12px 20px;
            border-radius: 10px;
            font-weight: bold;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 22px;
            margin-bottom: 30px;
        }

        .card {
            background: white;
            padding: 25px;
            border-radius: 14px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }

        .card h3 {
            color: #64748b;
            font-size: 15px;
            margin-bottom: 14px;
        }

        .number {
            font-size: 36px;
            font-weight: bold;
            color: #2563eb;
        }

        .section {
            background: white;
            padding: 26px;
            border-radius: 14px;
            margin-bottom: 25px;
        }

        .section h2 {
            margin-bottom: 20px;
            font-size: 22px;
        }

        .actions {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 15px;
        }

        .action {
            display: block;
            padding: 22px;
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            text-decoration: none;
            color: #1e293b;
        }

        .action:hover {
            background: #eff6ff;
            border-color: #2563eb;
        }

        .action h3 {
            margin-bottom: 8px;
            font-size: 17px;
        }

        .action p {
            color: #64748b;
            font-size: 14px;
        }

        .error {
            background: #fee2e2;
            color: #991b1b;
            padding: 16px;
            margin-bottom: 22px;
            border-radius: 10px;
        }

        .result-box {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            background: #eff6ff;
            padding: 20px;
            border-radius: 10px;
        }

        .result-btn {
            background: #2563eb;
            color: white;
            text-decoration: none;
            padding: 12px 20px;
            border-radius: 8px;
        }

        .result-btn:hover {
            background: #1d4ed8;
        }

        @media (max-width: 768px) {

            .sidebar {
                position: static;
                width: 100%;
                height: auto;
            }

            .main {
                margin-left: 0;
                padding: 18px;
            }

            .header {
                flex-wrap: wrap;
                gap: 15px;
            }

            .cards,
            .actions {
                grid-template-columns: 1fr;
            }
        }

    </style>

</head>

<body>

    <!-- SIDEBAR -->

    <aside class="sidebar">

        <div class="brand">
            Exam Portal
        </div>

        <div class="subtitle">
            ADMIN CONTROL PANEL
        </div>

        <a href="admin-dashboard.jsp" class="active">
            Dashboard
        </a>

        <a href="add-question.jsp">
            Add Question
        </a>

        <a href="view-questions.jsp">
            Manage Questions
        </a>

        <a href="view-students.jsp">
            View Students
        </a>

        <a href="admin-results.jsp">
            Exam Results
        </a>

        <a href="admin-logout" class="logout">
            Logout
        </a>

    </aside>

    <!-- MAIN DASHBOARD -->

    <main class="main">

        <header class="header">

            <div>

                <h1>
                    Welcome, <%= escapeHtml(adminUsername) %>!
                </h1>

                <p>
                    Online Examination System Dashboard
                </p>

            </div>

            <div class="badge">
                ADMIN
            </div>

        </header>

        <% if (databaseError) { %>

            <div class="error">
                Unable to load database statistics.
                Please check your database connection.
            </div>

        <% } %>

        <!-- STATISTICS -->

        <div class="cards">

            <div class="card">

                <h3>Total Students</h3>

                <div class="number">
                    <%= databaseError ? "--" : totalStudents %>
                </div>

            </div>

            <div class="card">

                <h3>Total Questions</h3>

                <div class="number">
                    <%= databaseError ? "--" : totalQuestions %>
                </div>

            </div>

            <div class="card">

                <h3>Total Exam Results</h3>

                <div class="number">
                    <%= databaseError ? "--" : totalResults %>
                </div>

            </div>

        </div>

        <!-- QUICK ACTIONS -->

        <section class="section">

            <h2>Quick Actions</h2>

            <div class="actions">

                <a href="add-question.jsp" class="action">

                    <h3>+ Add New Question</h3>

                    <p>
                        Create new multiple-choice questions.
                    </p>

                </a>

                <a href="view-questions.jsp" class="action">

                    <h3>Manage Questions</h3>

                    <p>
                        View existing examination questions.
                    </p>

                </a>

                <a href="view-students.jsp" class="action">

                    <h3>View Students</h3>

                    <p>
                        View registered student details.
                    </p>

                </a>

                <a href="admin-results.jsp" class="action">

                    <h3>Exam Results</h3>

                    <p>
                        View individual student scores and exam dates.
                    </p>

                </a>

            </div>

        </section>

        <!-- RESULTS OVERVIEW -->

        <section class="section">

            <h2>Exam Results Overview</h2>

            <div class="result-box">

                <div>

                    <p>Total Submitted Results</p>

                    <h2 style="margin: 10px 0 0;">
                        <%= databaseError ? "--" : totalResults %>
                    </h2>

                </div>

                <a href="admin-results.jsp" class="result-btn">

                    View All Results

                </a>

            </div>

        </section>

    </main>

</body>

</html>