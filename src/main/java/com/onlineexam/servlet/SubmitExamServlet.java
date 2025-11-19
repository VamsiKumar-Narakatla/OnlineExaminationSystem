package com.onlineexam.servlet;
import com.onlineexam.dao.ResultDAO;
import com.onlineexam.model.Question;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;
public class SubmitExamServlet extends HttpServlet {
    private ResultDAO rdao = new ResultDAO();
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // disallow GET - redirect to list
        resp.sendRedirect(req.getContextPath()+"/servlet/ListExamsServlet");
    }
    @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            Object examIdObj = req.getParameter("examId");
            if (examIdObj == null) { req.setAttribute("error","Missing examId"); req.getRequestDispatcher("/servlet/ListExamsServlet").forward(req, resp); return; }
            int examId = Integer.parseInt(req.getParameter("examId"));
            Integer userIdObj = (Integer) req.getSession().getAttribute("userId");
            if (userIdObj == null) { resp.sendRedirect(req.getContextPath()+"/servlet/LoginServlet"); return; }
            int userId = userIdObj;
            if (rdao.hasResult(userId, examId)) {
                req.setAttribute("error","You have already taken this exam.");
                req.getRequestDispatcher("/servlet/ListExamsServlet").forward(req, resp);
                return;
            }
            Object obj = req.getSession().getAttribute("currentQuestions");
            List<Question> questions = null;
            if (obj instanceof List<?>) {
                @SuppressWarnings("unchecked")
                List<Question> safeList = (List<Question>) obj;
                questions = safeList;
            }
            if (questions == null) {
                req.setAttribute("error","Session expired or invalid exam session.");
                req.getRequestDispatcher("/servlet/ListExamsServlet").forward(req, resp);
                return;
            }
            int total = questions.size();
            int score = 0;
            for (Question q : questions) {
                String ans = req.getParameter("q"+q.getId());
                if (ans != null && !ans.isEmpty()) {
                    char c = ans.charAt(0);
                    if (Character.toUpperCase(c) == Character.toUpperCase(q.getCorrect())) score++;
                }
            }
            rdao.saveResult(userId, examId, score, total);
            req.getSession().removeAttribute("currentQuestions");
            req.getSession().removeAttribute("currentExamId");
            req.setAttribute("score", score);
            req.setAttribute("total", total);
            req.getRequestDispatcher("/jsp/result.jsp").forward(req, resp);
        } catch (Exception e) { throw new ServletException(e); }
    }
}
