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
      margin: 0;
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
      margin-bottom: 20px;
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
      margin-bottom: 25px;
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
        <a href="#">Information</a>
        <a href="help.jsp">Help</a>
        <a href="#">Contact</a>
        <a href="#">Sign In</a>
        <a href="admin.jsp" id="adminMenu">Admin Login</a>

      </div>
    </div>

    <form class="search-container">
      <input type="text" placeholder="Select the topic you are interested in" />
      <button type="submit" aria-label="Search">
        <img src="https://cdn-icons-png.flaticon.com/512/622/622669.png" alt="Search" />
          </button>
    </form>
  </div>







  <!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Library Search Results</title>
  <style>
    body {
      margin: 0;
      font-family: 'Segoe UI', sans-serif;
      background-color: #f5f6fa;
      color: #333;
    }

    .container {
      display: flex;
      min-height: 100vh;
      flex-wrap: wrap;
    }

    /* Sidebar Filters */
    .filter-block {
      width: 280px;
      background-color: #fff;
      padding: 30px;
      border-right: 1px solid #ddd;
    }

    .filter-block h2 {
      font-size: 18px;
      color: #003d66;
      margin-bottom: 24px;
    }

    .range-wrapper {
      margin-bottom: 30px;
    }

    .range-labels {
      display: flex;
      justify-content: space-between;
      margin-bottom: 6px;
      font-size: 13px;
      color: #555;
    }

    input[type="range"] {
      width: 100%;
      height: 6px;
      background: linear-gradient(to right, #d0d0d0 0%, red 50%, #d0d0d0 100%);
      border-radius: 3px;
      appearance: none;
    }

    input[type="range"]::-webkit-slider-thumb {
      appearance: none;
      width: 16px;
      height: 16px;
      background-color: #0053a2;
      border-radius: 50%;
      cursor: pointer;
    }

    .range-selected {
      margin-top: 8px;
      font-size: 14px;
      color: #003d66;
      font-weight: 500;
    }

    /* Content Block */
    .content-block {
      flex: 1;
      padding: 40px;
      background-color: #fff;
    }

    .sort-bar {
      display: flex;
      gap: 12px;
      align-items: center;
      margin-bottom: 30px;
      flex-wrap: wrap;
    }

    .sort-bar label {
      font-size: 16px;
      font-weight: 600;
    }

    .sort-bar input {
      padding: 8px 12px;
      font-size: 14px;
      border: 1px solid #ccc;
      border-radius: 4px;
      flex-grow: 1;
    }

    /* Cards */
    .card {
      display: flex;
      gap: 20px;
      background-color: #f9f9f9;
      border-radius: 8px;
      padding: 20px;
      margin-bottom: 20px;
      box-shadow: 0 2px 5px rgba(0,0,0,0.05);
      flex-wrap: wrap;
    }

    .card-image {
      width: 120px;
      height: 120px;
      background-color: #ccc;
      border-radius: 8px;
    }

    .card-content {
      flex: 1;
      min-width: 200px;
    }

    .card-content h3 {
      margin: 0 0 10px;
      color: #0053a2;
      font-size: 18px;
    }

    .card-content p {
      font-size: 14px;
      margin-bottom: 12px;
      color: #333;
    }

    .card-content button {
      background-color: #0053a2;
      color: #fff;
      padding: 8px 14px;
      border: none;
      border-radius: 4px;
      cursor: pointer;
    }


      .content-block {
        padding: 30px 20px;
      }

      .card {
        flex-direction: column;
        align-items: center;
      }

      .card-image {
        margin-bottom: 10px;
      }

      .sort-bar {
        flex-direction: column;
        align-items: stretch;
      }



      
.container {
     display: flex;
  border-top: 1px solid #ccc;
}

.sidebar {
  width: 280px;
  padding: 20px;
  border-right: 1px solid #ddd;
  background-color: #fff;
}

.sidebar h2 {
  font-size: 18px;
  margin-bottom: 20px;
}

.filter {
  margin-bottom: 20px;
}
.filter label {
  display: block;
  margin-bottom: 6px;
}

.year-labels {
  display: flex;
  justify-content: space-between;
  font-size: 14px;
  color: red;
}

.results {
  flex: 1;
  padding: 20px;
}

.top-bar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}
    
  </style>
