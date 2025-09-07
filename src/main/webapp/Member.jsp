<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Demo Library</title>
  <style>
    body {
      margin: 0;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      height: 100%;
      display: flex;
      flex-direction: column;
    }

    .main-section {
      position: relative;
      height: 25vh; /* Reduced height */
      color: white;
      overflow: hidden;
    }

    .slideshow {
      position: absolute;
      top: 0;
      left: 0;
      height: 100%;
      width: 100%;
      z-index: 0;
    }

    .slideshow img {
      position: absolute;
      width: 100%;
      height: 100%;
      object-fit: cover;
      animation: fade 15s infinite;
      opacity: 0;
    }

    .slideshow img:nth-child(1) { animation-delay: 0s; }
    .slideshow img:nth-child(2) { animation-delay: 5s; }
    .slideshow img:nth-child(3) { animation-delay: 10s; }

    @keyframes fade {
      0% { opacity: 0; }
      10% { opacity: 1; }
      30% { opacity: 1; }
      40% { opacity: 0; }
      100% { opacity: 0; }
    }






.top-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  background-color: transparent;
  padding: 12px 40px;
  z-index: 1;
  backdrop-filter: brightness(90%) contrast(120%); /* Improves clarity on any background */
}

.header-left h1,
.header-left p {
  color: #ffffff;
  text-shadow: 0 1px 4px rgba(0, 0, 0, 0.6); /* Helps header text pop */
}



.navbar {
  display: flex;
  gap: 20px; /* Reduced from 25px for tighter spacing */
}

.navbar a {
  padding: 4px 8px; /* Adds breathing room around each link */
  color: #fff;
  font-weight: bold;
  font-size: 16px;
  text-decoration: none;
  text-shadow: 0 1px 3px rgba(0, 0, 0, 0.6);
  transition: color 0.3s ease;
}

.navbar a:hover {
  color: #ffeb3b;
  text-decoration: underline;
}

















    .header-left {
      display: flex;
      flex-direction: column;
    }

    .header-left h1 {
      font-size: 32px;
      margin: 0;
    }

    .header-left p {
      margin: 4px 0 0;
      font-size: 18px;
      font-style: italic;
    }

 













    .search-container {
      position: absolute;
      bottom: -30px; /* Lowered for image touch */
      left: 50%;
      transform: translateX(-50%);
      display: flex;
      z-index: 40;
      box-shadow: 0 6px 16px rgba(0, 0, 0, 0.3);
      border-radius: 5px;
      overflow: hidden; /* Removes divider line */
      background-color: #fff;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.4); /* Light shadow below */
    }

    .search-container input {
      width: 680px;
      height: 60px;
      padding: 0 20px;
      font-size: 20px;
      border: none;
      outline: none;
      color: #333;
      background-color: #fff;
    }

    .search-container button {
      width: 80px;
      height: 80px;
      border: none;
      background-color: #fff;
      cursor: pointer;
      display: flex;
      align-items: center;
      justify-content: center;
      transition: background 0.3s ease;
    }

    .search-container button:hover {
      background-color: #f5f5f5;
    }

    .search-container button img {
      width: 28px;
      height: 28px;
    }

    .white-strip {
      background-color: white;
      height: 80px;
      width: 100%;
      margin-top: -8px;
    }

    .topic-section {
      background-color: #f5f5f5;
      padding: 40px 20px;
      text-align: center;
    }

    .topic-section h1 {
      font-size: 24px;
      margin-bottom: 30px;
      color: #333;
    }

    .topic-grid {
      display: flex;
      justify-content: center;
      flex-wrap: wrap;
      gap: 20px;
    }

    .topic-box {
      background-color: #fff;
      border: 1.5px solid rgba(0, 0, 0, 0.2);
      border-radius: 10px;
      padding: 20px;
      width: 140px;
      text-align: center;
      box-shadow: 0 2px 8px rgba(0,0,0,0.1);
      transition: transform 0.2s ease, box-shadow 0.3s ease;
      cursor: pointer;
    }

    .topic-box:hover {
      transform: translateY(-5px);
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
    }

    .topic-icon {
      width: 50px;
      height: 50px;
      margin-bottom: 10px;
      object-fit: contain;
    }

    .topic-label {
      font-size: 16px;
      color: #444;
    }


.footer-buttons button:hover {
  background-color: #00aa00;
  color: #ffffff;
}

