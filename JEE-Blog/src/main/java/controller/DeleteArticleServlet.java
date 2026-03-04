package controller;

import java.io.IOException;

import jakarta.servlet.*;
import jakarta.servlet.http.*;

import dao.ArticleDAO;
import model.User;

public class DeleteArticleServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String idParam = request.getParameter("id");
        
        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect("dashboard.jsp");
            return;
        }
        
        try {
            int articleId = Integer.parseInt(idParam);
            ArticleDAO.deleteArticle(articleId);
            response.sendRedirect("dashboard.jsp");
        } catch (NumberFormatException e) {
            response.sendRedirect("dashboard.jsp");
        }
    }
}