</head>
<body>
<div class="container">
  <aside class="sidebar">
    <h2>Filter by</h2>

    <div class="filter">
      <label for="year">Publication Year</label>
      <input type="range" id="year" min="1984" max="2007" value="2007">
      <div class="year-labels">
        <span>1,984</span>
        <span>2,007</span>
      </div>
    </div>

    <div class="filter">
      <label>Availability</label>
      <label><input type="radio" name="availability"> On Shelf</label>
    </div>

    <div class="filter">
      <label>Attachment</label>
      <label><input type="checkbox"> PDF</label>
      <label><input type="checkbox"> Audio</label>
      <label><input type="checkbox"> Video</label>
    </div>

    <div class="filter">
      <label>Collection Type</label>
      <label><input type="checkbox"> Reference</label>
      <label><input type="checkbox"> Textbook</label>
      <label><input type="checkbox"> Fiction</label>
    </div>

    <div class="filter">
      <label>General Material Designation</label>
      <label><input type="checkbox"> Text</label>
      <label><input type="checkbox"> Art Original</label>
      <label><input type="checkbox"> Chart</label>
    </div>
  </aside>

    <!-- Content Block -->
    <main class="content-block">
    <!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Library Results</title>
  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      background-color: #f5f6fa;
      margin: 0;
      padding: 40px;
      color: #333;
    }

    .results-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 30px;
    }

    .results-header h2 {
      font-size: 18px;
      color: #003d66;
    }

    .sort-dropdown select {
      padding: 8px 12px;
      font-size: 14px;
      border-radius: 4px;
      border: 1px solid #ccc;
    }

    .book-card {
      background-color: #fff;
      border-radius: 10px;
      box-shadow: 0 1px 5px rgba(0,0,0,0.08);
      padding: 20px;
      display: flex;
      justify-content: space-between;
      margin-bottom: 25px;
      flex-wrap: wrap;
    }

    .card-main {
      display: flex;
      gap: 20px;
      flex: 1;
    }

    .book-image {
      width: 100px;
      height: 140px;
      object-fit: cover;
      border-radius: 6px;
      flex-shrink: 0;
    }

    .details {
      flex: 1;
    }

    .details a {
      font-size: 18px;
       font-weight: bold;
      text-decoration: none;
      color: #0053a2;
      display: inline-block;
      margin-bottom: 8px;
    }

    .actions {
      display: flex;
      gap: 12px;
      margin-bottom: 10px;
      font-size: 13px;
      color: #666;
    }

    .author {
      font-size: 14px;
      font-weight: 500;
      color: #333;
      margin-bottom: 12px;
    }

    .description {
      font-size: 14px;
      color: #555;
      margin-bottom: 14px;
    }

    .buttons {
      display: flex;
      gap: 10px;
      
    }

    .buttons button {
      padding: 6px 12px;
      border: 1px solid #333;
      background-color: transparent;
      color: #333;
      cursor: pointer;
      border-radius: 4px;
      font-size: 13px;
    }

    .availability {
      background-color: #eee;
      font-size: 22px;
      font-weight: bold;
      padding: 10px 16px;
      border-radius: 6px;
      align-self: start;
    }

    @media (max-width: 768px) {
      .book-card {
        flex-direction: column;
      }
      .card-main {
        flex-direction: column;
        align-items: center;
      }
      .availability {
        align-self: center;
        margin-top: 16px;
      }
    }






    .author-btn  {
  background-color: transparent;
  color: black;
  border:  1px solid black;
  border-radius: 20px;
  padding: 6px 12px;
  font-size: 13px;
  cursor: pointer;
  margin-bottom: 10px;

  
}

.author-btn:hover{
    background-color: gray;
}

.card-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: 12px;
}

