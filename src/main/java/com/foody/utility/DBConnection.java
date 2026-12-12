
package com.foody.utility;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL =
            System.getenv().getOrDefault(
                    "DB_URL",
                    "jdbc:mysql://localhost:3306/fooddy"
            );

    private static final String USERNAME =
            System.getenv().getOrDefault("DB_USERNAME", "root");

    private static final String PASSWORD =
            System.getenv("DB_PASSWORD");

    public static Connection getConnection() {

        Connection con = null;

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            String dbPassword = PASSWORD;

            if (dbPassword == null) {
                throw new SQLException(
                        "DB_PASSWORD environment variable is not configured."
                );
            }

            con = DriverManager.getConnection(
                    URL, USERNAME, dbPassword
            );

        } catch (ClassNotFoundException | SQLException e) {

            e.printStackTrace();
        }

        return con;
    }
}
