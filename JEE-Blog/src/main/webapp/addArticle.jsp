<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*,dao.CategoryDAO,model.Category,model.User" %>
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

    CategoryDAO cdao = new CategoryDAO();
    List<Category> categories = cdao.getAllCategories();
%>

<jsp:include page="includes/navbar.jsp" />

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="card shadow-sm border-0">
                <div class="card-header bg-primary text-white">
                    <h4 class="mb-0">
                        <i class="fas fa-plus-circle"></i>
                        <%= messages.getString("article.add") %>
                    </h4>
                </div>

                <div class="card-body p-4">
                    <form action="article" method="post">
                        <input type="hidden" name="action" value="add">

                        <!-- TITLE -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">
                                <%= messages.getString("article.title") %>
                            </label>
                            <input type="text" name="title" class="form-control"
                                   placeholder="<%= messages.getString("article.titlePlaceholder") %>" required>
                        </div>

                        <!-- CONTENT -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">
                                <%= messages.getString("article.content") %>
                            </label>
                            <textarea name="content" class="form-control" rows="8"
                                      placeholder="<%= messages.getString("article.contentPlaceholder") %>" required></textarea>
                        </div>

                        <!-- CATEGORY + SEMESTER -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">Catégorie & Semestre</label>
                            <select name="categoryId" class="form-control" required>
                                <option value="">-- Choisir --</option>
                                <% for(Category c : categories){ %>
                                    <option value="<%= c.getId() %>">
                                        <%= c.getName() %> - <%= c.getSemester() %>
                                    </option>
                                <% } %>
                            </select>
                        </div>

                        <!-- BUTTONS -->
                        <div class="d-flex gap-2">
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-save"></i>
                                <%= messages.getString("article.publish") %>
                            </button>

                            <a href="dashboard.jsp" class="btn btn-secondary">
                                <i class="fas fa-times"></i>
                                <%= messages.getString("common.cancel") %>
                            </a>
                        </div>
                    </form>
                </div>

            </div>
        </div>
    </div>
</div>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>