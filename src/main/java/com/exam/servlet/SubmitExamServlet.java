package com.exam.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.exam.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class SubmitExamServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("studentId") == null) {

            response.sendRedirect("student-login.jsp");
            return;
        }

        int studentId =
                (Integer) session.getAttribute("studentId");

        int totalQuestions = 0;
        int correctAnswers = 0;

        String questionSql =
                "SELECT question_id, correct_answer FROM questions";

        String resultSql =
                "INSERT INTO exam_results "
              + "(student_id, total_questions, "
              + "correct_answers, score) "
              + "VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {

            try (
                PreparedStatement ps =
                        con.prepareStatement(questionSql);

                ResultSet rs = ps.executeQuery()
            ) {
                while (rs.next()) {

                    totalQuestions++;

                    int questionId =
                            rs.getInt("question_id");

                    String correct =
                            rs.getString("correct_answer");

                    String selected =
                            request.getParameter(
                                "question_" + questionId
                            );

                    if (correct != null &&
                        correct.equalsIgnoreCase(selected)) {

                        correctAnswers++;
                    }
                }
            }

            if (totalQuestions == 0) {
                response.sendRedirect(
                    "student-exam.jsp?error=noquestions"
                );
                return;
            }

            double score =
                    (correctAnswers * 100.0) / totalQuestions;

            try (PreparedStatement ps =
                    con.prepareStatement(resultSql)) {

                ps.setInt(1, studentId);
                ps.setInt(2, totalQuestions);
                ps.setInt(3, correctAnswers);
                ps.setDouble(4, score);

                ps.executeUpdate();
            }

            response.sendRedirect(
                    "student-results.jsp"
            );

        } catch (SQLException e) {

            e.printStackTrace();

            response.sendRedirect(
                    "student-exam.jsp?error=database"
            );
        }
    }
}