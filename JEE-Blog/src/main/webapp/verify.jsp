<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ResourceBundle" %>
<%
    ResourceBundle messages = (ResourceBundle) session.getAttribute("messages");
    if (messages == null) {
        messages = ResourceBundle.getBundle("messages", new java.util.Locale("fr"));
    }
    
    Boolean verified = (Boolean) request.getAttribute("verified");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= messages.getString("verify.title") %> - JEE Blog</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .verify-card {
            background: white;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            overflow: hidden;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="verify-card p-5 text-center">
                    <% if (verified != null && verified) { %>
                        <i class="fas fa-check-circle text-success fa-5x mb-4"></i>
                        <h2 class="text-success"><%= messages.getString("verify.success") %></h2>
                        <p class="mt-3">
                            <a href="login.jsp" class="btn btn-primary">
                                <%= messages.getString("nav.login") %>
                            </a>
                        </p>
                    <% } else { %>
                        <i class="fas fa-times-circle text-danger fa-5x mb-4"></i>
                        <h2 class="text-danger"><%= messages.getString("verify.error") %></h2>
                        <p class="mt-3">
                            <a href="login.jsp" class="btn btn-primary">
                                <%= messages.getString("nav.login") %>
                            </a>
                        </p>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

