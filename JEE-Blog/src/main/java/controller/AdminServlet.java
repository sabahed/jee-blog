package controller;

import java.io.IOException;
import java.util.List;

import dao.UserDAO;
import dao.ArticleDAO;
import dao.CommentDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.User;

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User currentUser = (User) session.getAttribute("user");

        if (currentUser == null || !currentUser.isAdmin()) {
            response.sendRedirect("dashboard.jsp");
            return;
        }

        UserDAO userDAO = new UserDAO();

        List<User> users = userDAO.getAllUsers();
        int totalUsers = userDAO.countUsers();
        int totalArticles = ArticleDAO.countArticles();
        int totalComments = CommentDAO.countAllComments();
        
        // Calculate verified users
        int verifiedUsers = 0;
        int adminCount = 0;
        for (User u : users) {
            if (u.isVerified()) verifiedUsers++;
            if (u.isAdmin()) adminCount++;
        }

        request.setAttribute("users", users);
        request.setAttribute("totalUsers", totalUsers);
        request.setAttribute("totalArticles", totalArticles);
        request.setAttribute("totalComments", totalComments);
        request.setAttribute("verifiedUsers", verifiedUsers);
        request.setAttribute("adminCount", adminCount);
        request.setAttribute("memberCount", totalUsers - adminCount);

        request.getRequestDispatcher("adminDashboard.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        int userId = Integer.parseInt(request.getParameter("userId"));

        UserDAO userDAO = new UserDAO();

        if ("promote".equals(action)) {
            userDAO.promoteToAdmin(userId);
        } else if ("delete".equals(action)) {
            userDAO.deleteUser(userId);
        }

        response.sendRedirect("AdminServlet");
    }
}
