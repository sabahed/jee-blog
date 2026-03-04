<%@ page import="java.util.*,model.User" %>
<%@ page import="java.util.ResourceBundle" %>

<%
    User admin = (User) session.getAttribute("user");
    
    ResourceBundle messages = (ResourceBundle) session.getAttribute("messages");
    if (messages == null) {
        messages = ResourceBundle.getBundle("messages", new java.util.Locale("fr"));
    }

    if (admin == null || !admin.isAdmin()) {
        response.sendRedirect("dashboard.jsp");
        return;
    }

    List<User> users = (List<User>) request.getAttribute("users");
    Integer totalUsers = (Integer) request.getAttribute("totalUsers");
    Integer totalArticles = (Integer) request.getAttribute("totalArticles");
    Integer totalComments = (Integer) request.getAttribute("totalComments");
    Integer verifiedUsers = (Integer) request.getAttribute("verifiedUsers");
    Integer adminCount = (Integer) request.getAttribute("adminCount");
    Integer memberCount = (Integer) request.getAttribute("memberCount");
%>

<jsp:include page="includes/navbar.jsp" />

<style>
.admin-hero {
    background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
    border-radius: 20px;
    padding: 40px;
    color: white;
    margin-bottom: 30px;
    box-shadow: 0 10px 40px rgba(0,0,0,0.2);
}
.stat-card {
    border-radius: 15px;
    border: none;
    box-shadow: 0 5px 20px rgba(0,0,0,0.08);
    transition: transform 0.3s ease;
    height: 100%;
}
.stat-card:hover {
    transform: translateY(-5px);
}
.stat-icon {
    width: 60px;
    height: 60px;
    border-radius: 15px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 1.5rem;
}
.user-table-card {
    border-radius: 15px;
    border: none;
    box-shadow: 0 5px 20px rgba(0,0,0,0.08);
}
.user-badge {
    padding: 5px 12px;
    border-radius: 20px;
    font-size: 0.75rem;
}
.admin-badge {
    background: #e74c3c;
    color: white;
}
.member-badge {
    background: #3498db;
    color: white;
}
.verified-badge {
    background: #27ae60;
    color: white;
}
.unverified-badge {
    background: #95a5a6;
    color: white;
}
.action-btn {
    padding: 5px 10px;
    font-size: 0.8rem;
}
.quick-actions {
    border-radius: 15px;
    background: white;
    box-shadow: 0 5px 20px rgba(0,0,0,0.08);
    padding: 20px;
}
.quick-action-btn {
    border-radius: 10px;
    padding: 15px;
    transition: all 0.3s ease;
}
.quick-action-btn:hover {
    transform: scale(1.02);
    box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}
</style>

