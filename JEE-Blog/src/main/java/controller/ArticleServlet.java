package controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.*;
import jakarta.servlet.http.*;

import dao.ArticleDAO;
import model.Article;
import model.User;

public class ArticleServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // ===============================
    // GET
    // ===============================
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String idParam = request.getParameter("id");

        // 🔹 View specific article
        if (idParam != null) {

            int id = Integer.parseInt(idParam);
            Article article = ArticleDAO.getArticleById(id);

            request.setAttribute("article", article);
            request.getRequestDispatcher("articles.jsp")
                   .forward(request, response);
            return;
        }

        // 🔹 Dashboard (list all articles)
        List<Article> articles = ArticleDAO.getAllArticles();
        request.setAttribute("articles", articles);
        request.getRequestDispatcher("dashboard.jsp")
               .forward(request, response);
    }

    // ===============================
    // POST
    // ===============================
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        // ===============================
        // ADD ARTICLE
        // ===============================
        if ("add".equals(action)) {

            String title = request.getParameter("title");
            String content = request.getParameter("content");
            String categoryParam = request.getParameter("categoryId");

            if (title != null && content != null &&
                categoryParam != null && !categoryParam.isEmpty()) {

                int categoryId = Integer.parseInt(categoryParam);

                Article article = new Article(title, content, user.getId());
                article.setCategoryId(categoryId);

                ArticleDAO.addArticle(article);
            }
        }

        // ===============================
        // DELETE ARTICLE
        // ===============================
        else if ("delete".equals(action)) {

            String idParam = request.getParameter("id");

            if (idParam != null) {
                int id = Integer.parseInt(idParam);
                ArticleDAO.deleteArticle(id);
            }
        }

        // ===============================
        // UPDATE ARTICLE
        // ===============================
        else if ("update".equals(action)) {

            String idParam = request.getParameter("id");
            String title = request.getParameter("title");
            String content = request.getParameter("content");
            String categoryParam = request.getParameter("categoryId");

            if (idParam != null && categoryParam != null) {

                int id = Integer.parseInt(idParam);
                int categoryId = Integer.parseInt(categoryParam);

                Article article = ArticleDAO.getArticleById(id);

                if (article != null) {
                    article.setTitle(title);
                    article.setContent(content);
                    article.setCategoryId(categoryId);

                    ArticleDAO.updateArticle(article);
                }
            }
        }

        // 🔥 IMPORTANT
        response.sendRedirect("article");
    }
}