.card-buttons-right {
  display: flex;
  gap: 10px;

  flex-direction: column;
  


  

}
.city{

     padding: 6px 12px;
  border-radius: 4px;
  border: 1;
  background-color: transparent;
  cursor: pointer;
  font-size: 13px;
    flex-direction: column;

  
}

.card-buttons-right button {
  padding: 6px 12px;
  border-radius: 4px;
  border: 1;
  background-color: transparent;
  cursor: pointer;
  font-size: 13px;
  padding: 10%;
}


  </style>
</head>
<body>

  <div class="results-header">
    <h2>Found 4 from your keywords: <em>callnumber=3</em></h2>
    <div class="sort-dropdown">
      <select>
        <option>Most relevant</option>
        <option>Newest first</option>
        <option>Author A-Z</option>
      </select>
    </div>
  </div>

<div class="book-card">
  <div class="card-main">
    <img src="1.jpg" alt="Corruption and Development cover" class="book-image" />
    <div class="details">
      <a href="#">Corruption and Development</a>
      <div class="actions">
        <span>💬 Comment</span>
        <span>🔖 Bookmark</span>
        <span>🔗 Share</span>
      </div>
      <button class="author-btn">Mark Robinson</button>
      <div class="description">
        The articles assembled in this volume offer a fresh approach to analysing the problem of corruption in developing countries and the means to tackle the phenomenon.
      </div>
    </div>
  </div>
  <div class="card-footer">
    <div class="availability">1</div>
    <div class="card-buttons-right">
      <button>MARC Download</button><br>
    </div>

    <div>     
         <button class="city">Cite</button>
</div>
  </div>
</div>



<div class="book-card">
  <div class="card-main">
    <img src="2.jpg" alt="Corruption and Development cover" class="book-image" />
    <div class="details">
      <a href="#">Corruption and Development</a>
      <div class="actions">
        <span>💬 Comment</span>
        <span>🔖 Bookmark</span>
        <span>🔗 Share</span>
      </div>
      <button class="author-btn">Mark Robinson</button>
      <div class="description">
        The articles assembled in this volume offer a fresh approach to analysing the problem of corruption in developing countries and the means to tackle the phenomenon.
      </div>
    </div>
  </div>
  <div class="card-footer">
    <div class="availability">1</div>
    <div class="card-buttons-right">
      <button>MARC Download</button>
    </div>

    <div>      <button class="city">Cite</button>
</div>
  </div>
</div>

 
<div class="book-card">
  <div class="card-main">
    <img src="3.jpg" alt="Corruption and Development cover" class="book-image" />
    <div class="details">
      <a href="#">Corruption and Development</a>
      <div class="actions">
        <span>💬 Comment</span>
        <span>🔖 Bookmark</span>
        <span>🔗 Share</span>
      </div>
      <button class="author-btn">Mark Robinson</button>
      <div class="description">
        The articles assembled in this volume offer a fresh approach to analysing the problem of corruption in developing countries and the means to tackle the phenomenon.
      </div>
    </div>
  </div>
  <div class="card-footer">
    <div class="availability">1</div>
    <div class="card-buttons-right">
      <button>MARC Download</button>
    </div>

    <div>      <button class="city">Cite</button>
</div>
  </div>
</div>


<div class="book-card">
  <div class="card-main">
    <img src="4.jpg" alt="Corruption and Development cover" class="book-image" />
    <div class="details">
      <a href="#">Corruption and Development</a>
      <div class="actions">
        <span>💬 Comment</span>
        <span>🔖 Bookmark</span>
        <span>🔗 Share</span>
      </div>
      <button class="author-btn">Mark Robinson</button>
      <div class="description">
        The articles assembled in this volume offer a fresh approach to analysing the problem of corruption in developing countries and the means to tackle the phenomenon.
      </div>
    </div>
  </div>
  <div class="card-footer">
    <div class="availability">1</div>
    <div class="card-buttons-right">
      <button>MARC Download</button>
    </div>
    <div>
              <button class="city">Cite</button>

    </div>

  </div>
</div>



</body>
</html>

    </main>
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