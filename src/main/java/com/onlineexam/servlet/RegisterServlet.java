package com.onlineexam.servlet;
import com.onlineexam.dao.UserDAO;
import com.onlineexam.model.User;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
public class RegisterServlet extends HttpServlet {
    private UserDAO udao = new UserDAO();
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/jsp/register.jsp").forward(req, resp);
    }
    @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String username = req.getParameter("username");
            String email = req.getParameter("email");
            String password = req.getParameter("password");
            User u = new User();
            u.setUsername(username); u.setEmail(email); u.setPassword(password);
            boolean ok = udao.addUser(u);
            if (ok) { req.setAttribute("message","Registered successfully"); req.getRequestDispatcher("/jsp/login.jsp").forward(req, resp); }
            else { req.setAttribute("error","Registration failed"); req.getRequestDispatcher("/jsp/register.jsp").forward(req, resp); }
        } catch (Exception e) { throw new ServletException(e); }
    }
}
