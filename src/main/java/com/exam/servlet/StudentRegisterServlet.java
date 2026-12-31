package com.exam.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;

import com.exam.util.DBConnection;
import org.mindrot.jbcrypt.BCrypt;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class StudentRegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword =
                request.getParameter("confirmPassword");

        if (name == null || email == null ||
            password == null || confirmPassword == null ||
            name.trim().isEmpty() || email.trim().isEmpty() ||
            password.length() < 6 ||
            !password.equals(confirmPassword)) {

            response.sendRedirect(
                "student-register.jsp?error=1"
            );
            return;
        }

        String sql = "INSERT INTO students "
                + "(name, email, password) VALUES (?, ?, ?)";

        try {
            String hashedPassword =
                    BCrypt.hashpw(password, BCrypt.gensalt(12));

            try (
                Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)
            ) {
                ps.setString(1, name.trim());
                ps.setString(2, email.trim());
                ps.setString(3, hashedPassword);
                ps.executeUpdate();

                response.sendRedirect(
                    "student-register.jsp?success=1"
                );
            }

        } catch (SQLIntegrityConstraintViolationException e) {
            response.sendRedirect(
                "student-register.jsp?error=exists"
            );
        } catch (SQLException | IllegalArgumentException e) {
            e.printStackTrace();

            response.sendRedirect(
                "student-register.jsp?error=1"
            );
        }
    }
}