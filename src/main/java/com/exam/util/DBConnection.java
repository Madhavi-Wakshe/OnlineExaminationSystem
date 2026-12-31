package com.exam.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static final String URL =
            "jdbc:mysql://localhost:3307/online_exam_db";

    private static final String USER = "root";

    public static Connection getConnection() {

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            String password = System.getenv("EXAM_DB_PASSWORD");

            if (password == null || password.isEmpty()) {
                throw new IllegalStateException(
                        "Database password environment variable is missing");
            }

            return DriverManager.getConnection(
                    URL, USER, password);

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}