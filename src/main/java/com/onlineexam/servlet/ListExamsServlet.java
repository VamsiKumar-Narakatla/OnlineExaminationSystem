package com.onlineexam.servlet;
import com.onlineexam.dao.ExamDAO;
import com.onlineexam.dao.ResultDAO;
import com.onlineexam.model.Exam;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;
import java.util.HashSet;
import java.util.Set;
public class ListExamsServlet extends HttpServlet {
    private ExamDAO edao = new ExamDAO();
    private ResultDAO rdao = new ResultDAO();
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            Integer uid = (Integer) req.getSession().getAttribute("userId");
            if (uid == null) { resp.sendRedirect(req.getContextPath()+"/servlet/LoginServlet"); return; }
            List<Exam> list = edao.listAll();
            req.setAttribute("exams", list);
            java.util.List<Integer> done = rdao.findCompletedExamIds(uid);
            Set<Integer> completed = new HashSet<>(done);
            req.setAttribute("completedExams", completed);
            req.getRequestDispatcher("/jsp/list-exams.jsp").forward(req, resp);
        } catch (Exception e) { throw new ServletException(e); }
    }
}
