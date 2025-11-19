package com.onlineexam.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;
import java.io.InputStream;

public class DBConnection {
    private static String URL;
    private static String USER;
    private static String PASS;

    static {
        try (InputStream in = DBConnection.class.getClassLoader().getResourceAsStream("config.properties")) {
            Properties p = new Properties();
            if (in != null) p.load(in);
            URL = p.getProperty("db.url", "jdbc:mysql://localhost:3306/online_exam_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC");
            USER = p.getProperty("db.user", "root");
            PASS = p.getProperty("db.pass", "root");
            // load driver
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (Exception e) {
            throw new ExceptionInInitializerError(e);
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASS);
    }
}
