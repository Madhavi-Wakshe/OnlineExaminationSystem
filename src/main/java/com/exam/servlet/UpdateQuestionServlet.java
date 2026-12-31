package com.exam.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.exam.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class UpdateQuestionServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("adminUsername") == null) {

            response.sendRedirect("admin-login.jsp");
            return;
        }

        request.setCharacterEncoding("UTF-8");

        try {
            int id = Integer.parseInt(
                    request.getParameter("id"));

            String question = request.getParameter("question");
            String a = request.getParameter("optionA");
            String b = request.getParameter("optionB");
            String c = request.getParameter("optionC");
            String d = request.getParameter("optionD");
            String answer = request.getParameter("correctAnswer");

            if (id <= 0 || question == null || question.isBlank()
                    || a == null || a.isBlank()
                    || b == null || b.isBlank()
                    || c == null || c.isBlank()
                    || d == null || d.isBlank()
                    || answer == null
                    || !answer.matches("[A-D]")) {

                response.sendRedirect("view-questions.jsp?status=error");
                return;
            }

            String sql = "UPDATE questions SET "
                    + "question_text=?, option_a=?, option_b=?, "
                    + "option_c=?, option_d=?, correct_answer=? "
                    + "WHERE question_id=?";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, question.trim());
                ps.setString(2, a.trim());
                ps.setString(3, b.trim());
                ps.setString(4, c.trim());
                ps.setString(5, d.trim());
                ps.setString(6, answer);
                ps.setInt(7, id);

                int rows = ps.executeUpdate();

                if (rows > 0) {
                    response.sendRedirect(
                            "view-questions.jsp?status=updated");
                } else {
                    response.sendRedirect(
                            "view-questions.jsp?status=error");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();

            response.sendRedirect(
                    "view-questions.jsp?status=error");
        }
    }
}