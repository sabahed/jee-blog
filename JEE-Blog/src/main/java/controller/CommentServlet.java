package controller;

import java.io.IOException;

import jakarta.servlet.*;
import jakarta.servlet.http.*;

import dao.CommentDAO;
import model.Comment;
import model.User;


public class CommentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String content = request.getParameter("content");
        String articleIdParam = request.getParameter("articleId");
        String parentIdParam = request.getParameter("parentId");

        if (content == null || articleIdParam == null || content.trim().isEmpty()) {
            response.sendRedirect("article?id=" + articleIdParam);
            return;
        }

        int articleId = Integer.parseInt(articleIdParam);
        
        Comment comment = new Comment();
        comment.setContent(content);
        comment.setArticleId(articleId);
        comment.setUserId(user.getId());

        // Handle reply to a comment
        if (parentIdParam != null && !parentIdParam.isEmpty()) {
            try {
                int parentId = Integer.parseInt(parentIdParam);
                comment.setParentId(parentId);
            } catch (NumberFormatException e) {
                // Not a reply, parentId stays null
            }
        }

        CommentDAO.addComment(comment);

        response.sendRedirect("article?id=" + articleId);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        String commentIdParam = request.getParameter("commentId");
        String articleIdParam = request.getParameter("articleId");

        if ("delete".equals(action) && commentIdParam != null && articleIdParam != null) {
            int commentId = Integer.parseInt(commentIdParam);
            int articleId = Integer.parseInt(articleIdParam);
            
            CommentDAO.deleteComment(commentId);
            
            response.sendRedirect("article?id=" + articleId);
        } else {
            response.sendRedirect("dashboard.jsp");
        }
    }
}
