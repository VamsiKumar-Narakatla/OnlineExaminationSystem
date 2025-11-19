package com.onlineexam.dao;
import com.onlineexam.model.User;
import java.sql.*;
public class UserDAO {
    public User findByEmailAndPassword(String email, String password) throws SQLException {
        String sql = "SELECT id, username, email FROM users WHERE email=? AND password=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, password);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User u = new User();
                    u.setId(rs.getInt("id"));
                    u.setUsername(rs.getString("username"));
                    u.setEmail(rs.getString("email"));
                    return u;
                }
            }
        }
        return null;
    }
    public boolean addUser(User u) throws SQLException {
        String sql = "INSERT INTO users(username,email,password) VALUES(?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, u.getUsername());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getPassword());
            return ps.executeUpdate()==1;
        }
    }
}
