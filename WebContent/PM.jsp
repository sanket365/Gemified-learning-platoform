<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="javax.servlet.*,javax.servlet.http.*" %><%
    String username = request.getParameter("username");
    if(username == null || username.isEmpty()) username = "Friend";
%>
<!DOCTYPE html>
<html>
<head>
    <title>Fun Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: url('cartoon-bg.jpg') no-repeat center center/cover;
            margin: 0;
            padding: 0;
            text-align: center;
        }
        .header {
            background: #ffcc00;
            padding: 20px;
            font-size: 28px;
            font-weight: bold;
            border-bottom: 5px solid #ff9900;
        }
        .welcome {
            margin: 20px;
            font-size: 20px;
        }
        .games {
            display: grid;
            grid-template-columns: repeat(auto-fit,minmax(250px,1fr));
            gap: 20px;
            padding: 20px;
        }
        .card {
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
            padding: 20px;
        }
        .card h3 {
            margin-bottom: 10px;
        }
        .btn {
            display: inline-block;
            margin: 10px;
            padding: 10px 15px;
            background: #ff9900;
            color: #fff;
            border-radius: 10px;
            text-decoration: none;
        }
        .btn:hover {
            background: #cc7a00;
        }
    </style>
</head>
<body>
    <div class="header">🎉 Fun Dashboard 🎉</div>
    <div class="welcome">Welcome, <%= username %>! Choose a game 👇</div>

    <div class="games">
       
        <div class="card">
            <h3>Spot Difference 🔤</h3>
            <a href="spot_difference.jsp" class="btn">Play</a>
        </div>

        <!-- Number Jump -->
        <div class="card">
            <h3>Memory Game 🔢</h3>
            <a href="memory_game.jsp" class="btn">Play</a>
        </div>

        <!-- Color Match -->
        <div class="card">
            <h3>Balloon Pop 🎨</h3>
            <a href="balloon_pop.jsp" class="btn">Play</a>
        </div>

        <!-- Shape Sorter -->
        <div class="card">
            <h3>Catch Object  🔷</h3>
            <a href="catch_objects.jsp" class="btn">Play</a>
        </div>
    </div>
</body>
</html>