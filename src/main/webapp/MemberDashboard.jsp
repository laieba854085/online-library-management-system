<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    HttpSession Session = request.getSession(false);
    if (Session == null || session.getAttribute("user") == null || !"member".equals(session.getAttribute("role"))) {
        response.sendRedirect("Member.jsp"); // redirect if not a logged-in member
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Member Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container-fluid">
        <span class="navbar-brand">Member Dashboard</span>
        <div class="d-flex ms-auto">
            <span class="text-light me-3">Welcome, <%= session.getAttribute("user") %></span>
            <a href="LogoutServlet" class="btn btn-outline-light">Logout</a>
        </div>
    </div>
</nav>

<!-- Main Content -->
<div class="container mt-4">
    <div class="row text-center">
        <div class="col-md-4">
            <a href="ViewBooks.jsp" class="btn btn-info w-100 mb-3">View Available Books</a>
        </div>
        <div class="col-md-4">
            <a href="MyBorrowedBooks.jsp" class="btn btn-secondary w-100 mb-3">My Borrowed Books</a>
        </div>
        <div class="col-md-4">
            <a href="home.jsp" class="btn btn-warning w-100 mb-3">Go to Home Page</a>
        </div>
    </div>
</div>

<!-- Footer -->
<footer class="bg-dark text-light text-center p-3 mt-5">
    © 2025 Digital Library Management System - Member Panel
</footer>

</body>
</html>