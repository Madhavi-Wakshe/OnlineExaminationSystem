<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.exam.util.DBConnection" %>

<%!
    private String esc(String s) {
        return s == null ? "" : s.replace("&","&amp;")
            .replace("<","&lt;").replace(">","&gt;")
            .replace("\"","&quot;").replace("'","&#39;");
    }
%>

<%
if (session.getAttribute("adminUsername") == null) {
    response.sendRedirect("admin-login.jsp");
    return;
}

int id;
try {
    id = Integer.parseInt(request.getParameter("id"));
} catch (Exception e) {
    response.sendRedirect("view-questions.jsp");
    return;
}

String question = "", a = "", b = "", c = "", d = "", answer = "";
boolean found = false;

try (Connection con = DBConnection.getConnection();
     PreparedStatement ps = con.prepareStatement(
         "SELECT * FROM questions WHERE question_id=?")) {

    ps.setInt(1, id);

    try (ResultSet rs = ps.executeQuery()) {
        if (rs.next()) {
            found = true;
            question = rs.getString("question_text");
            a = rs.getString("option_a");
            b = rs.getString("option_b");
            c = rs.getString("option_c");
            d = rs.getString("option_d");
            answer = rs.getString("correct_answer");
        }
    }
} catch (SQLException e) {
    out.println("Unable to load question.");
    return;
}

if (!found) {
    response.sendRedirect("view-questions.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Question</title>
<style>
body{font-family:Arial;background:#f4f7fc;padding:30px}
.box{background:white;padding:30px;max-width:650px;margin:auto;border-radius:12px}
h2{color:#243b80}
input,textarea,select{width:100%;padding:10px;margin:8px 0 15px;box-sizing:border-box}
button{background:#243b80;color:white;border:none;padding:12px 20px;cursor:pointer}
</style>
</head>
<body>

<div class="box">
<h2>Edit Question</h2>

<form action="update-question" method="post">

<input type="hidden" name="id" value="<%= id %>">

<label>Question</label>
<textarea name="question" required><%= esc(question) %></textarea>

<label>Option A</label>
<input name="optionA" value="<%= esc(a) %>" required>

<label>Option B</label>
<input name="optionB" value="<%= esc(b) %>" required>

<label>Option C</label>
<input name="optionC" value="<%= esc(c) %>" required>

<label>Option D</label>
<input name="optionD" value="<%= esc(d) %>" required>

<label>Correct Answer</label>
<select name="correctAnswer" required>
<% for (String opt : new String[]{"A","B","C","D"}) { %>
<option value="<%= opt %>" <%= opt.equalsIgnoreCase(answer) ? "selected" : "" %>>
<%= opt %>
</option>
<% } %>
</select>

<button type="submit">Update Question</button>
<a href="view-questions.jsp">Cancel</a>

</form>
</div>

</body>
</html>