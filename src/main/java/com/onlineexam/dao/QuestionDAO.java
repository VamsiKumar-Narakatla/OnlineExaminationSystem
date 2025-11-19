package com.onlineexam.dao;
import com.onlineexam.model.Question;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
public class QuestionDAO {
    public boolean addQuestion(Question q) throws SQLException {
        String sql = "INSERT INTO questions(exam_id,question_text,option_a,option_b,option_c,option_d,correct_option) VALUES(?,?,?,?,?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1,q.getExamId());
            ps.setString(2,q.getText());
            ps.setString(3,q.getA());
            ps.setString(4,q.getB());
            ps.setString(5,q.getC());
            ps.setString(6,q.getD());
            ps.setString(7, String.valueOf(q.getCorrect()));
            return ps.executeUpdate()==1;
        }
    }
    public List<Question> listByExam(int examId) throws SQLException {
        String sql = "SELECT id, exam_id, question_text, option_a, option_b, option_c, option_d, correct_option FROM questions WHERE exam_id = ? ORDER BY RAND() LIMIT 15";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, examId);
            try (ResultSet rs = ps.executeQuery()) {
                List<Question> list = new ArrayList<>();
                while (rs.next()) {
                    Question q = new Question();
                    q.setId(rs.getInt("id"));
                    q.setExamId(rs.getInt("exam_id"));
                    q.setText(rs.getString("question_text"));
                    q.setA(rs.getString("option_a"));
                    q.setB(rs.getString("option_b"));
                    q.setC(rs.getString("option_c"));
                    q.setD(rs.getString("option_d"));
                    String co = rs.getString("correct_option");
                    q.setCorrect(co != null && co.length()>0 ? co.charAt(0) : 'A');
                    list.add(q);
                }
                return list;
            }
        }
    }
}
