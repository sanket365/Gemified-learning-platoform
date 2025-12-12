<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.*, javax.servlet.*" %>
<%
    // ✅ Check if user is logged in
    HttpSession session1 = request.getSession(false);
    String username = (session1 != null) ? (String) session1.getAttribute("username") : null;

    if (username == null) {
        response.sendRedirect("login.html"); // If not logged in, redirect back to login
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Learning Dashboard</title>
  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      background: linear-gradient(135deg, #a1c4fd, #c2e9fb);
      margin: 0;
      padding: 40px;
      display: flex;
      flex-direction: column;
      align-items: center;
      min-height: 100vh;
    }
    h2 {
      color: #333;
      margin-bottom: 20px;
    }
    .welcome {
      font-size: 20px;
      margin-bottom: 30px;
      color: #444;
    }
    .container {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
      gap: 20px;
      width: 90%;
      max-width: 1000px;
    }
    .block {
      background: #fff;
      padding: 25px;
      border-radius: 16px;
      box-shadow: 0 8px 20px rgba(0,0,0,0.1);
      text-align: center;
      transition: transform 0.2s ease, box-shadow 0.2s ease;
      cursor: pointer;
      border: none;
      font-size: 18px;
      font-weight: bold;
      width: 100%;
    }
    .block:hover {
      transform: translateY(-5px);
      box-shadow: 0 12px 25px rgba(0,0,0,0.15);
    }
    .jr { border-top: 6px solid #ffb347; }
    .std1 { border-top: 6px solid #66a6ff; }
    .std3 { border-top: 6px solid #89f7fe; }
    .std5 { border-top: 6px solid #00c9a7; }
    .std8 { border-top: 6px solid #ff6b81; }
    .logout {
      margin-top: 30px;
    }
    .logout a {
      background: #ff6b81;
      color: #fff;
      padding: 10px 20px;
      border-radius: 8px;
      text-decoration: none;
      font-weight: bold;
      transition: background 0.2s ease;
    }
    .logout a:hover {
      background: #e63950;
    }
  </style>
</head>
<body>
  <h2>📚 Welcome to Learning Dashboard</h2>
  <div class="welcome">Hello, <%= username %> 👋</div>

  <div class="container">
    <!-- Kindergarten -->
    <form action="kg.jsp" method="get">
      <button type="submit" name="block" value="kg" class="block jr">
        Kindergarten<br>(Jr. KG & Sr. KG)
      </button>
    </form>

    <!-- Early Primary -->
    <form action="PM.jsp" method="get">
      <button type="submit" name="block" value="1-2" class="block std1">
        Early Primary<br>(1st & 2nd Std)
      </button>
    </form>

    <!-- Middle Primary -->
    <form action="index1.html" method="get">
      <button type="submit" name="block" value="3-4" class="block std3">
        Middle Primary<br>(3rd & 4th Std)
      </button>
    </form>

    <!-- Upper Primary -->
    <form action="index.html" method="get">
      <button type="submit" name="block" value="5-7" class="block std5">
        Upper Primary<br>(5th – 7th Std)
      </button>
    </form>

    <!-- High School -->
   <!--  <form action="hs.jsp" method="get">
      <button type="submit" name="block" value="8-10" class="block std8">
        High School<br>(8th – 10th Std)
      </button>
    </form>
  </div> -->

  <!-- Logout -->
 <!--   <div class="logout">
    <a href="dashboard.html">🚪 Logout</a>
  </div>
  -->
</body>
</html>
