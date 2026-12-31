<%@ page import="java.sql.*" %>
<%@ page import="com.exam.util.DBConnection" %>
<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%
    if (session.getAttribute("studentId") == null) {
        response.sendRedirect("student-login.jsp");
        return;
    }

    int studentId = (Integer) session.getAttribute("studentId");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>My Results</title>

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
            max-width: 1000px;
            margin: 40px auto;
            padding: 20px;
        }

        .result-box {
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 5px 15px #00000010;
            overflow-x: auto;
        }

        h1 {
            color: #1e3a8a;
            margin-top: 0;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background: #2563eb;
            color: white;
        }

        th, td {
            padding: 15px;
            text-align: center;
            border-bottom: 1px solid #e2e8f0;
        }

        tr:hover {
            background: #f8fafc;
        }

        .back-link {
            display: inline-block;
            margin-top: 25px;
            color: #2563eb;
            text-decoration: none;
            font-weight: bold;
        }
    </style>
</head>

<body>

<header>
    <h2>Online Examination System</h2>
</header>

<main class="container">

    <div class="result-box">

        <h1>My Examination Results</h1>

        <table>

            <thead>
                <tr>
                    <th>Result ID</th>
                    <th>Total Questions</th>
                    <th>Correct Answers</th>
                    <th>Score (%)</th>
                    <th>Exam Date</th>
                </tr>
            </thead>

            <tbody>

                <%
                    boolean hasResults = false;

                    String sql = "SELECT result_id, total_questions, "
                               + "correct_answers, score, exam_date "
                               + "FROM exam_results "
                               + "WHERE student_id = ? "
                               + "ORDER BY result_id DESC";

                    try (
                        Connection con = DBConnection.getConnection();
                        PreparedStatement ps = con.prepareStatement(sql)
                    ) {
                        ps.setInt(1, studentId);

                        try (ResultSet rs = ps.executeQuery()) {

                            while (rs.next()) {
                                hasResults = true;
                %>

                <tr>
                    <td><%= rs.getInt("result_id") %></td>
                    <td><%= rs.getInt("total_questions") %></td>
                    <td><%= rs.getInt("correct_answers") %></td>
                    <td>
                        <%= String.format(
                            java.util.Locale.US,
                            "%.2f",
                            rs.getDouble("score")
                        ) %>%
                    </td>
                    <td><%= rs.getTimestamp("exam_date") %></td>
                </tr>

                <%
                            }
                        }

                    } catch (SQLException e) {
                        e.printStackTrace();
                %>

                <tr>
                    <td colspan="5">
                        Results load nahi ho paye.
                    </td>
                </tr>

                <%
                        hasResults = true;
                    }

                    if (!hasResults) {
                %>

                <tr>
                    <td colspan="5">
                        Abhi koi result available nahi hai.
                    </td>
                </tr>

                <% } %>

            </tbody>

        </table>

        <a class="back-link" href="student-dashboard.jsp">
            ← Back to Dashboard
        </a>

    </div>

</main>

</body>
</html>