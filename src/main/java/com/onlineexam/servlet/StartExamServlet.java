package com.onlineexam.servlet;
import com.onlineexam.dao.ExamDAO;
import com.onlineexam.dao.QuestionDAO;
import com.onlineexam.model.Exam;
import com.onlineexam.model.Question;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;
public class StartExamServlet extends HttpServlet {
    private ExamDAO examDAO = new ExamDAO();
    private QuestionDAO qdao = new QuestionDAO();
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            Integer uid = (Integer) req.getSession().getAttribute("userId");
            if (uid == null) { resp.sendRedirect(req.getContextPath()+"/servlet/LoginServlet"); return; }
            int examId = Integer.parseInt(req.getParameter("examId"));
            Exam exam = examDAO.findById(examId);
            List<Question> questions = qdao.listByExam(examId);
            req.getSession().setAttribute("currentQuestions", questions);
            req.getSession().setAttribute("currentExamId", examId);
            req.setAttribute("exam", exam);
            req.setAttribute("questions", questions);
            req.getRequestDispatcher("/jsp/exam.jsp").forward(req, resp);
        } catch (Exception e) { throw new ServletException(e); }
    }
}
