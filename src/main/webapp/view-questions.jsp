<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="java.sql.*" %>
<%@ page import="com.exam.util.DBConnection" %>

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
    if (session.getAttribute("adminUsername") == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }

    String status = request.getParameter("status");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Questions</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f7fc;
        }

        .header {
            background: #243b80;
            color: white;
            padding: 20px 30px;
        }

        .container {
            padding: 30px;
        }

        h2 {
            color: #243b80;
        }

        .btn {
            display: inline-block;
            padding: 10px 18px;
            background: #243b80;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            margin-bottom: 20px;
        }

        .add {
            background: #16864b;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
        }

        th {
            background: #243b80;
            color: white;
        }

        tr:hover {
            background: #f1f4ff;
        }

        .edit {
            background: #e6a100;
            color: white;
            padding: 8px 14px;
            border-radius: 5px;
            text-decoration: none;
        }

        .delete {
            background: #d93025;
            color: white;
            padding: 8px 14px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 8px;
        }

        .success {
            background: #d4edda;
            color: #155724;
            padding: 12px;
            margin-bottom: 15px;
            border-radius: 6px;
        }

        .error {
            color: #c62828;
        }

        .actions {
            min-width: 100px;
        }
    </style>
</head>

<body>

<div class="header">
    <h1>Online Examination System</h1>
</div>

<div class="container">

    <h2>Manage All Questions</h2>

    <a href="admin-dashboard.jsp" class="btn">
        Back to Dashboard
    </a>

    <a href="add-question.jsp" class="btn add">
        + Add Question
    </a>

    <% if ("updated".equals(status)) { %>

        <div class="success">
            Question updated successfully!
        </div>

    <% } else if ("deleted".equals(status)) { %>

        <div class="success">
            Question deleted successfully!
        </div>

    <% } else if ("error".equals(status)) { %>

        <div class="error">
            Operation failed. Please try again.
        </div>

    <% } %>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Question</th>
                <th>Option A</th>
                <th>Option B</th>
                <th>Option C</th>
                <th>Option D</th>
                <th>Correct Answer</th>
                <th>Actions</th>
            </tr>
        </thead>

        <tbody>

        <%
        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM questions ORDER BY question_id DESC"
            );
            ResultSet rs = ps.executeQuery()
        ) {
            boolean found = false;

            while (rs.next()) {
                found = true;
                int id = rs.getInt("question_id");
        %>

            <tr>
                <td><%= id %></td>

                <td><%= escapeHtml(rs.getString("question_text")) %></td>

                <td><%= escapeHtml(rs.getString("option_a")) %></td>

                <td><%= escapeHtml(rs.getString("option_b")) %></td>

                <td><%= escapeHtml(rs.getString("option_c")) %></td>

                <td><%= escapeHtml(rs.getString("option_d")) %></td>

                <td><%= escapeHtml(rs.getString("correct_answer")) %></td>

                <td class="actions">

                    <a class="edit"
                       href="edit-question.jsp?id=<%= id %>">
                        Edit
                    </a>

                    <form action="delete-question"
                          method="post"
                          onsubmit="return confirm('Are you sure you want to delete this question?');">

                        <input type="hidden"
                               name="id"
                               value="<%= id %>">

                        <button type="submit" class="delete">
                            Delete
                        </button>

                    </form>

                </td>
            </tr>

        <%
            }

            if (!found) {
        %>

            <tr>
                <td colspan="8">
                    No questions available.
                </td>
            </tr>

        <%
            }

        } catch (Exception e) {
            e.printStackTrace();
        %>

            <tr>
                <td colspan="8" class="error">
                    Unable to load questions.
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