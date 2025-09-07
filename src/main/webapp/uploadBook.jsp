<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<html>
<head>
    <title>Upload Book</title>
</head>
<body>
<h2>Upload PDF Book</h2>
<form action="UploadBookServlet" method="post" enctype="multipart/form-data">
    Title: <input type="text" name="title" required><br><br>
    Author: <input type="text" name="author" required><br><br>
    PDF File: <input type="file" name="pdf" accept="application/pdf" required><br><br>
    <input type="submit" value="Upload Book">
</form>
</body>
</html>