package com.onlineexam.dao;
import com.onlineexam.model.Result;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
public class ResultDAO {
    public boolean hasResult(int userId, int examId) throws SQLException {
        String sql = "SELECT id FROM results WHERE user_id = ? AND exam_id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1,userId); ps.setInt(2,examId);
            try (ResultSet rs = ps.executeQuery()) { return rs.next(); }
        }
    }
    public int saveResult(int userId, int examId, int score, int total) throws SQLException {
        String sql = "INSERT INTO results(user_id,exam_id,score,total) VALUES(?,?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1,userId); ps.setInt(2,examId); ps.setInt(3,score); ps.setInt(4,total);
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) { if (rs.next()) return rs.getInt(1); }
        }
        return -1;
    }
    public List<Result> listByUser(int userId) throws SQLException {
        String sql = "SELECT r.id, r.exam_id, r.score, r.total, r.submitted_at, e.title FROM results r JOIN exams e ON r.exam_id = e.id WHERE r.user_id = ? ORDER BY r.submitted_at DESC";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1,userId);
            try (ResultSet rs = ps.executeQuery()) {
                List<Result> list = new ArrayList<>();
                while (rs.next()) {
                    Result r = new Result();
                    r.setId(rs.getInt("id"));
                    r.setExamId(rs.getInt("exam_id"));
                    r.setScore(rs.getInt("score"));
                    r.setTotal(rs.getInt("total"));
                    r.setSubmittedAt(rs.getTimestamp("submitted_at"));
                    r.setExamTitle(rs.getString("title"));
                    list.add(r);
                }
                return list;
            }
        }
    }
    public List<Integer> findCompletedExamIds(int userId) throws SQLException {
        List<Integer> list = new ArrayList<>();
        String sql = "SELECT exam_id FROM results WHERE user_id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1,userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(rs.getInt("exam_id"));
            }
        }
        return list;
    }
}