.green-btn {
  background-color: #28a745;
  color: white;
}

.github-btn {
  background-color: #fff;
  color: #222;
  border: 0.5px solid #ccc;
} 


.footer-buttons {
  display: flex;
  gap: 10px;
  padding: 20px 0;
}

.footer-buttons button {
  padding: 10px 16px;
  font-size: 16px;
  background-color: transparent;
  border-radius: 6px;
  cursor: pointer;
  transition: background-color 0.3s ease, color 0.3s ease;
}

/* Green Button Styling */
.footer-buttons .green-btn {
  color: #ffffff;
  border: 2px solid #00aa00;
}

.footer-buttons .green-btn:hover {
  background-color: #00aa00;
  color: #ffffff;
}

/* GitHub Button Styling */
.footer-buttons .github-btn {
  color: #ffffff;
  border: 2px solid #ffffff;
}

.footer-buttons .github-btn:hover {
  background-color: #ffffff;
  color: #000000;
}


.footer-bottom {
  border-top: 1px solid #444;
  margin-top: 30px;
  padding-top: 15px;
  text-align: left;
  font-size: 14px;
  color: #ccc;
}

.search-box {
  display: flex;
  margin-top: 10px;
}

.search-box input {
  flex: 1;
  padding: 8px;
  border: none;
  border-radius: 4px 0 0 4px;
  outline: none;
}

.search-box button {
  padding: 8px 14px;
  border: none;
  background-color: #1e90ff;
  color: white;
  border-radius: 0 4px 4px 0;
  cursor: pointer;
}

.footer-buttons {
  margin-top: 10px;
}






    
    footer.footer {
  background-color: #2f3e4d;
  color: #f1f1f1;
  padding: 40px 20px 20px;
  font-family: Arial, sans-serif;
}

.footer-content {
  display: flex;
  flex-wrap: wrap;
  justify-content: space-between;
  gap: 30px;
}

.footer-column {
  flex: 1 1 250px;
  min-width: 200px;
}

.footer-column h4 {
  margin-bottom: 15px;
  font-size: 18px;
}

.footer-column ul {
  list-style: none;
  padding: 0;
}

.footer-column ul li {
  margin: 8px 0;
}

.footer-column ul li a {
  color: #f1f1f1;
  text-decoration: none;
}

.footer-column ul li a:hover {
  text-decoration: underline;
}

.footer-logo {
  width: 80px;
  margin-bottom: 10px;
}

.footer-column p a {
  color: #4db8ff;
  text-decoration: none;
}

.footer-column p a:hover {
  text-decoration: underline;
}


    .section {
      border-bottom: 1px solid #ddd;
      background-color: #fff;
      padding: 20px;
      margin-bottom: 5px;

      font-size: large;



    }

    .spaced {
      padding: 20px;
      padding-left: 40px;
      margin: 20px 0;
    }

    h2 {
      color: #333;
      margin-bottom: 20px;
    }

    p {
      color: #555;
      margin-bottom: 20px;
        line-height: 2; /* Default is around 1.2–1.5. Increase for more gap */


    }

    .bold {
      font-weight: bold;
    }









      .title-section {
      text-align: left;
      padding: 40px 20px;
      background-color: #fff;
      box-shadow: none;
    }

    .title-section h1 {
      font-size: 36px;
      color: #0a3d62;
      margin: none;
    }

    .form-section {
      max-width: 600px;
      margin: 0 auto;
      padding: 40px;
      background-color: #fff;
      box-shadow: none;
      border-radius: 12px;

      margin-left: 0px;

      
      
      
      
    }

    .form-group {
      margin-bottom: 10px;
    }

    .form-group label {
      display: block;
      font-weight: bold;
      margin-bottom: 6px;
      color: #333;
    }

    .form-group input[type="text"],
    .form-group input[type="password"] {
      width: 100%;
      padding: 12px;
      font-size: 16px;
      border: 1px solid #ccc;
      border-radius: 6px;
      box-sizing: border-box;
    }

    .form-options {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 20px;
    }

    .form-options label {
      display: flex;
      align-items: center;
      font-size: 14px;
      color: #555;
    }

    .form-options input[type="checkbox"] {
      margin-right: 8px;
    }

    .form-options a {
      font-size: 14px;
      text-decoration: none;
      color: #007BFF;
      padding: 15px;
    }

    .form-options a:hover {
      text-decoration: underline;
    }

    .login-button {
      width: 30%;
      background-color: #007BFF; /* Bright blue */
      color: #fff;
      padding: 12px;
      font-size: 18px;
      border: none;
      border-radius:2px; /* Square corners */
      cursor: pointer;
      transition: background 0.3s ease;
    }

    .login-button:hover {
      background-color: #0056b3;
    }






  </style>
