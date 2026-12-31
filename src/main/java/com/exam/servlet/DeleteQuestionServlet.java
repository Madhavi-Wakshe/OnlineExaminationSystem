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

public class DeleteQuestionServlet extends HttpServlet {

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

        try {
            int id = Integer.parseInt(
                    request.getParameter("id"));

            if (id <= 0) {
                response.sendRedirect(
                        "view-questions.jsp?status=error");
                return;
            }

            String sql =
                    "DELETE FROM questions WHERE question_id=?";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setInt(1, id);

                int rows = ps.executeUpdate();

                if (rows > 0) {
                    response.sendRedirect(
                            "view-questions.jsp?status=deleted");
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