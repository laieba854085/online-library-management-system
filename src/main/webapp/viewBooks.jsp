<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.library.util.DBUtil" %>
<html>
<head><title>Book List</title></head>
<body>
<h2>Available Books</h2>
<table border="1">
<tr><th>Title</th><th>Author</th><th>PDF</th></tr>
<%
    try (Connection conn = DBUtil.getConnection();
         PreparedStatement ps = conn.prepareStatement("SELECT * FROM books");
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {
%>
<tr>
    <td><%= rs.getString("title") %></td>
    <td><%= rs.getString("author") %></td>
    <td><a href="<%= rs.getString("pdf_path") %>" target="_blank">View</a> |
        <a href="<%= rs.getString("pdf_path") %>" download>Download</a></td>
</tr>
<%
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
</table>
</body>
</html>