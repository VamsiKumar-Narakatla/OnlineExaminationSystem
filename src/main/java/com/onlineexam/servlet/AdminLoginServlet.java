package com.onlineexam.servlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import com.onlineexam.dao.DBConnection;
public class AdminLoginServlet extends HttpServlet {
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/jsp/admin-login.jsp").forward(req, resp);
    }
    @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String user = req.getParameter("username");
        String pass = req.getParameter("password");
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT id FROM admin WHERE username=? AND password=?")) {
            ps.setString(1,user); ps.setString(2,pass);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    req.getSession().setAttribute("admin", true);
                    resp.sendRedirect(req.getContextPath()+"/servlet/AdminDashboardServlet");
                    return;
                }
            }
        } catch (Exception e) { throw new ServletException(e); }
        req.setAttribute("error","Invalid admin credentials");
        req.getRequestDispatcher("/jsp/admin-login.jsp").forward(req, resp);
    }
}
