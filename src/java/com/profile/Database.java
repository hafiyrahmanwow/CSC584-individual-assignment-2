package com.profile;

import java.sql.*;
import java.sql.Connection;
import java.sql.DriverManager;

public class Database {

        public static Connection getConnection() throws Exception {
            Class.forName("com.mysql.cj.jdbc.Driver");

            return DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/student_profiles"
              + "?useSSL=false"
              + "&allowPublicKeyRetrieval=true"
              + "&serverTimezone=UTC",
                "root",
                "1234"
            );
        }
}
