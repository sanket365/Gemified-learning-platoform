<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Color Match</title>
    <style>
        body { font-family: Arial; text-align:center; background:#fff0f5; }
        .header { background:#ff99cc; padding:15px; font-size:24px; font-weight:bold; }
        .color-btn {
            margin:10px;
            width:80px;
            height:80px;
            border-radius:50%;
            border:none;
            cursor:pointer;
        }
        .back-btn { display:block; margin:20px auto; padding:10px 15px; background:#ff6600; color:#fff; border-radius:8px; text-decoration:none; }
        #message { margin-top:20px; font-size:20px; font-weight:bold; min-height:24px; }
        .correct { color: green; animation: flash 0.3s; }
        .wrong { color: red; }
        @keyframes flash { 
            0% { transform: scale(1); } 
            50% { transform: scale(1.2); } 
            100% { transform: scale(1); } 
        }
        #score, #levelDisplay, #timer { font-size:18px; margin-top:10px; }
        #stars { margin-top:10px; font-size:24px; color: gold; }
    </style>
</head>
<body>
    <div class="header">🎨 Color Match</div>
    <p>Match this color: <span id="targetColor" style="font-weight:bold;"></span></p>
    <div id="colorOptions"></div>
    <div id="message"></div>
    <div id="score">Score: 0</div>
    <div id="levelDisplay">Level: 1</div>
    <div id="timer">Time Left: <span id="timeLeft"></span> seconds</div>
    <div id="stars"></div>

    <a href="dashboard.jsp" class="back-btn">⬅ Back to Dashboard</a>

    <script>
        let score = 0;
        let level = 1;
        let stars = 0;
        let timer;
        let timeLeft;

        const colorsLevel1 = ["Red","Blue","Green"];
        const colorsLevel2 = ["Red","Blue","Green","Yellow"];
        const colorsLevel3 = ["Red","Blue","Green","Yellow","Purple","Orange"];

        function getLevel(score) {
            if(score < 5) return 1;
            else if(score < 10) return 2;
            else return 3;
        }

        function showStars(count) {
            document.getElementById("stars").innerHTML = "⭐".repeat(count);
        }

        function startTimer(duration) {
            clearInterval(timer);
            timeLeft = duration;
            document.getElementById("timeLeft").innerText = timeLeft;
            const messageDiv = document.getElementById("message");

            timer = setInterval(() => {
                timeLeft--;
                document.getElementById("timeLeft").innerText = timeLeft;
                if(timeLeft <= 0) {
                    clearInterval(timer);
                    messageDiv.innerHTML = "⏰ Your time is up! Try again.";
                    messageDiv.className = "wrong";
                    document.querySelectorAll("#colorOptions button").forEach(b => b.disabled = true);
                    setTimeout(() => startColors(), 2000);
                }
            }, 1000);
        }

        function startColors() {
            level = getLevel(score);
            document.getElementById("levelDisplay").innerText = "Level: " + level;

            let colors;
            if(level === 1) colors = colorsLevel1;
            else if(level === 2) colors = colorsLevel2;
            else colors = colorsLevel3;

            const target = colors[Math.floor(Math.random() * colors.length)];
            document.getElementById("targetColor").innerText = target;

            const container = document.getElementById("colorOptions");
            const message = document.getElementById("message");
            const scoreDiv = document.getElementById("score");
            container.innerHTML = "";
            message.innerHTML = "";

            const options = [...colors].sort(() => Math.random() - 0.5);

            options.forEach(c => {
                let btn = document.createElement("button");
                btn.className = "color-btn";
                btn.style.background = c.toLowerCase();

                btn.onclick = () => {
                    container.querySelectorAll("button").forEach(b => b.disabled = true);

                    if(c === target) {
                        score++;
                        scoreDiv.innerText = "Score: " + score;
                        message.innerHTML = `✅ Correct! You picked ${c}! 🎉`;
                        message.className = "correct";

                        if(score % 5 === 0) {
                            stars++;
                            showStars(stars);
                            message.innerHTML += " 🌟 Level Completed!";
                        }

                        startColors();
                    } else {
                        message.innerHTML = "❌ Wrong! Try again.";
                        message.className = "wrong";
                        setTimeout(() => {
                            container.querySelectorAll("button").forEach(b => b.disabled = false);
                        }, 500);
                    }
                };

                container.appendChild(btn);
            });

            // Timer: faster for higher levels
            let duration = 15;
            if(level === 2) duration = 12;
            if(level === 3) duration = 10;
            startTimer(duration);
        }

        showStars(stars);
        startColors();
    </script>
</body>
</html>