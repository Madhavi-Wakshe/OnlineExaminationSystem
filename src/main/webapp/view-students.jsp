<%@ page import="java.sql.*" %>
<%@ page import="com.exam.util.DBConnection" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    if (session.getAttribute("adminUsername") == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Students | Online Examination System</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f1f5f9;
        }

        .container {
            width: 90%;
            margin: 40px auto;
        }

        h1 {
            color: #1e293b;
        }

        .top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }

        .back-btn {
            background: #2563eb;
            color: white;
            padding: 12px 20px;
            text-decoration: none;
            border-radius: 8px;
        }

        table {
            width: 100%;
            background: white;
            border-collapse: collapse;
            border-radius: 10px;
            overflow: hidden;
        }

        th {
            background: #2563eb;
            color: white;
            padding: 15px;
            text-align: left;
        }

        td {
            padding: 15px;
            border-bottom: 1px solid #e2e8f0;
        }

        tr:hover {
            background: #f8fafc;
        }

        .message {
            background: white;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="top">
        <h1>Registered Students</h1>
        <a href="admin-dashboard.jsp" class="back-btn">
            Back to Dashboard
        </a>
    </div>

    <table>
        <thead>
            <tr>
                <th>Student ID</th>
                <th>Full Name</th>
                <th>Email Address</th>
            </tr>
        </thead>

        <tbody>

        <%
            boolean found = false;

            String sql = "SELECT student_id, name, email "
                       + "FROM students ORDER BY student_id DESC";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    found = true;

                    String name = rs.getString("name");
                    String email = rs.getString("email");

                    if (name == null) name = "";
                    if (email == null) email = "";

                    name = name.replace("&", "&amp;")
                               .replace("<", "&lt;")
                               .replace(">", "&gt;")
                               .replace("\"", "&quot;")
                               .replace("'", "&#39;");

                    email = email.replace("&", "&amp;")
                                 .replace("<", "&lt;")
                                 .replace(">", "&gt;")
                                 .replace("\"", "&quot;")
                                 .replace("'", "&#39;");
        %>

            <tr>
                <td><%= rs.getInt("student_id") %></td>
                <td><%= name %></td>
                <td><%= email %></td>
            </tr>

        <%
                }
            } catch (SQLException e) {
        %>

            <tr>
                <td colspan="3">
                    Unable to load students.
                </td>
            </tr>

        <%
                found = true;
                e.printStackTrace();
            }

            if (!found) {
        %>

            <tr>
                <td colspan="3">
                    No registered students found.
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