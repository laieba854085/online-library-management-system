<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%
    String msg = request.getParameter("msg");
%>

<h2 style="text-align:center;">New Member Registration</h2>
<% if ("success".equals(msg)) { %>
    <p style="color:green; text-align:center;">Registration Successful! Please <a href="Member.jsp">Login</a>.</p>
<% } %>
<% if ("fail".equals(msg)) { %>
    <p style="color:red; text-align:center;">Username already exists or error occurred!</p>
<% } %>

<form action="RegisterMemberServlet" method="post" style="max-width:400px;margin:auto;padding:20px;border:1px solid #ccc;border-radius:8px;">
    <div class="form-group">
        <label>Username</label>
        <input type="text" name="username" class="form-control" required />
    </div>
    <div class="form-group">
        <label>Password</label>
        <input type="password" name="password" class="form-control" required />
    </div>
    <br>
    <button type="submit" class="btn btn-primary btn-block">Register</button>
</form>
</body>
</html>