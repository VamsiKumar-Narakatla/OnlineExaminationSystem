package com.onlineexam.servlet;
import com.onlineexam.dao.UserDAO;
import com.onlineexam.model.User;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
public class LoginServlet extends HttpServlet {
    private UserDAO udao = new UserDAO();
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/jsp/login.jsp").forward(req, resp);
    }
    @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String email = req.getParameter("email");
            String password = req.getParameter("password");
            User u = udao.findByEmailAndPassword(email, password);
            if (u != null) {
                req.getSession().setAttribute("userId", u.getId());
                req.getSession().setAttribute("username", u.getUsername());
                resp.sendRedirect(req.getContextPath()+"/servlet/ListExamsServlet");
            } else {
                req.setAttribute("error","Invalid credentials");
                req.getRequestDispatcher("/jsp/login.jsp").forward(req, resp);
            }
        } catch (Exception e) { throw new ServletException(e); }
    }
}