</head>
<body>
  <div class="main-section">
    <div class="slideshow">
      <img src="https://img.freepik.com/premium-photo/bookshelf-library-background-old-books-shelves-wooden-education-reading_163855-6488.jpg" alt="Slide 1">
      <img src="https://img.freepik.com/free-photo/front-view-library-with-bookshelves_23-2148881225.jpg" alt="Slide 2">
      <img src="https://img.freepik.com/premium-photo/blur-book-shelf-library-interior_224983-2729.jpg" alt="Slide 3">
    </div>

    <div class="top-header">
      <div class="header-left">
        <h1>Demo Library</h1>
        <p>Free Online Library Management System</p>
      </div>
      <div class="navbar">
        <a href="home.jsp">Home</a>
        <a href="information.jsp">Information</a>
        <a href="help.jsp">Help</a>
        <a href="admin.jsp" id="adminMenu">Admin Login</a>
        <a href="Member.jsp">Member <Area></Area></a>

      </div>
    </div>

    <form class="search-container">
      <input type="text" placeholder="Select the topic you are interested in" />
      <button type="submit" aria-label="Search">
        <img src="https://cdn-icons-png.flaticon.com/512/622/622669.png" alt="Search" />
         </button>
    </form>
  </div>



  
  <!-- Section 1 -->
  <div class="title-section">
    <h1>Library Member Login</h1>
    <p>Please insert your member ID and password given by library system administrator.<br> If you are library's member and don't have a password yet, please contact library staff.
    </p>
  </div>

  <!-- Section 2 -->
  <div class="form-section" >
  <%@ page contentType="text/html; charset=UTF-8" %>
<%
    String error = request.getParameter("error");
%>

<h2 style="text-align:center;">Member Login</h2>
<% if ("1".equals(error)) { %>
    <p style="color:red; text-align:center;">Invalid Username or Password</p>
<% } %>
  
    <form action="MemberLoginServlet" method="post" style="max-width:400px;margin:auto;padding:20px;border:1px solid #ccc;border-radius:8px;">
    <div class="form-group">
        <label>Member ID</label>
        <input type="text" name="username" class="form-control" required />
    </div>
    <div class="form-group">
        <label>Password</label>
        <input type="password" name="password" class="form-control" required />
    </div>
    <br>
    <button type="submit" class="btn btn-success btn-block">Login</button>
</form>
<p style="text-align:center;">New user? <a href="RegisterMember.jsp">Register here</a></p>
  </div>




  
<footer class="footer">
  <div class="footer-content">
    <div class="footer-column">
      <img src="https://i.imgur.com/YOUR_LOGO.png" alt="Logo" class="footer-logo">
      <h4>Demo Library</h4>
      <ul>
        <li><a href="#">Information</a></li>
        <li><a href="#">Services</a></li>
        <li><a href="#">Librarian</a></li>
        <li><a href="#">Member Area</a></li>
      </ul>
    </div>

    <div class="footer-column">
      <h4>About Us</h4>
      <p>
        This free online library management system was built by Ai Nguyen based on the SLiMS platform;
        makes library management easy. On this page, readers can view the books available in the library
        and make an appointment to borrow online.
      </p>
       <p>View more: <a href="https://library-online.net" target="_blank">https://library-online.net</a></p>
    </div>

    <div class="footer-column">
      <h4>Search</h4>
      <p>Start it by typing one or more keywords for title, author or subject</p>
      <div class="search-box">
        <input type="text" placeholder="Enter keywords" />
        <button>Find Collection</button>
      </div>
      <div class="footer-buttons">
        <button class="green-btn">💚 Keep DigiLib Alive</button>
        <button class="github-btn">Find out more</button>
      </div>
    </div>
  </div>

  <div class="footer-bottom">
    <p>© 2025 — DigiLib - Digital Library Management Online</p>
    
  </div>
  </footer>






</body>
</html>
