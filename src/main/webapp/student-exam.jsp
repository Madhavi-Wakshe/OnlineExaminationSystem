<%@ page import="java.sql.*" %>
<%@ page import="com.exam.util.DBConnection" %>
<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%
    if (session.getAttribute("studentId") == null) {
        response.sendRedirect("student-login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Start Exam</title>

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
            max-width: 900px;
            margin: 30px auto;
            padding: 20px;
        }

        .question-card {
            background: white;
            padding: 25px;
            margin-bottom: 20px;
            border-radius: 15px;
            box-shadow: 0 5px 15px #00000010;
        }

        .option {
            display: block;
            background: #f8fafc;
            padding: 12px;
            margin-top: 10px;
            border-radius: 8px;
            cursor: pointer;
        }

        .submit-btn {
            background: #2563eb;
            color: white;
            border: none;
            padding: 14px 30px;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
        }

        .back-link {
            display: inline-block;
            margin-top: 20px;
            color: #2563eb;
            text-decoration: none;
        }
    </style>
</head>

<body>

<header>
    <h2>Online Examination</h2>
</header>

<main class="container">

    <h1>Answer All Questions</h1>

    <form action="submit-exam" method="post">

        <%
            int count = 0;
            boolean loadError = false;

            try (
                Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(
                    "SELECT question_id, question_text, " +
                    "option_a, option_b, option_c, option_d " +
                    "FROM questions ORDER BY question_id"
                );
                ResultSet rs = ps.executeQuery()
            ) {
                while (rs.next()) {
                    count++;
                    int id = rs.getInt("question_id");
        %>

        <div class="question-card">

            <h3>
                <%= count %>.
                <%= org.apache.jasper.runtime.JspRuntimeLibrary
                    .toString(rs.getString("question_text"))
                    .replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;") %>
            </h3>

            <%
                String[] options = {"A", "B", "C", "D"};
                String[] columns = {
                    "option_a", "option_b", "option_c", "option_d"
                };

                for (int i = 0; i < options.length; i++) {
                    String optionText = rs.getString(columns[i]);
            %>

            <label class="option">
                <input type="radio"
                       name="question_<%= id %>"
                       value="<%= options[i] %>"
                       required>

                <strong><%= options[i] %>.</strong>

                <%= optionText == null ? "" :
                    optionText.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;") %>
            </label>

            <% } %>

        </div>

        <%
                }
            } catch (SQLException e) {
                e.printStackTrace();
                loadError = true;
            }
        %>

        <% if (loadError) { %>

            <p>Questions load nahi ho paye.</p>

        <% } else if (count == 0) { %>

            <p>Abhi koi questions available nahi hain.</p>

        <% } else { %>

            <button type="submit" class="submit-btn">
                Submit Exam
            </button>

        <% } %>

    </form>

    <a class="back-link" href="student-dashboard.jsp">
        ← Back to Dashboard
    </a>

</main>

</body>
</html>