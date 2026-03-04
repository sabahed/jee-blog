package controller;

import jakarta.servlet.ServletException;

import jakarta.servlet.http.*;
import java.io.IOException;

import dao.UserDAO;
import model.User;


public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email").trim();
        String password = request.getParameter("password").trim();

        UserDAO userDAO = new UserDAO();
        User user = userDAO.login(email, password);

        if (user != null) {

            // mise à jour des infos de connexion
            userDAO.updateLoginInfo(user.getId());

            // récupérer les infos mises à jour
            user = userDAO.getUserById(user.getId());

            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            // redirection selon role
            if ("ADMIN".equals(user.getRole())) {
                response.sendRedirect("AdminServlet");
            } else {
                response.sendRedirect("dashboard.jsp");
            }

        } else {

            request.setAttribute("error", "invalid");
            request.getRequestDispatcher("login.jsp").forward(request, response);

        }
    }
}