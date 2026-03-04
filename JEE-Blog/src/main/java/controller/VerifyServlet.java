package controller;

import java.io.IOException;

import jakarta.servlet.*;

import jakarta.servlet.http.*;

import dao.UserDAO;


public class VerifyServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String token = request.getParameter("token");
        
        if (token != null && !token.isEmpty()) {
            UserDAO userDAO = new UserDAO();
            boolean verified = userDAO.verifyEmail(token);
            
            if (verified) {
                request.setAttribute("verified", true);
            } else {
                request.setAttribute("verified", false);
            }
        } else {
            request.setAttribute("verified", false);
        }
        
        request.getRequestDispatcher("/verify.jsp").forward(request, response);
    }
}