<div class="container mt-5">
    
    <!-- Admin Hero Section -->
    <div class="admin-hero">
        <div class="row align-items-center">
            <div class="col-md-8">
                <h1 class="fw-bold mb-2">
                    <i class="fas fa-shield-alt"></i> <%= messages.getString("admin.dashboard") %>
                </h1>
                <p class="mb-0 opacity-75">
                    <%= messages.getString("admin.welcome") %>, <strong><%= admin.getUsername() %></strong>
                </p>
            </div>
            <div class="col-md-4 text-md-end">
                <div class="btn-group">
                    <a href="AdminServlet" class="btn btn-light">
                        <i class="fas fa-sync-alt"></i> <%= messages.getString("admin.refresh") %>
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Statistics Cards -->
    <div class="row mb-4">
        <div class="col-md-3 mb-3">
            <div class="card stat-card">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-start">
                        <div>
                            <p class="text-muted mb-1"><%= messages.getString("admin.totalUsers") %></p>
                            <h2 class="fw-bold mb-0"><%= totalUsers != null ? totalUsers : 0 %></h2>
                        </div>
                        <div class="stat-icon bg-primary bg-opacity-10 text-primary">
                            <i class="fas fa-users"></i>
                        </div>
                    </div>
                    <small class="text-success">
                        <i class="fas fa-arrow-up"></i> <%= verifiedUsers != null ? verifiedUsers : 0 %> <%= messages.getString("admin.verified") %>
                    </small>
                </div>
            </div>
        </div>
        
        <div class="col-md-3 mb-3">
            <div class="card stat-card">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-start">
                        <div>
                            <p class="text-muted mb-1"><%= messages.getString("admin.totalArticles") %></p>
                            <h2 class="fw-bold mb-0"><%= totalArticles != null ? totalArticles : 0 %></h2>
                        </div>
                        <div class="stat-icon bg-success bg-opacity-10 text-success">
                            <i class="fas fa-file-alt"></i>
                        </div>
                    </div>
                    <small class="text-muted">
                        <i class="fas fa-chart-line"></i> <%= messages.getString("admin.articles") %>
                    </small>
                </div>
            </div>
        </div>
        
        <div class="col-md-3 mb-3">
            <div class="card stat-card">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-start">
                        <div>
                            <p class="text-muted mb-1"><%= messages.getString("admin.totalComments") %></p>
                            <h2 class="fw-bold mb-0"><%= totalComments != null ? totalComments : 0 %></h2>
                        </div>
                        <div class="stat-icon bg-warning bg-opacity-10 text-warning">
                            <i class="fas fa-comments"></i>
                        </div>
                    </div>
                    <small class="text-muted">
                        <i class="fas fa-bolt"></i> <%= messages.getString("admin.interactions") %>
                    </small>
                </div>
            </div>
        </div>
        
        <div class="col-md-3 mb-3">
            <div class="card stat-card">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-start">
                        <div>
                            <p class="text-muted mb-1"><%= messages.getString("admin.activeMembers") %></p>
                            <h2 class="fw-bold mb-0"><%= memberCount != null ? memberCount : 0 %></h2>
                        </div>
                        <div class="stat-icon bg-info bg-opacity-10 text-info">
                            <i class="fas fa-user-check"></i>
                        </div>
                    </div>
                    <small class="text-muted">
                        <i class="fas fa-shield-alt"></i> <%= adminCount != null ? adminCount : 0 %> <%= messages.getString("admin.admins") %>
                    </small>
                </div>
            </div>
        </div>
    </div>

    <!-- Quick Actions -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="quick-actions">
                <h5 class="mb-3"><i class="fas fa-bolt text-primary"></i> <%= messages.getString("admin.quickActions") %></h5>
                <div class="row">
                    <div class="col-md-3 mb-2">
                        <a href="dashboard.jsp" class="btn btn-outline-primary w-100 quick-action-btn">
                            <i class="fas fa-home fa-2x d-block mb-2"></i>
                            <%= messages.getString("nav.home") %>
                        </a>
                    </div>
                    <div class="col-md-3 mb-2">
                        <a href="article" class="btn btn-outline-success w-100 quick-action-btn">
                            <i class="fas fa-file-alt fa-2x d-block mb-2"></i>
                            <%= messages.getString("admin.viewArticles") %>
                        </a>
                    </div>
                    <div class="col-md-3 mb-2">
                        <a href="profile" class="btn btn-outline-info w-100 quick-action-btn">
                            <i class="fas fa-user-cog fa-2x d-block mb-2"></i>
                            <%= messages.getString("nav.profile") %>
                        </a>
                    </div>
                    <div class="col-md-3 mb-2">
                        <a href="addArticle.jsp" class="btn btn-outline-warning w-100 quick-action-btn">
                            <i class="fas fa-plus-circle fa-2x d-block mb-2"></i>
                            <%= messages.getString("nav.addArticle") %>
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Users Table -->
    <div class="row">
        <div class="col-12">
            <div class="card user-table-card">
                <div class="card-header bg-white py-3">
                    <h4 class="mb-0">
                        <i class="fas fa-users text-primary"></i> <%= messages.getString("admin.userManagement") %>
                    </h4>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-hover mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th class="px-4">ID</th>
                                    <th><%= messages.getString("register.username") %></th>
                                    <th><%= messages.getString("register.email") %></th>
                                    <th><%= messages.getString("profile.status") %></th>
                                    <th><%= messages.getString("admin.lastLogin") %></th>
                                    <th><%= messages.getString("admin.loginCount") %></th>
                                    <th><%= messages.getString("profile.memberSince") %></th>
                                    <th><%= messages.getString("common.edit") %></th>
                                </tr>
                            </thead>
                            <tbody>
                                <% if(users != null && !users.isEmpty()) { %>
                                    <% for(User u : users) { %>
                                        <tr>
                                            <td class="px-4"><strong>#<%= u.getId() %></strong></td>
                                            <td>
                                                <div class="d-flex align-items-center">
                                                    <i class="fas fa-user-circle me-2 text-muted"></i>
                                                    <strong><%= u.getUsername() %></strong>
                                                </div>
                                            </td>
                                            <td><%= u.getEmail() %></td>
                                            <td>
                                                <% if(u.isAdmin()) { %>
                                                    <span class="user-badge admin-badge">
                                                        <i class="fas fa-shield-alt"></i> ADMIN
                                                    </span>
                                                <% } else { %>
                                                    <span class="user-badge member-badge">
                                                        <i class="fas fa-user"></i> MEMBER
                                                    </span>
                                                <% } %>
                                                <% if(u.isVerified()) { %>
                                                    <span class="user-badge verified-badge ms-1">
                                                        <i class="fas fa-check"></i>
                                                    </span>
                                                <% } else { %>
                                                    <span class="user-badge unverified-badge ms-1">
                                                        <i class="fas fa-times"></i>
                                                    </span>
                                                <% } %>
                                            </td>
                                            <td>
                                                <% if(u.getLastLogin() != null) { %>
                                                    <small class="text-success"><i class="fas fa-clock"></i> <%= u.getLastLogin() %></small>
                                                <% } else { %>
                                                    <small class="text-muted"><i class="fas fa-minus"></i></small>
                                                <% } %>
                                            </td>
                                            <td>
                                                <span class="badge bg-secondary"><%= u.getLoginCount() %></span>
                                            </td>
                                            <td><small><%= u.getCreatedAt() %></small></td>
                                            <td>
                                                <% if(!u.isAdmin() || u.getId() != admin.getId()) { %>
                                                    <form method="post" class="d-inline">
                                                        <% if(!u.isAdmin()) { %>
                                                            <input type="hidden" name="action" value="promote">
                                                            <input type="hidden" name="userId" value="<%= u.getId() %>">
                                                            <button type="submit" class="btn btn-success btn-sm action-btn" 
                                                                onclick="return confirm('<%= messages.getString("admin.confirmPromote") %>')">
                                                                <i class="fas fa-arrow-up"></i> <%= messages.getString("admin.promote") %>
                                                            </button>
                                                        <% } %>
                                                    </form>
                                                    <form method="post" class="d-inline">
                                                        <input type="hidden" name="action" value="delete">
                                                        <input type="hidden" name="userId" value="<%= u.getId() %>">
                                                        <button type="submit" class="btn btn-danger btn-sm action-btn" 
                                                            onclick="return confirm('<%= messages.getString("admin.confirmDelete") %>')">
                                                            <i class="fas fa-trash"></i>
                                                        </button>
                                                    </form>
                                                <% } else { %>
                                                    <span class="text-muted"><small><i class="fas fa-lock"></i> You</small></span>
                                                <% } %>
                                            </td>
                                        </tr>
                                    <% } %>
                                <% } else { %>
                                    <tr>
                                        <td colspan="6" class="text-center py-4 text-muted">
                                            <i class="fas fa-users fa-3x mb-2 d-block"></i>
                                            <%= messages.getString("admin.noUsers") %>
                                        </td>
                                    </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
