package com.exam.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.exam.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


public class AddQuestionServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        if (request.getSession(false) == null ||
            request.getSession(false)
                   .getAttribute("adminUsername") == null) {

            response.sendRedirect("admin-login.jsp");
            return;
        }

        request.setCharacterEncoding("UTF-8");

        String question = request.getParameter("question");
        String optionA = request.getParameter("optionA");
        String optionB = request.getParameter("optionB");
        String optionC = request.getParameter("optionC");
        String optionD = request.getParameter("optionD");
        String correctAnswer =
                request.getParameter("correctAnswer");

        String sql = "INSERT INTO questions "
                + "(question_text, option_a, option_b, "
                + "option_c, option_d, correct_answer) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, question);
            ps.setString(2, optionA);
            ps.setString(3, optionB);
            ps.setString(4, optionC);
            ps.setString(5, optionD);
            ps.setString(6, correctAnswer);

            ps.executeUpdate();

            response.sendRedirect(
                    "add-question.jsp?success=1");

        } catch (Exception e) {
            e.printStackTrace();

            response.sendRedirect(
                    "add-question.jsp?error=1");
        }
    }
}