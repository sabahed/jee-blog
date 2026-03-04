<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*,model.Article,model.User" %>
<%@ page import="java.util.ResourceBundle" %>

<%
    ResourceBundle messages = (ResourceBundle) session.getAttribute("messages");
    if (messages == null) {
        messages = ResourceBundle.getBundle("messages", new java.util.Locale("fr"));
    }

    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Article> articles = (List<Article>) request.getAttribute("articles");
    if (articles == null) {
        articles = new ArrayList<>();
    }
%>

<jsp:include page="includes/navbar.jsp" />

<style>
.article-card {
    border-radius: 15px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.08);
    transition: all 0.3s ease;
    border: none;
}
.article-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 25px rgba(0,0,0,0.12);
}
.category-badge {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    padding: 5px 15px;
    border-radius: 20px;
    font-size: 0.75rem;
    color: white;
}
.comment-badge {
    background: #28a745;
    padding: 5px 12px;
    border-radius: 20px;
    font-size: 0.75rem;
    color: white;
}
.btn-comments {
    border-radius: 20px;
    padding: 8px 20px;
    font-weight: 500;
}
.content-preview {
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
    overflow: hidden;
    color: #666;
}
</style>

<div class="container mt-5">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="fw-bold text-primary">
                <i class="fas fa-graduation-cap"></i> Dashboard Membre
            </h2>
            <p class="text-muted">Bienvenue, <strong><%= user.getUsername() %></strong></p>
        </div>
       
    </div>

    <hr>

    <% if(articles.isEmpty()) { %>
        <div class="alert alert-info text-center py-5">
            <i class="fas fa-book-open fa-4x mb-3 text-info"></i>
            <h4>Aucun article disponible</h4>
            <p class="mb-0">Soyez le premier à publier un article !</p>
            <a href="addArticle.jsp" class="btn btn-primary mt-3">
                <i class="fas fa-plus"></i> Créer un article
            </a>
        </div>
    <% } else { %>
        
        <div class="row">
            <% for(Article a : articles){ %>
                <div class="col-md-6 mb-4">
                    <div class="card article-card h-100">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-start mb-2">
                                <% if(a.getCategoryName() != null) { %>
                                    <span class="category-badge">
                                        <i class="fas fa-folder"></i> <%= a.getCategoryName() %>
                                    </span>
                                <% } %>
                                <% if(a.getSemester() != null) { %>
                                    <small class="text-muted">
                                        <i class="fas fa-calendar"></i> <%= a.getSemester() %>
                                    </small>
                                <% } %>
                            </div>
                            
                            <h4 class="card-title fw-bold text-dark">
                                <%= a.getTitle() %>
                            </h4>
                            
                            <p class="card-text content-preview">
                                <%= a.getContent() %>
                            </p>
                            
                            <div class="d-flex justify-content-between align-items-center mt-3">
                                <small class="text-muted">
                                    <i class="fas fa-user"></i> <%= a.getUsername() %>
                                </small>
                                <a href="article?id=<%= a.getId() %>" class="btn btn-outline-primary btn-comments">
                                    <i class="fas fa-comments"></i> Commentaires 
                                    <% if(a.getCommentCount() > 0) { %>
                                        <span class="badge bg-primary ms-1"><%= a.getCommentCount() %></span>
                                    <% } %>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            <% } %>
        </div>
        
    <% } %>

</div>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</body>
</html>

