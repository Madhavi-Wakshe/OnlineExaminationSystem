package com.exam.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;

import com.exam.util.DBConnection;
import org.mindrot.jbcrypt.BCrypt;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class AdminLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || username.trim().isEmpty()
                || password == null || password.isEmpty()) {
            response.sendRedirect("admin-login.jsp?error=1");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                response.sendRedirect("admin-login.jsp?error=2");
                return;
            }

            String sql = "SELECT admin_id, username, password "
                       + "FROM admin WHERE username=?";

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, username.trim());

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {

                        int adminId = rs.getInt("admin_id");
                        String adminUsername = rs.getString("username");
                        String storedPassword = rs.getString("password");

                        boolean valid = false;

                        if (storedPassword != null) {

                            if (storedPassword.startsWith("$2")) {

                                valid = BCrypt.checkpw(
                                        password, storedPassword);

                            } else {

                                // Existing plaintext account migration
                                valid = MessageDigest.isEqual(
                                    password.getBytes(StandardCharsets.UTF_8),
                                    storedPassword.getBytes(
                                            StandardCharsets.UTF_8));

                                if (valid) {
                                    String hashedPassword =
                                        BCrypt.hashpw(password,
                                                BCrypt.gensalt(12));

                                    String updateSql =
                                        "UPDATE admin SET password=? "
                                      + "WHERE admin_id=?";

                                    try (PreparedStatement update =
                                             con.prepareStatement(updateSql)) {

                                        update.setString(1, hashedPassword);
                                        update.setInt(2, adminId);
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
                                    "adminUsername", adminUsername);

                            response.sendRedirect(
                                    "admin-dashboard.jsp");
                            return;
                        }
                    }
                }
            }

            response.sendRedirect("admin-login.jsp?error=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin-login.jsp?error=2");
        }
    }
}