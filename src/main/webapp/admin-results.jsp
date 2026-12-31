<%@ page import="java.sql.*" %>
<%@ page import="java.util.Locale" %>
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
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Admin | Exam Results</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background: #f1f5f9;
            font-family: Arial, sans-serif;
            color: #1e293b;
            padding: 35px;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 25px;
        }

        .header p {
            margin-top: 8px;
            color: #64748b;
        }

        .btn {
            background: #2563eb;
            color: white;
            text-decoration: none;
            padding: 12px 20px;
            border-radius: 8px;
        }

        .btn:hover {
            background: #1d4ed8;
        }

        .table-box {
            background: white;
            border-radius: 12px;
            overflow-x: auto;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }

        table {
            width: 100%;
            min-width: 850px;
            border-collapse: collapse;
        }

        th {
            background: #172554;
            color: white;
            padding: 16px;
            text-align: left;
        }

        td {
            padding: 16px;
            border-bottom: 1px solid #e2e8f0;
        }

        tbody tr:hover {
            background: #eff6ff;
        }

        .score {
            background: #dcfce7;
            color: #166534;
            padding: 7px 12px;
            border-radius: 20px;
            font-weight: bold;
        }

        .message {
            text-align: center;
            padding: 30px;
            color: #64748b;
        }

        .error {
            color: #dc2626;
            text-align: center;
            padding: 25px;
        }

        @media (max-width: 600px) {

            body {
                padding: 15px;
            }
        }

    </style>

</head>

<body>

    <div class="header">

        <div>

            <h1>Student Exam Results</h1>

            <p>View submitted examination results</p>

        </div>

        <a href="admin-dashboard.jsp" class="btn">
            Back to Dashboard
        </a>

    </div>

    <div class="table-box">

        <table>

            <thead>

                <tr>

                    <th>Result ID</th>

                    <th>Student Name</th>

                    <th>Total Questions</th>

                    <th>Correct Answers</th>

                    <th>Score (%)</th>

                    <th>Exam Date</th>

                </tr>

            </thead>

            <tbody>

                <%
                    String sql =
                        "SELECT r.result_id, " +
                        "s.name, " +
                        "r.total_questions, " +
                        "r.correct_answers, " +
                        "r.score, " +
                        "r.exam_date " +
                        "FROM exam_results r " +
                        "JOIN students s " +
                        "ON r.student_id = s.student_id " +
                        "ORDER BY r.result_id DESC";

                    boolean found = false;

                    try (
                        Connection con =
                            DBConnection.getConnection();

                        PreparedStatement ps =
                            con.prepareStatement(sql);

                        ResultSet rs =
                            ps.executeQuery()
                    ) {

                        while (rs.next()) {

                            found = true;

                            int resultId =
                                rs.getInt("result_id");

                            String studentName =
                                rs.getString("name");

                            int totalQuestions =
                                rs.getInt("total_questions");

                            int correctAnswers =
                                rs.getInt("correct_answers");

                            double score =
                                rs.getDouble("score");

                            String examDate =
                                rs.getString("exam_date");
                %>

                    <tr>

                        <td>
                            <%= resultId %>
                        </td>

                        <td>
                            <%= escapeHtml(studentName) %>
                        </td>

                        <td>
                            <%= totalQuestions %>
                        </td>

                        <td>
                            <%= correctAnswers %>
                        </td>

                        <td>

                            <span class="score">

                                <%= String.format(
                                    Locale.US,
                                    "%.2f",
                                    score
                                ) %>%

                            </span>

                        </td>

                        <td>
                            <%= escapeHtml(examDate) %>
                        </td>

                    </tr>

                <%
                        }

                        if (!found) {
                %>

                    <tr>

                        <td colspan="6" class="message">

                            No exam results found.

                        </td>

                    </tr>

                <%
                        }

                    } catch (SQLException e) {

                        e.printStackTrace();
                %>

                    <tr>

                        <td colspan="6" class="error">

                            Unable to load results.
                            Please check the server console.

                        </td>

                    </tr>

                <%
                    }
                %>

            </tbody>

        </table>

    </div>

</body>

</html>