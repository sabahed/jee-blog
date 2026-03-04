<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ResourceBundle" %>
<%
    ResourceBundle messages = (ResourceBundle) session.getAttribute("messages");
    if (messages == null) {
        messages = ResourceBundle.getBundle("messages", new java.util.Locale("fr"));
    }
    String currentLang = (String) session.getAttribute("currentLang");
    if (currentLang == null) currentLang = "fr";
%>
<%
    model.User user = (model.User) session.getAttribute("user");
%>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="dashboard.jsp">
            <i class="fas fa-blog"></i> <%= messages.getString("app.title") %>
        </a>

        <div class="navbar-nav ms-auto">
            <!-- Language Switcher -->
            <div class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="#" id="langDropdown" role="button" data-bs-toggle="dropdown">
                    <i class="fas fa-globe"></i> <%= currentLang.equals("fr") ? "FR" : "EN" %>
                </a>
                <ul class="dropdown-menu dropdown-menu-end">
                    <li><a class="dropdown-item" href="?lang=fr">Français</a></li>
                    <li><a class="dropdown-item" href="?lang=en">English</a></li>
                </ul>
            </div>

            <% if (user != null) { %>
                <a class="nav-link" href="article"><%= messages.getString("nav.home") %></a>
                <a class="nav-link" href="profile"><%= messages.getString("nav.profile") %></a>
                <% if (user.isAdmin()) { %>
                    <a class="nav-link text-warning" href="AdminServlet">
                        <i class="fas fa-shield-alt"></i> <%= messages.getString("nav.admin") %>
                    </a>
                <% } %>
                <a class="btn btn-success ms-2" href="addArticle.jsp"><%= messages.getString("nav.addArticle") %></a>
                <a class="btn btn-danger ms-2" href="LogoutServlet"><%= messages.getString("nav.logout") %></a>
            <% } else { %>
                <a class="nav-link" href="login.jsp"><%= messages.getString("nav.login") %></a>
                <a class="btn btn-primary ms-2" href="register.jsp"><%= messages.getString("nav.register") %></a>
            <% } %>
        </div>
    </div>
</nav>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

