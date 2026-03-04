package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import dao.UserDAO;
import model.User;

public class RegisterServlet extends HttpServlet {

    
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        User user = new User();
        user.setUsername(request.getParameter("username"));
        user.setEmail(request.getParameter("email"));
        user.setPassword(request.getParameter("password"));

        UserDAO userDAO = new UserDAO();
        String result = userDAO.register(user);
        
        if (result != null && !result.equals("emailExists")) {
            // Registration successful, email verification required
            // In production, you would send email with verification link
            // For now, redirect to login with success message
            request.getSession().setAttribute("registrationSuccess", "true");
            response.sendRedirect("login.jsp");
        } else if (result.equals("emailExists")) {
            request.setAttribute("error", "emailExists");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "registrationFailed");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}
