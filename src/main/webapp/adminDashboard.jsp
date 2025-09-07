<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    String adminUser = (String) session.getAttribute("adminUser");
    if (adminUser == null) {
        response.sendRedirect("admin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    
    <!-- Bootstrap CSS CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f0f8ff;
        }
        .dashboard-container {
            margin-top: 80px;
        }
        .dashboard-card {
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        a.btn {
            text-decoration: none;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">Library Admin Dashboard</a>
        <div class="d-flex">
            <span class="navbar-text me-3 text-white">
                Welcome, <%= adminUser %>
            </span>
            <a class="btn btn-outline-light btn-sm" href="logout.jsp">Logout</a>
        </div>
    </div>
</nav>

<!-- Main Content -->
<div class="container dashboard-container">
    <div class="row justify-content-center">
        <div class="col-md-6 dashboard-card bg-white text-center">
            <h2 class="mb-4">Admin Options</h2>

            <a href="RegisterMember.jsp" class="btn btn-success btn-lg mb-3 w-100">
                Register New Member
            </a>
            <a href="uploadBook.jsp" class="btn btn-secondary btn-lg mb-3 w-100">
               Upload Books
            </a>

            <a href="ViewMembersServlet" class="btn btn-primary btn-lg w-100">
                View Registered Members
            </a>
            
        </div>
    </div>
</div>

<!-- Bootstrap JS Bundle CDN (optional but good for interactions) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>