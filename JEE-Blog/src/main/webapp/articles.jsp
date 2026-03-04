<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.*,model.*,java.util.*,java.util.ResourceBundle" %>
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
    
    int id = Integer.parseInt(request.getParameter("id"));
    ArticleDAO adao = new ArticleDAO();
    CommentDAO cdao = new CommentDAO();

    Article article = adao.getArticleById(id);
    List<Comment> comments = cdao.getCommentsByArticle(id);
    int commentCount = cdao.countCommentsByArticle(id);
%>
<jsp:include page="includes/navbar.jsp" />

<style>
.article-card {
    border-radius: 20px;
    box-shadow: 0 10px 40px rgba(0,0,0,0.08);
    border: none;
}
.article-header {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    border-radius: 20px 20px 0 0;
    padding: 30px;
    color: white;
}
.article-content {
    font-size: 1.1rem;
    line-height: 1.8;
    color: #444;
}
.comment-card {
    border-radius: 15px;
    transition: all 0.3s ease;
    border-left: 4px solid #667eea;
}
.comment-card:hover {
    transform: translateX(5px);
    box-shadow: 0 5px 20px rgba(0,0,0,0.1);
}
.admin-comment {
    border-left-color: #e74c3c;
    background: #fff5f5;
}
.reply-card {
    margin-left: 40px;
    border-left-color: #27ae60;
    background: #f8fff8;
}
.reply-form {
    display: none;
    margin-top: 15px;
    padding: 15px;
    background: #f8f9fa;
    border-radius: 10px;
}
.reply-form.active {
    display: block;
    animation: slideDown 0.3s ease;
}
@keyframes slideDown {
    from { opacity: 0; transform: translateY(-10px); }
    to { opacity: 1; transform: translateY(0); }
}
.category-badge {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    padding: 8px 20px;
    border-radius: 20px;
    font-size: 0.85rem;
}
.comment-count {
    background: #667eea;
    color: white;
    padding: 5px 15px;
    border-radius: 20px;
}
</style>

