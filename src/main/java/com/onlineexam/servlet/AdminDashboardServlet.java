package com.onlineexam.servlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
public class AdminDashboardServlet extends HttpServlet {
    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Boolean isAdmin = (Boolean) req.getSession().getAttribute("admin");
        if (isAdmin == null || !isAdmin) { resp.sendRedirect(req.getContextPath()+"/servlet/AdminLoginServlet"); return; }
        req.getRequestDispatcher("/jsp/admin-dashboard.jsp").forward(req, resp);
    }
}
