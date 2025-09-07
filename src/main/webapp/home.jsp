<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import=" jakarta.servlet.*" %>
<%
    HttpSession Session = request.getSession(false);

    if (Session == null || session.getAttribute("user") == null) {
        response.sendRedirect("Member.jsp"); // or "admin.jsp" or a login gateway
        return;
    }

    String role = (String) session.getAttribute("role");

    if (!"admin".equals(role) && !"member".equals(role)) {
        response.sendRedirect("Member.jsp"); // or show access denied
        return;
    }
%>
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
  background-color: #f8fafc;
}

.collections-section {
  padding: 60px 20px;
  text-align: left;
  max-width: 900px;
  margin-left: 0;
}

.collections-section h2 {
  font-size: 1.75rem;
  font-weight: 400;
  margin-bottom: 10px;
  color: #222;
}

.collections-section p {
  color: #666;
  font-size: 0.95rem;
  margin-bottom: 30px;
  max-width: 100%;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.collections-buttons {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
}
.collections-buttons button {
  background: #fff;
  border: 1px solid #ccc;
  padding: 8px 20px;
  border-radius: 20px;
  font-size: 0.9rem;
  cursor: pointer;
  transition: all 0.3s ease;
}

.collections-buttons button:hover {
  background-color: #555;
  color: #fff;
  border-color: #555;
}
       
    

    .main-section {
      position: relative;
      height: 100vh;
      color: white;
      overflow: hidden;
    }

    .slideshow {
      position: absolute;
      top: 0;
      left: 0;
      height: 100%;
      width: 100%;
      z-index: -1;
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
      padding: 20px 40px;
      color: white; /* Maintains text contrast over slideshow */
      /* Removed background-color overlay */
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

    .navbar {
      display: flex;
      gap: 25px;
    }

    .navbar a {
      color: white;
      text-decoration: none;
      font-weight: bold;
      font-size: 16px;
    }

    .navbar a:hover {
      text-decoration: underline;
    }

    .search-container {
      position: absolute;
      bottom: 20px; /* Raised to keep visible */
      left: 50%;
      transform: translateX(-50%);
      display: flex;
      box-shadow: 0 4px 12px rgba(0,0,0,0.4);
      z-index: 1;
    }

    .search-container input {
      width: 680px;
      height: 80px;
      padding: 0 25px;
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
  /* border-left: 1px solid #ccc; ❌ Remove this line */
}

    

    .search-container button:hover {
      background-color: #e0e0e0;
    }

    .search-container button img {
      width: 30px;
      height: 30px;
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

     .popular-collections {
      padding: 50px 30px;
      text-align: center;
    }

    .popular-collections h2 {
      font-size: 1.6rem;
      margin-bottom: 8px;
    }

    .popular-collections p {
      color: #666;
      font-size: 0.9rem;
      margin-bottom: 25px;
    }

    .filter-buttons {
      display: flex;
      justify-content: center;
      gap: 10px;
      margin-bottom: 30px;
      flex-wrap: nowrap;
    }

    .filter-buttons button {
      padding: 6px 14px;
      font-size: 0.85rem;
      border: 1px solid #ccc;
      background-color: white;
      cursor: pointer;
      border-radius: 4px;
      white-space: nowrap;
      transition: background 0.3s ease;
    }

    .filter-buttons button:hover {
      background-color: #eaeff4;
    }

    .book-grid {
      display: flex;
      justify-content: center;
      gap: 16px;
      padding: 0;
      flex-wrap: nowrap;
    }

    .book-card {
      width: 160px;
      background-color: white;
      border: 1px solid #ddd;
      border-radius: 6px;
      padding: 8px;
      box-shadow: 0 1px 3px rgba(0,0,0,0.05);
      text-align: left;
      flex-shrink: 0;
    }

    .book-card img {
      max-width: 100%;
      height: auto;
      border-radius: 4px;
      margin-bottom: 6px;
    }

    .book-card p {
      font-size: 0.75rem;
      color: #444;
      line-height: 1.2;
    }



     .new-collections {
  padding: 60px 40px;
  background-color: #f8fafc;
  text-align: center;
}

.new-collections h2 {
  font-size: 1.8rem;
  margin-bottom: 10px;
  color: #222;
}

.new-collections p {
  color: #666;
  font-size: 0.95rem;
  max-width: 750px;
  margin: 0 auto 30px;
}

.filter-buttons {
  display: flex;
  justify-content: center;
  flex-wrap: wrap;
  gap: 12px;
  margin-bottom: 40px;
}

.filter-buttons button {
  background: #fff;
  border: 1px solid #ccc;
  padding: 8px 20px;
  border-radius: 20px;
  font-size: 0.9rem;
  cursor: pointer;
  transition: all 0.3s;
}

.filter-buttons button:hover {
  background-color: #0077cc;
  color: #fff;
  border-color: #0077cc;
}

 .book-grid {
      display: flex;
      justify-content: center;
      gap: 16px;
      padding: 0;
      flex-wrap: nowrap;
    }

    .book-card {
      width: 160px;
      background-color: white;
      border: 1px solid #ddd;
      border-radius: 6px;
      padding: 8px;
       box-shadow: 0 1px 3px rgba(0,0,0,0.05);
      text-align: left;
      flex-shrink: 0;
    }

    .book-card img {
      max-width: 100%;
      height: auto;
      border-radius: 4px;
      margin-bottom: 6px;
    }

    .book-card p {
      font-size: 0.75rem;
      color: #444;
      line-height: 1.2;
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
  margin-top: 15px;
}

/* .footer-buttons {
  display: flex;
  gap: 10px;
  padding: 20px 0;
} */
 
/* 
.footer-buttons button {
  padding: 10px 16px;
  font-size: 16px;
  color: #00aa00;  green text 
  background-color: transparent;
  border: 2px solid #00aa00;
  border-radius: 6px;
  cursor: pointer;
  transition: background-color 0.3s ease, color 0.3s ease;
} */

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
  text-align: center;
  font-size: 14px;
  color: #ccc;
}

.powered {
  color: #f04e7c;
}


    .container {
      display: flex;
      flex-wrap: wrap;
      padding: 40px;
      background-color: #fff;
      gap: 40px;
    }

    .map {
      flex: 1 1 55%;
      min-height: 360px;
       border-radius: 8px;
      overflow: hidden;
      box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    }

    .map iframe {
      width: 100%;
      height: 100%;
      border: 0;
    }

    .info {
      flex: 1 1 40%;
      display: flex;
      flex-direction: column;
      justify-content: center;
    }

    .info h1 {
      font-size: 1.8rem;
      font-weight: 500;
      margin-bottom: 20px;
      color: #333;
    }

    .info p {
      font-size: 0.95rem;
      line-height: 1.6;
      margin-bottom: 20px;
      color: #444;
    }

    .info .contact-note {
      margin-bottom: 16px;
    }

    .social-icons {
      display: flex;
      gap: 12px;
      margin-top: 20px;
    }

    .social-icons a {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      width: 42px;
      height: 42px;
      border-radius: 8px;
      padding: 5px;
      transition: transform 0.3s ease;
      border: 2px solid transparent;
    }

    .social-icons a:hover {
      transform: scale(1.08);
    }

    .social-icons img {
      width: 20px;
      height: 20px;
      object-fit: contain;
    }

    /* Brand Styling with Borders */
    .facebook {
      background-color: #1877f2;
      border-color: #1877f2;
    }
    .facebook img {
      filter: brightness(0) invert(1);
    }

    .twitter {
      background-color: #1da1f2;
      border-color: #1da1f2;
    }
    .twitter img {
      filter: brightness(0) invert(1);
    }

    .youtube {
      background-color: #ff0000;
      border-color: #ff0000;
    }
    .youtube img {
      filter: brightness(0) invert(1);
    }

    .instagram {
      background-color: #ffffff;
      border-color: #000000;
    }
    .instagram img {
      filter: brightness(0);
    }

  </style>
</head>
<body>
    <div class="main-section">
    <div class="slideshow">
      <img src="a.jpeg" alt="Slide 1">
      <img src="b.jpeg" alt="Slide 2">
      <img src="c.jpeg" alt="Slide 3">
      <img src="e.jpg" alt="Slide 4">
      <img src="f.jpg" alt="Slide 5">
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
        <a href="Librarian.jsp">Librarian</a>
        <a href="admin.jsp" id="adminMenu">Admin Login</a>
        <a href="Member.jsp">Member Area</a>

      </div>
    </div>

    <form   class="search-container">
   
      <input type="text" placeholder="Select the topic you are interested in" />
      <button type="submit" aria-label="Search">
        <img src="https://cdn-icons-png.flaticon.com/512/622/622669.png" alt="Search" />
      </button>
    </form>
  </div>
  

  <div class="white-strip"></div>

  <div class="topic-section">
      <div class="topic-section">
    <h1>Select the topic you are interested in</h1>
    <div class="topic-grid">
      <div class="topic-box">
        <a href="page.jsp"><img src="8-books.png" alt="Literature" class="topic-icon" /></a>
        <div class="topic-label">Literature</div>
      </div>
      <div class="topic-box">
        <a href="page.jsp"><img src="3-diploma.png" alt="Social Sciences" class="topic-icon" /></a>
        <div class="topic-label">Social Sciences</div>
      </div>
      <div class="topic-box">
        <a href="page.jsp"><img src="6-blackboard.png" alt="Applied Sciences" class="topic-icon" /></a>
        <div class="topic-label">Applied Sciences</div>
      </div>
      <div class="topic-box">
        <a href="page.jsp"><img src="7-quill.png" alt="Art & Recreation" class="topic-icon" /></a>
        <div class="topic-label">Art & Recreation</div>
      </div>
      <div class="topic-box">
        <a href="page.jsp"><img src="grid_icon.png" alt="See more..." class="topic-icon" /></a>
        <div class="topic-label">See more...</div>
      </div>
      
    </div><br><br>
    <div class="text-center mt-5">
    <a href="viewBooks.jsp" class="btn btn-primary btn-lg">📚 View Our Some More Books</a>
</div>
  </div>




  <section class="collections-section">
    <h2>New collections + updated</h2>
    <p>
      These are new collections list. Hope you like them. Maybe not all of them are new.
      But in term of time, we make sure that these are fresh from our processing oven
    </p>
    <div class="collections-buttons">
      <button>Programming</button>
      <button>Website</button>
      <button>Operating System</button>
      <button>Linux</button>
      <button>Computer</button>
    </div>
  
</section>






  <div class="book-grid">
    <div class="book-card">
      <a href="page.jsp"><img src="createthumb.jpeg" alt="PostgreSQL Book"></a>
      <p>PostgreSQL: a guide to building and managing databases</p>
    </div>

    <div class="book-card">
      <a href="page.jsp"><img src="createthumb (1).jpeg" alt="Ajax Book"></a>
      <p>Ajax: Web pages with asynchronous JavaScript</p>
    </div>

    <div class="book-card">
    <a href="page.jsp"><img src="createthumb (2).jpeg" alt="Web Architecture Book"></a>
      <p>Web application architecture: principles and practices</p>
    </div>

    <div class="book-card">
    <a href="page.jsp"><img src="createthumb (3).jpeg" alt="Information Architecture"></a>
      <p>Designing large-scale sites with information architecture</p>
    </div>

    <div class="book-card">
    <a href="page.jsp"><img src="createthumb (4).jpeg" alt="Open Source"></a>
      <p>Producing open source software: project success tips</p>
    </div>

    <div class="book-card">
    <a href="page.jsp"><img src="createthumb (5).jpeg" alt="Library Management"></a>
      <p>Library and Information Center Management overview</p>
    </div>
  </div>


<section class="collections-section">
  <h2>New collections + updated</h2>
  <p>
     These are new collections list. Hope you like them. Maybe not all of them are new. But in term of time, we make sure that these are fresh from our processing oven
  </p>

  <div class="collections-buttons">
    <button>Programming</button>
    <button>Website</button>
    <button>Operating System</button>
    <button>Linux</button>
    <button>Computer</button>
  </div>

</section>
  <div class="book-grid">
    <div class="book-card">
      <a href="page.jsp"><img src="createthumb.jpeg" alt="PostgreSQL Book" /></a>
      <p>PostgreSQL: a comprehensive guide to building, programming, and administering PostgreSQL databases</p>
    </div>
    <div class="book-card">
     <a href="page.jsp"><img src="createthumb (1).jpeg" alt="Ajax Book" /></a>
      <p>Ajax: creating Web pages with asynchronous JavaScript and XML</p>
    </div>
    <div class="book-card">
    <a href="page.jsp"><img src="createthumb (2).jpeg" alt="Web Architecture Book" /></a>
      <p>Web application architecture: principles, protocols, and practices</p>
    </div>
    <div class="book-card">
    <a href="page.jsp" ><img src="createthumb (3).jpeg" alt="Information Architecture" /></a>
      <p>Information Architecture for the World Wide Web: Designing Large-Scale Web Sites</p>
    </div>
    <div class="book-card">
    <a href="page.jsp" > <img src="createthumb (4).jpeg" alt="Open Source" /></a>
      <p>Producing open source software: how to run a successful free software project</p>
    </div>
    <div class="book-card">
    <a href="page.jsp"> <img src="createthumb (5).jpeg" alt="Library Management" /></a>
      <p>Library and Information Center Management</p>
    </div>
  </div>




 <div class="container">
    <div class="map">
      <iframe 
        src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3958.305!2d106.801!3d-6.224!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x2e69f3e5!2sMinistry%20of%20Education,%20Culture,%20Research%20and%20Technology!5e0!3m2!1sen!2sid!4v163302!5m2!1sen!2sid" 
        allowfullscreen="" loading="lazy">
      </iframe>
    </div>

    <div class="info">
      <h1>Demo Library</h1>
      <p class="contact-note">
        Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pellentesque et nunc mi.<br>
        Donec vehicula turpis a quam venenatis posuere. Aliquam nibh lectus, gravida et leo sit amet, dignissim dapibus mauris.
      </p>
      <p>Telp. (021) 9172638 &nbsp; | &nbsp; Fax. (021) 9172638</p>

      <div class="social-icons">
        <a href="#" class="facebook" title="Facebook">
          <img src="https://upload.wikimedia.org/wikipedia/commons/5/51/Facebook_f_logo_%282019%29.svg" alt="Facebook">
        </a>
        <a href="#" class="twitter" title="Twitter">
          <img src="https://upload.wikimedia.org/wikipedia/commons/6/6f/Logo_of_Twitter.svg" alt="Twitter">
        </a>
        <a href="#" class="youtube" title="YouTube">
          <img src="https://upload.wikimedia.org/wikipedia/commons/b/b8/YouTube_Logo_2017.svg" alt="YouTube">
        </a>
        <a href="" class="instagram" title="Instagram">
          <img src="https://upload.wikimedia.org/wikipedia/commons/a/a5/Instagram_icon.png" alt="Instagram">
        </a>
      </div>
    </div>
  </div>


<footer class="footer">
  <div class="footer-content">
    <div class="footer-column">
      <img src="logoo.png" alt="Logo" class="footer-logo">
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
    <p>Powered by <span class="powered">SLiMS</span></p>
  </div>
  </footer>


 <script>
    const adminMenu = document.getElementById('adminMenu');

    adminMenu.addEventListener('click', (e) => {
      e.preventDefault(); // Prevent default link behavior
      alert("You are not authorized to view this section.");
      window.location.href = 'admin.jsp'; // Redirect to admin page
    });
  </script>


</body>
</html>