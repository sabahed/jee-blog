package filter;

import java.io.IOException;
import java.util.Locale;
import java.util.ResourceBundle;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebFilter("/*")
public class I18nFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        HttpSession session = req.getSession();
        
        String lang = req.getParameter("lang");
        
        if (lang != null && (lang.equals("fr") || lang.equals("en"))) {
            session.setAttribute("lang", lang);
        }
        
        String currentLang = (String) session.getAttribute("lang");
        if (currentLang == null) {
            currentLang = "fr";
            session.setAttribute("lang", currentLang);
        }
        
        Locale locale = new Locale(currentLang);
        ResourceBundle messages = ResourceBundle.getBundle("messages", locale);
        
        session.setAttribute("messages", messages);
        session.setAttribute("currentLang", currentLang);
        
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
    }
}

