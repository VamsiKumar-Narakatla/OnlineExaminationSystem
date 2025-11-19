package com.onlineexam.dao;
import com.onlineexam.model.Exam;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
public class ExamDAO {
    public List<Exam> listAll() throws SQLException {
        String sql = "SELECT id,title,duration_minutes FROM exams ORDER BY created_at DESC";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            List<Exam> list = new ArrayList<>();
            while (rs.next()) {
                list.add(new Exam(rs.getInt("id"), rs.getString("title"), rs.getInt("duration_minutes")));
            }
            return list;
        }
    }
    public Exam findById(int id) throws SQLException {
        String sql = "SELECT id,title,duration_minutes FROM exams WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1,id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return new Exam(rs.getInt("id"), rs.getString("title"), rs.getInt("duration_minutes"));
            }
        }
        return null;
    }
}
