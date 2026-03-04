package controller;

import java.io.IOException;

import jakarta.servlet.*;

import jakarta.servlet.http.*;

import dao.UserDAO;
import model.User;


public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User loggedInUser = (User) session.getAttribute("user");
        
        if (loggedInUser != null) {
            UserDAO userDAO = new UserDAO();
            User user = userDAO.getUserById(loggedInUser.getId());
            request.setAttribute("user", user);
            request.getRequestDispatcher("/profile.jsp").forward(request, response);
        } else {
            response.sendRedirect("login.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User loggedInUser = (User) session.getAttribute("user");
        
        if (loggedInUser != null) {
            String username = request.getParameter("username");
            
            User user = new User();
            user.setId(loggedInUser.getId());
            user.setUsername(username);
            
            UserDAO userDAO = new UserDAO();
            boolean success = userDAO.updateProfile(user);
            
            if (success) {
                loggedInUser.setUsername(username);
                session.setAttribute("user", loggedInUser);
                session.setAttribute("profileSuccess", "true");
            } else {
                session.setAttribute("profileError", "true");
            }
            
            response.sendRedirect("profile");
        } else {
            response.sendRedirect("login.jsp");
        }
    }
}

