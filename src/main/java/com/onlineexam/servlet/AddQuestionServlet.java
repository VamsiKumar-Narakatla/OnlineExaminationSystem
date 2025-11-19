package com.onlineexam.servlet;
import com.onlineexam.dao.QuestionDAO;
import com.onlineexam.model.Question;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
public class AddQuestionServlet extends HttpServlet {
    private QuestionDAO questionDAO = new QuestionDAO();
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/jsp/add-question.jsp").forward(req, resp);
    }
    @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            Object adm = req.getSession().getAttribute("admin");
            if (adm == null) { resp.sendRedirect(req.getContextPath()+"/servlet/AdminLoginServlet"); return; }
            int examId = Integer.parseInt(req.getParameter("examId"));
            String text = req.getParameter("question_text");
            String a = req.getParameter("option_a");
            String b = req.getParameter("option_b");
            String c = req.getParameter("option_c");
            String d = req.getParameter("option_d");
            String correct = req.getParameter("correct_option");
            Question q = new Question();
            q.setExamId(examId);
            q.setText(text);
            q.setA(a); q.setB(b); q.setC(c); q.setD(d);
            q.setCorrect(correct.charAt(0));
            boolean ok = questionDAO.addQuestion(q);
            if (ok) req.setAttribute("message","Question added");
            else req.setAttribute("error","Failed to add");
            req.getRequestDispatcher("/jsp/add-question.jsp").forward(req, resp);
        } catch (Exception e) { throw new ServletException(e); }
    }
}
