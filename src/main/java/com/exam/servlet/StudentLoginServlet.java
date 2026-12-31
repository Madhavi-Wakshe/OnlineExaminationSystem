package com.exam.servlet;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.exam.util.DBConnection;
import org.mindrot.jbcrypt.BCrypt;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class StudentLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || email.isBlank()
                || password == null || password.isEmpty()) {
            response.sendRedirect("student-login.jsp?error=1");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {

            String sql = "SELECT student_id, name, password "
                       + "FROM students WHERE email=?";

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, email.trim());

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {

                        int studentId = rs.getInt("student_id");
                        String studentName = rs.getString("name");
                        String storedPassword = rs.getString("password");

                        boolean valid = false;

                        if (storedPassword != null) {

                            if (storedPassword.startsWith("$2")) {

                                valid = BCrypt.checkpw(
                                        password, storedPassword);

                            } else {

                                valid = MessageDigest.isEqual(
                                    password.getBytes(StandardCharsets.UTF_8),
                                    storedPassword.getBytes(
                                            StandardCharsets.UTF_8));

                                if (valid) {
                                    String hash = BCrypt.hashpw(
                                            password, BCrypt.gensalt(12));

                                    String updateSql =
                                        "UPDATE students SET password=? "
                                      + "WHERE student_id=?";

                                    try (PreparedStatement update =
                                             con.prepareStatement(updateSql)) {

                                        update.setString(1, hash);
                                        update.setInt(2, studentId);
                                        update.executeUpdate();
                                    }
                                }
                            }
                        }

                        if (valid) {

                            HttpSession oldSession =
                                    request.getSession(false);

                            if (oldSession != null) {
                                oldSession.invalidate();
                            }

                            HttpSession session =
                                    request.getSession(true);

                            session.setAttribute(
                                    "studentId", studentId);

                            session.setAttribute(
                                    "studentName", studentName);

                            response.sendRedirect(
                                    "student-dashboard.jsp");
                            return;
                        }
                    }
                }
            }

            response.sendRedirect("student-login.jsp?error=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("student-login.jsp?error=2");
        }
    }
}