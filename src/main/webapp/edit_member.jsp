<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    int id = (int) request.getAttribute("id");
    String username = (String) request.getAttribute("username");
    String password = (String) request.getAttribute("password");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Member</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-5">
    <h2 class="mb-4">Edit Member</h2>
    <form method="post" action="UpdateMemberServlet">
        <input type="hidden" name="id" value="<%= id %>"/>

        <div class="form-group">
            <label>Username:</label>
            <input type="text" name="username" class="form-control" value="<%= username %>" required>
        </div>

        <div class="form-group">
            <label>Password:</label>
            <input type="text" name="password" class="form-control" value="<%= password %>" required>
        </div>

        <button type="submit" class="btn btn-primary">Update</button>
        <a href="ViewMembersServlet" class="btn btn-secondary">Cancel</a>
    </form>
</div>
</body>
</html>