<div class="container mt-5">
    <div class="row">
        <div class="col-lg-10 mx-auto">
            <a href="article" class="btn btn-outline-dark mb-4 px-4">
                <i class="fas fa-arrow-left"></i> <%= messages.getString("article.back") %>
            </a>
            
            <!-- Article Card -->
            <div class="card article-card mb-4">
                <div class="article-header">
                    <div class="d-flex justify-content-between align-items-start">
                        <div>
                            <% if(article.getCategoryName() != null) { %>
                                <span class="category-badge mb-2 d-inline-block">
                                    <i class="fas fa-folder"></i> <%= article.getCategoryName() %>
                                </span>
                            <% } %>
                            <h1 class="fw-bold mb-2"><%= article.getTitle() %></h1>
                        </div>
                        <span class="comment-count">
                            <i class="fas fa-comments"></i> <%= commentCount %>
                        </span>
                    </div>
                    <div class="d-flex align-items-center mt-3">
                        <div class="me-3">
                            <i class="fas fa-user-circle fa-2x"></i>
                        </div>
                        <div>
                            <strong><%= article.getUsername() %></strong>
                            <br>
                            <small><i class="fas fa-calendar"></i> <%= article.getCreatedAt() %></small>
                        </div>
                    </div>
                </div>
                
                <div class="card-body p-5">
                    <div class="article-content">
                        <%= article.getContent() %>
                    </div>
                    
                    <% if (article.getUserId() == user.getId() || user.isAdmin()) { %>
                    <div class="mt-4 pt-3 border-top">
                        <a href="editArticle.jsp?id=<%= article.getId() %>" class="btn btn-warning btn-sm">
                            <i class="fas fa-edit"></i> <%= messages.getString("common.edit") %>
                        </a>
                        <a href="DeleteArticleServlet?id=<%= article.getId() %>" class="btn btn-danger btn-sm" onclick="return confirm('Êtes-vous sûr?')">
                            <i class="fas fa-trash"></i> <%= messages.getString("common.delete") %>
                        </a>
                    </div>
                    <% } %>
                </div>
            </div>

            <!-- Comments Section -->
            <div class="comments-section">
                <h4 class="mb-4">
                    <i class="fas fa-comments text-primary"></i> <%= messages.getString("comment.title") %>
                    <span class="badge bg-primary"><%= commentCount %></span>
                </h4>

                <!-- Add Comment Form -->
                <div class="card mb-4 border-0 shadow-sm">
                    <div class="card-body p-4">
                        <h5 class="mb-3"><i class="fas fa-pen"></i> <%= messages.getString("comment.add") %></h5>
                        <form action="comment" method="post" id="commentForm">
                            <input type="hidden" name="articleId" value="<%= id %>">
                            <div class="mb-3">
                                <textarea name="content" class="form-control" rows="3" 
                                    placeholder="<%= messages.getString("comment.placeholder") %>" 
                                    required style="border-radius: 10px;"></textarea>
                            </div>
                            <button type="submit" class="btn btn-primary px-4">
                                <i class="fas fa-paper-plane"></i> <%= messages.getString("comment.submit") %>
                            </button>
                        </form>
                    </div>
                </div>

                <!-- Comments List -->
                <% if(comments.isEmpty()) { %>
                    <div class="alert alert-info text-center py-4">
                        <i class="fas fa-comments fa-3x mb-3 text-info"></i>
                        <p class="mb-0"><%= messages.getString("comment.noComments") %></p>
                    </div>
                <% } else { %>
                    <% for(Comment c : comments){ %>
                        <div class="card comment-card mb-3 <%= c.isAdmin() ? "admin-comment" : "" %>">
                            <div class="card-body p-4">
                                <div class="d-flex justify-content-between align-items-start">
                                    <div class="d-flex align-items-center">
                                        <div class="me-3">
                                            <% if(c.isAdmin()) { %>
                                                <i class="fas fa-shield-alt fa-2x text-danger"></i>
                                            <% } else { %>
                                                <i class="fas fa-user-circle fa-2x text-primary"></i>
                                            <% } %>
                                        </div>
                                        <div>
                                            <strong>
                                                <%= c.getUsername() %>
                                                <% if(c.isAdmin()) { %>
                                                    <span class="badge bg-danger ms-1">ADMIN</span>
                                                <% } %>
                                            </strong>
                                            <br>
                                            <small class="text-muted">
                                                <i class="fas fa-clock"></i> <%= c.getCreatedAt() %>
                                            </small>
                                        </div>
                                    </div>
                                    <button class="btn btn-sm btn-outline-primary reply-btn" onclick="toggleReplyForm(<%= c.getId() %>)">
                                        <i class="fas fa-reply"></i> <%= messages.getString("comment.reply") %>
                                    </button>
                                </div>
                                <p class="mt-3 mb-0"><%= c.getContent() %></p>
                                
                                <!-- Delete Comment Button -->
                                <% if (c.getUserId() == user.getId() || user.isAdmin()) { %>
                                <div class="mt-2">
                                    <a href="comment?action=delete&commentId=<%= c.getId() %>&articleId=<%= id %>" 
                                       class="btn btn-sm btn-outline-danger" 
                                       onclick="return confirm('Êtes-vous sûr de vouloir supprimer ce commentaire?')">
                                        <i class="fas fa-trash"></i> <%= messages.getString("common.delete") %>
                                    </a>
                                </div>
                                <% } %>
                                
                                <!-- Reply Form -->
                                <div class="reply-form" id="replyForm_<%= c.getId() %>">
                                    <form action="comment" method="post">
                                        <input type="hidden" name="articleId" value="<%= id %>">
                                        <input type="hidden" name="parentId" value="<%= c.getId() %>">
                                        <div class="mb-2">
                                            <textarea name="content" class="form-control" rows="2" 
                                                placeholder="<%= messages.getString("comment.replyPlaceholder") %>" required></textarea>
                                        </div>
                                        <button type="submit" class="btn btn-success btn-sm">
                                            <i class="fas fa-paper-plane"></i> <%= messages.getString("comment.sendReply") %>
                                        </button>
                                        <button type="button" class="btn btn-secondary btn-sm" onclick="toggleReplyForm(<%= c.getId() %>)">
                                            <i class="fas fa-times"></i> <%= messages.getString("common.cancel") %>
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </div>
                        
                        <!-- Replies -->
                        <% for(Comment reply : c.getReplies()) { %>
                            <div class="card reply-card mb-2">
                                <div class="card-body p-3">
                                    <div class="d-flex justify-content-between">
                                        <div class="d-flex align-items-center">
                                            <div class="me-2">
                                                <% if(reply.isAdmin()) { %>
                                                    <i class="fas fa-shield-alt text-danger"></i>
                                                <% } else { %>
                                                    <i class="fas fa-user-circle text-success"></i>
                                                <% } %>
                                            </div>
                                            <div>
                                                <strong>
                                                    <%= reply.getUsername() %>
                                                    <% if(reply.isAdmin()) { %>
                                                        <span class="badge bg-danger ms-1">ADMIN</span>
                                                    <% } %>
                                                </strong>
                                                <small class="text-muted"> • <%= reply.getCreatedAt() %></small>
                                            </div>
                                        </div>
                                    </div>
                                    <p class="mt-2 mb-0 small"><%= reply.getContent() %></p>
                                </div>
                            </div>
                        <% } %>
                    <% } %>
                <% } %>
            </div>
        </div>
    </div>
</div>

<script>
function toggleReplyForm(commentId) {
    var form = document.getElementById('replyForm_' + commentId);
    form.classList.toggle('active');
}
</script>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

